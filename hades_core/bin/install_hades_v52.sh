#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail
umask 077

HADES_DIR_RAW="$HOME/HADES_TOTAL"
BIN_DIR="$HOME/bin"
KEY_DIR="$HADES_DIR_RAW/keys"
KEY_FILE="$KEY_DIR/ncpc.key"
RUN_DIR="${TMPDIR:-$HOME/.tmp}/hades_run"
TMP_STAGE="$(mktemp -d "${TMPDIR:-/data/data/com.termux/files/usr/tmp}/hades_stage.XXXXXX")"
trap 'rm -rf -- "$TMP_STAGE"' EXIT INT TERM

mkdir -p -- "$HADES_DIR_RAW/reportes" "$KEY_DIR" "$BIN_DIR" "$RUN_DIR"
chmod 700 -- "$KEY_DIR" "$RUN_DIR"
HADES_DIR="$(realpath -- "$HADES_DIR_RAW")"

if [[ ! -s "$KEY_FILE" ]]; then
    if [[ -s "$HOME/Abi_final/keys/ncpc.key" ]]; then
        tr -d '[:space:]' < "$HOME/Abi_final/keys/ncpc.key" > "$TMP_STAGE/ncpc.key"
    else
        openssl rand -hex 32 | tr -d '[:space:]' > "$TMP_STAGE/ncpc.key"
    fi
    install -m 600 -- "$TMP_STAGE/ncpc.key" "$KEY_FILE"
fi
KEY_HEX="$(tr -d '[:space:]' < "$KEY_FILE")"
[[ "$KEY_HEX" =~ ^[0-9a-fA-F]{64}$ ]] || { echo "[ERR] $KEY_FILE invalida." >&2; exit 1; }

if [[ -f "$HADES_DIR/hades_agent_v90.py" && ! -f "$HADES_DIR/hades_agent_v90.py.bak" ]]; then
    cp -p -- "$HADES_DIR/hades_agent_v90.py" "$HADES_DIR/hades_agent_v90.py.bak"
fi

cat << 'CEOF' > "$HADES_DIR/hades_core_v52.c"
#define _GNU_SOURCE
#include <stdint.h>
#include <stddef.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <stdio.h>
#include <unistd.h>
#include <pthread.h>
#include <openssl/rand.h>
#include <sys/auxv.h>
#include <openssl/hmac.h>
#include <openssl/crypto.h>

#define HADES_ABI_V52        0x00050200U
#define HADES_MAX_OPCODE     4096U
#define HADES_REPLAY_SLOTS   1024U
#define HADES_REPLAY_MASK    (HADES_REPLAY_SLOTS - 1U)
#define HADES_WIN_PAST_US    5000000ULL
#define HADES_WIN_FUTURE_US  1000000ULL
#define HADES_MAX_PAYLOAD    16U

static uint8_t g_ncpc_key[32];
static volatile int g_key_loaded = 0;
static pthread_mutex_t g_key_lock = PTHREAD_MUTEX_INITIALIZER;
static pthread_mutex_t g_replay_lock = PTHREAD_MUTEX_INITIALIZER;
static uint64_t g_session_nonce_base = 0;

static int hex_nibble(char c) {
    if (c >= '0' && c <= '9') return c - '0';
    if (c >= 'a' && c <= 'f') return c - 'a' + 10;
    if (c >= 'A' && c <= 'F') return c - 'A' + 10;
    return -1;
}

static int parse_key_strict(const char *hex, uint8_t *key, size_t len) {
    if (!hex || !key || len == 0 || strlen(hex) != len * 2) return -1;
    for (size_t i = 0; i < len; i++) {
        int hi = hex_nibble(hex[2 * i]), lo = hex_nibble(hex[2 * i + 1]);
        if (hi < 0 || lo < 0) return -1;
        key[i] = (uint8_t)((hi << 4) | lo);
    }
    return 0;
}

