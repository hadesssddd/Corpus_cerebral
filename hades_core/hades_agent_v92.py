#!/usr/bin/env python3
import asyncio, ctypes, hashlib, hmac, json, logging, os, signal, sys, time
from collections import OrderedDict
from pathlib import Path

HADES_HOME = Path.home() / "HADES_TOTAL"
RUN_DIR = Path(os.environ.get("TMPDIR", str(Path.home() / ".tmp"))) / "hades_run"
SOCK_PATH = RUN_DIR / "hades_c2.sock"
LOG_PATH = HADES_HOME / "reportes" / "agent_v92.log"
DAG_PATH = HADES_HOME / "reportes" / "hades_dag.json"
KEY_FILE = HADES_HOME / "keys" / "ncpc.key"
CORE_V52 = HADES_HOME / "hades_core_v52.so"
APEX_SCRIPT = Path.home() / "storage" / "downloads" / "corpus-cerebral" / "apex_corpus.sh"
ALLOWED_EXEC = {
    "free": ("free",), "free -h": ("free", "-h"), "uptime": ("uptime",),
    "df": ("df",), "df -h": ("df", "-h"), "uname": ("uname",),
    "uname -a": ("uname", "-a"), "id": ("id",), "whoami": ("whoami",),
    "hostname": ("hostname",), "cat /proc/meminfo": ("cat", "/proc/meminfo"),
    "cat /proc/loadavg": ("cat", "/proc/loadavg"),
}

LOG_PATH.parent.mkdir(parents=True, exist_ok=True)
logging.basicConfig(level=logging.INFO, format="%(asctime)s [%(levelname)s] %(message)s",
    handlers=[logging.FileHandler(str(LOG_PATH)), logging.StreamHandler(sys.stdout)])
L = logging.getLogger("HADES92")

raw_k = os.environ.get("HADES_NCPC_KEY", "").strip() or KEY_FILE.read_text(encoding="utf-8").strip()
if len(raw_k) != 64: raise RuntimeError("NCPC key invalida")
NCPC_KEY = bytes.fromhex(raw_k)

class Motor:
    def __init__(self):
        self.lib = ctypes.CDLL(str(CORE_V52))
        self.lib.hades_version_v52.restype = ctypes.c_uint32
        self.lib.hades_init_v52.argtypes = [ctypes.c_char_p]
        self.lib.hades_init_v52(NCPC_KEY.hex().encode("ascii"))
        self.abi = int(self.lib.hades_version_v52())
        self.seen = OrderedDict()
        self.hmac_key = hashlib.sha256(os.uname().release.encode() + b"DEPREDADOR90").digest()
        self.entries, self.anchor, self.prev = [], "0" * 64, "0" * 64
        if DAG_PATH.exists():
            d = json.loads(DAG_PATH.read_text(encoding="utf-8"))
            self.entries, self.anchor, self.prev = d.get("entries", []), d.get("anchor_prev", "0" * 64), d.get("last_hash", "0" * 64)

    def check_replay(self, nonce, ts_us):
        now = time.time_ns() // 1000
        if nonce <= 0 or (ts_us < now and now - ts_us > 5_000_000) or (ts_us > now and ts_us - now > 1_000_000) or nonce in self.seen:
            return False
        self.seen[nonce] = ts_us
        while len(self.seen) > 2048: self.seen.popitem(last=False)
        return True

    def commit(self, act, res_str, nonce):
        ts = time.time_ns() // 1000
        rc = str(res_str)[:2000]
        sha = hashlib.sha256(bytes.fromhex(self.prev) + json.dumps({"act": act, "res": rc}, separators=(",", ":")).encode()).hexdigest()
        seal = hmac.new(self.hmac_key, json.dumps({"ts": ts, "act": act, "res": rc, "nonce": nonce, "hash": sha}, sort_keys=True).encode(), hashlib.sha256).hexdigest()
        self.entries.append({"ts": ts, "act": act, "res": rc, "prev": self.prev, "nonce": nonce, "hash": sha, "seal": seal})
        self.prev = sha
        if len(self.entries) > 2000:
            drop = len(self.entries) - 2000
            self.anchor = self.entries[drop]["prev"]
            self.entries = self.entries[drop:]
        tmp = DAG_PATH.with_suffix(f".json.tmp.{os.getpid()}")
        fd = os.open(str(tmp), os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600)
        try:
            os.write(fd, json.dumps({"anchor_prev": self.anchor, "entries": self.entries, "last_hash": self.prev}, indent=2, ensure_ascii=False).encode())
            os.fsync(fd)
        finally:
            os.close(fd)
        os.replace(str(tmp), str(DAG_PATH))
        return sha

    async def exec_cmd(self, cmd):
        argv = ALLOWED_EXEC.get(" ".join(str(cmd).strip().split()))
        if not argv: return {"error": "command_not_allowlisted"}
        p = await asyncio.create_subprocess_exec(*argv, stdout=asyncio.subprocess.PIPE, stderr=asyncio.subprocess.PIPE)
        try:
            out, err = await asyncio.wait_for(p.communicate(), timeout=10)
            return {"stdout": out.decode("utf-8", "ignore").strip()[:4000], "exit_code": p.returncode}
        except asyncio.TimeoutError:
            p.kill(); await p.wait(); return {"error": "timeout"}

MOTOR = Motor()

async def handle(r, w):
    try:
        raw = await asyncio.wait_for(r.read(131072), timeout=15)
        if not raw: return
        env = json.loads(raw.decode("utf-8"))
        data, nonce, ts_us, auth = env.get("data", {}), int(env.get("nonce", 0)), int(env.get("ts_us", 0)), str(env.get("auth", ""))
        canon = json.dumps(data, sort_keys=True, separators=(",", ":")).encode()
        exp = hmac.new(NCPC_KEY, canon + f"|{nonce}|{ts_us}".encode(), hashlib.sha256).hexdigest()
        if not hmac.compare_digest(exp, auth.lower()):
            w.write(b'{"error":"auth_failed"}'); await w.drain(); return
        if not MOTOR.check_replay(nonce, ts_us):
            w.write(b'{"error":"replay_rejected"}'); await w.drain(); return
        act = str(data.get("action", ""))
        if act == "ping": res = {"pong": True, "abi": hex(MOTOR.abi)}
        elif act == "estado": res = {"memoria": (await MOTOR.exec_cmd("free -h")).get("stdout", ""), "cpu": (await MOTOR.exec_cmd("uptime")).get("stdout", "")}
        elif act == "bash": res = await MOTOR.exec_cmd(data.get("bash", ""))
        else: res = {"error": "unknown_action"}
        res["_tx"] = MOTOR.commit(act, json.dumps(res), nonce)[:24] + "..."
        w.write(json.dumps(res, ensure_ascii=False).encode()); await w.drain()
    finally:
        w.close()
        try: await w.wait_closed()
        except Exception: pass

async def boot():
    RUN_DIR.mkdir(parents=True, exist_ok=True); os.chmod(RUN_DIR, 0o700)
    if SOCK_PATH.exists(): SOCK_PATH.unlink()
    srv = await asyncio.start_unix_server(handle, path=str(SOCK_PATH))
    os.chmod(SOCK_PATH, 0o600)
    ev = asyncio.Event(); loop = asyncio.get_running_loop()
    for s in (signal.SIGINT, signal.SIGTERM): loop.add_signal_handler(s, ev.set)
    async with srv: await ev.wait()
    if SOCK_PATH.exists(): SOCK_PATH.unlink()

if __name__ == "__main__": asyncio.run(boot())
