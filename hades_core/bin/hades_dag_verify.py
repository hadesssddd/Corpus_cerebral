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