static uint64_t now_us_realtime(void) {
    struct timespec ts;
    clock_gettime(CLOCK_REALTIME, &ts);
    return (uint64_t)ts.tv_sec * 1000000ULL + (uint64_t)(ts.tv_nsec / 1000L);
}

static uint64_t fresh_nonce(void) {
    uint64_t n = 0;
    if (RAND_bytes((unsigned char *)&n, (int)sizeof(n)) != 1) {
        struct timespec ts;
        clock_gettime(CLOCK_MONOTONIC, &ts);
        unsigned long aux = getauxval(AT_RANDOM);
        uint64_t r = 0x9E3779B97F4A7C15ULL;
        if (aux) memcpy(&r, (const void *)aux, sizeof(r));
        n = ((uint64_t)ts.tv_sec << 32) ^ (uint64_t)ts.tv_nsec ^ r ^
            ((uint64_t)getpid() << 16) ^ g_session_nonce_base;
    }
    return n ? n : 1ULL;
}

typedef struct {
    uint64_t signature;
    uint32_t opcode;
    uint32_t length;
    uint32_t flags;
    uint32_t version;
    uint64_t timestamp;
    uint64_t nonce;
    uint8_t  payload[16];
    uint8_t  hmac[16];
} JetPacketV52;

_Static_assert(sizeof(JetPacketV52) == 72, "JetPacketV52 debe ser 72 bytes");
_Static_assert(offsetof(JetPacketV52, hmac) == 56, "hmac offset debe ser 56");

typedef struct { uint64_t seen_nonces[HADES_REPLAY_SLOTS]; uint32_t index; } AntiReplayCache;
static AntiReplayCache g_replay_cache;

static int compute_packet_hmac(const JetPacketV52 *pkt, uint8_t out_mac[16]) {
    uint8_t key_copy[32];
    pthread_mutex_lock(&g_key_lock);
    if (!g_key_loaded) { pthread_mutex_unlock(&g_key_lock); return -1; }
    memcpy(key_copy, g_ncpc_key, sizeof(key_copy));
    pthread_mutex_unlock(&g_key_lock);

    uint8_t msg[56];
    memcpy(msg + 0,  &pkt->signature, 8);
    memcpy(msg + 8,  &pkt->opcode,    4);
    memcpy(msg + 12, &pkt->length,    4);
    memcpy(msg + 16, &pkt->flags,     4);
    memcpy(msg + 20, &pkt->version,   4);
    memcpy(msg + 24, &pkt->timestamp, 8);
    memcpy(msg + 32, &pkt->nonce,     8);
    memset(msg + 40, 0, 16);
    if (pkt->length > 0 && pkt->length <= HADES_MAX_PAYLOAD)
        memcpy(msg + 40, pkt->payload, pkt->length);

    uint8_t full[32];
    unsigned int mac_len = 0;
    unsigned char *res = HMAC(EVP_sha256(), key_copy, 32, msg, sizeof(msg), full, &mac_len);
    OPENSSL_cleanse(key_copy, sizeof(key_copy));
    if (!res || mac_len < 16) return -1;
    memcpy(out_mac, full, 16);
    OPENSSL_cleanse(full, sizeof(full));
    return 0;
}

static int seal_verify_hmac(const JetPacketV52 *pkt) {
    uint8_t expected[16];
    if (compute_packet_hmac(pkt, expected) != 0) return 0;
    int ok = (CRYPTO_memcmp(expected, pkt->hmac, 16) == 0);
    OPENSSL_cleanse(expected, sizeof(expected));
    return ok;
}

static int check_and_record_replay(uint64_t nonce, uint64_t timestamp_us) {
    if (nonce == 0) return 1;
    uint64_t now = now_us_realtime();
    if (timestamp_us < now && (now - timestamp_us) > HADES_WIN_PAST_US) return 1;
    if (timestamp_us > now && (timestamp_us - now) > HADES_WIN_FUTURE_US) return 1;
    pthread_mutex_lock(&g_replay_lock);
    for (uint32_t i = 0; i < HADES_REPLAY_SLOTS; i++) {
        if (g_replay_cache.seen_nonces[i] == nonce) {
            pthread_mutex_unlock(&g_replay_lock);
            return 1;
        }
    }
    g_replay_cache.seen_nonces[g_replay_cache.index & HADES_REPLAY_MASK] = nonce;
    g_replay_cache.index++;
    pthread_mutex_unlock(&g_replay_lock);
    return 0;
}

static void init_out(const JetPacketV52 *in, JetPacketV52 *out) {
    memset(out, 0, sizeof(*out));
    out->signature = in->signature; out->opcode = in->opcode;
    out->version = HADES_ABI_V52; out->timestamp = now_us_realtime();
    out->nonce = fresh_nonce();
}

static void op_xor(JetPacketV52 *in, JetPacketV52 *out) {
    init_out(in, out);
    uint8_t m = (uint8_t)(in->signature & 0xFFU);
    out->length = in->length;
    for (uint32_t i = 0; i < in->length; i++) out->payload[i] = in->payload[i] ^ m;
}
static void op_swap(JetPacketV52 *in, JetPacketV52 *out) {
    init_out(in, out);
    out->length = in->length;
    for (uint32_t i = 0; i < in->length; i++) out->payload[i] = in->payload[in->length - 1U - i];
}
static void op_chk(JetPacketV52 *in, JetPacketV52 *out) {
    init_out(in, out);
    uint32_t h = 2166136261U;
    for (uint32_t i = 0; i < in->length; i++) { h ^= in->payload[i]; h *= 16777619U; }
    out->length = 4; memcpy(out->payload, &h, 4);
}
static void op_nop(JetPacketV52 *in, JetPacketV52 *out) {
    init_out(in, out); out->length = in->length;
    if (in->length) memcpy(out->payload, in->payload, in->length);
}
static void op_cmp(JetPacketV52 *in, JetPacketV52 *out) {
    init_out(in, out);
    uint32_t half = in->length / 2U;
    int eq = (in->length % 2U == 0U) && (CRYPTO_memcmp(in->payload, in->payload + half, half) == 0);
    out->length = 1; out->payload[0] = (uint8_t)(eq ? 1 : 0);
}
static void op_ping(JetPacketV52 *in, JetPacketV52 *out) {
    init_out(in, out); out->length = 4; memcpy(out->payload, "PONG", 4);
}
static void op_time(JetPacketV52 *in, JetPacketV52 *out) {
    init_out(in, out); out->length = 8; memcpy(out->payload, &out->timestamp, 8);
}
static void op_comp(JetPacketV52 *in, JetPacketV52 *out) {
    init_out(in, out); uint32_t i = 0, o = 0;
    while (i < in->length && o + 2 <= HADES_MAX_PAYLOAD) {
        uint8_t b = in->payload[i], run = 1;
        while (i + run < in->length && in->payload[i + run] == b && run < 255) run++;
        out->payload[o++] = run; out->payload[o++] = b; i += run;
    }
    out->length = o;
}
static void op_decomp(JetPacketV52 *in, JetPacketV52 *out) {
    init_out(in, out); uint32_t i = 0, o = 0;
    while (i + 1 < in->length) {
        uint8_t run = in->payload[i++], b = in->payload[i++];
        for (uint8_t r = 0; r < run && o < HADES_MAX_PAYLOAD; r++) out->payload[o++] = b;
    }
    out->length = o;
}

typedef void (*OpHandler)(JetPacketV52 *, JetPacketV52 *);
static OpHandler g_dispatch[HADES_MAX_OPCODE];
#define REG(op, fn) do { if ((uint32_t)(op) < HADES_MAX_OPCODE) g_dispatch[(op)] = (fn); } while (0)

__attribute__((constructor, used))
static void hades_ctor(void) {
    REG(0x110, op_xor);  REG(0x220, op_swap); REG(0x330, op_chk);
    REG(0x440, op_nop);  REG(0x550, op_cmp);  REG(0x880, op_ping);
    REG(0xBB0, op_time); REG(0xE10, op_comp); REG(0xE20, op_decomp);
    g_session_nonce_base = fresh_nonce();
}

int hades_init_v52(const char *hex_key) {
    uint8_t tmp[32];
    if (parse_key_strict(hex_key, tmp, sizeof(tmp)) != 0) return -1;
    pthread_mutex_lock(&g_key_lock);
    memcpy(g_ncpc_key, tmp, sizeof(tmp)); g_key_loaded = 1;
    pthread_mutex_unlock(&g_key_lock);
    OPENSSL_cleanse(tmp, sizeof(tmp));
    return 0;
}
int hades_sign_v52(JetPacketV52 *pkt) {
    if (!pkt || pkt->length > HADES_MAX_PAYLOAD) return -1;
    return compute_packet_hmac(pkt, pkt->hmac);
}
int dispatch_packet_v52(JetPacketV52 *in, JetPacketV52 *out) {
    if (!in || !out) return -1;
    if (in->version != HADES_ABI_V52) return -5;
    if (in->length > HADES_MAX_PAYLOAD) return -6;
    if (in->opcode >= HADES_MAX_OPCODE || !g_dispatch[in->opcode]) { in->flags |= 0xCAFEU; return -4; }
    if (!seal_verify_hmac(in)) { in->flags |= 0xBADU; return -2; }
    if (check_and_record_replay(in->nonce, in->timestamp)) { in->flags |= 0xDEADU; return -3; }
    g_dispatch[in->opcode](in, out);
    if (compute_packet_hmac(out, out->hmac) != 0) return -7;
    return 1;
}
uint32_t hades_version_v52(void) { return HADES_ABI_V52; }
CEOF

clang -O2 -Wall -Wextra -Werror -fPIC -shared \
    -o "$HADES_DIR/hades_core_v52.so" "$HADES_DIR/hades_core_v52.c" \
    -lcrypto -lpthread

cat << 'PYEOF' > "$HADES_DIR/hades_agent_v92.py"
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
PYEOF
chmod 700 "$HADES_DIR/hades_agent_v92.py"

cat << 'PYEOF' > "$BIN_DIR/hades_dag_verify.py"
#!/usr/bin/env python3
import hashlib, hmac, json, os, sys
from pathlib import Path

DAG = Path.home() / "HADES_TOTAL" / "reportes" / "hades_dag.json"
KEY = hashlib.sha256(os.uname().release.encode() + b"DEPREDADOR90").digest()
if not DAG.exists(): print("[0 bloques] OK"); sys.exit(0)
data = json.loads(DAG.read_text(encoding="utf-8"))
prev = data.get("anchor_prev", "0" * 64)
breaks = 0
for e in data.get("entries", []):
    payload = json.dumps({"act": e["act"], "res": e["res"]}, separators=(",", ":")).encode()
    h = hashlib.sha256(bytes.fromhex(prev) + payload).hexdigest()
    so = {"ts": e["ts"], "act": e["act"], "res": str(e.get("res", ""))[:2000], "hash": e["hash"]}
    if "nonce" in e: so["nonce"] = e["nonce"]
    s = hmac.new(KEY, json.dumps(so, sort_keys=True).encode(), hashlib.sha256).hexdigest()
    if e.get("prev") != prev or e.get("hash") != h or not hmac.compare_digest(e.get("seal", ""), s): breaks += 1
    prev = e["hash"]
print(f"[{len(data.get('entries', []))} bloques] {'OK' if breaks == 0 else f'{breaks} roturas'}")
sys.exit(0 if breaks == 0 else 1)
PYEOF
chmod 700 "$BIN_DIR/hades_dag_verify.py"

echo "[OK] hades_core_v52.so, hades_agent_v92.py y hades_dag_verify.py instalados."
