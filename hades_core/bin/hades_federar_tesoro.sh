#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail
IFS=$'\n\t'
umask 077

# Rutas canonicas
HADES_DIR="$(realpath -- "$HOME/HADES_TOTAL")"
REPORT_DIR="$HADES_DIR/reportes"
FED_DIR="$HADES_DIR/federacion"
BIN_DIR="$HOME/bin"
CORPUS_DIR="$HOME/storage/downloads/corpus-cerebral"
APEX_SCRIPT="$CORPUS_DIR/apex_corpus.sh"
DAG_FILE="$REPORT_DIR/hades_dag.json"
DAG_VERIFY="$BIN_DIR/hades_dag_verify.py"
ABI_HEADER="$HADES_DIR/HADES_ABI_v52.h"
CORE_SO="$HADES_DIR/hades_core_v52.so"
AGENT_V92="$HADES_DIR/hades_agent_v92.py"
RUN_DIR="${TMPDIR:-$HOME/.tmp}/hades_run"
SOCK_PATH="$RUN_DIR/hades_c2.sock"

INV_TSV="$REPORT_DIR/TESORO_INVENTORY.tsv"
SHA_TSV="$REPORT_DIR/TESORO_SHA256.tsv"
DUP_TSV="$REPORT_DIR/TESORO_DUPLICADOS.tsv"
MANIFEST_TSV="$FED_DIR/FEDERACION_MANIFEST.tsv"
DAGS_FOUND="$REPORT_DIR/DAGS_SECUNDARIOS.txt"
RUNSV_TXT="$REPORT_DIR/RUNSV_INVENTORY.txt"
TUNEL_TXT="$REPORT_DIR/TUNEL_AUDIT.txt"
CORPUS_PROBE="$REPORT_DIR/APEX_CLI_PROBE.txt"
VERIF_MD="$REPORT_DIR/FEDERACION_VERIFICACION.md"

# Bug #7: Fail-fast de prerequisitos
[[ -f "$CORE_SO" ]]     || { echo "[ERR] Falta $CORE_SO — ejecuta install_hades_v52.sh primero." >&2; exit 2; }
[[ -f "$AGENT_V92" ]]   || { echo "[ERR] Falta $AGENT_V92 — ejecuta install_hades_v52.sh primero." >&2; exit 2; }
[[ -f "$DAG_VERIFY" ]]  || { echo "[ERR] Falta $DAG_VERIFY — ejecuta install_hades_v52.sh primero." >&2; exit 2; }
[[ -f "$APEX_SCRIPT" ]] || { echo "[ERR] Falta $APEX_SCRIPT" >&2; exit 2; }

TMP_WORK="$(mktemp -d "${TMPDIR:-/data/data/com.termux/files/usr/tmp}/hades_fed.XXXXXX")"
cleanup() {
    rm -rf -- "$TMP_WORK"
}
trap cleanup EXIT INT TERM

mkdir -p -- "$REPORT_DIR" "$FED_DIR"
chmod 700 -- "$REPORT_DIR" "$FED_DIR"

SNAPSHOT_TS="$(date -u '+%Y-%m-%dT%H:%M:%SZ')"

# [1/8] Inventario de primer nivel (archipielago del tesoro)
echo "[1/8] Inventario completo del tesoro (-maxdepth 1)..."
{
    printf 'path\tperms\tsize_bytes\tmtime\towner\n'
    find "$HOME" -maxdepth 1 -type d \( \
        -name 'HADES_*' -o -name 'HADES-*' \
        -o -name 'LARA_*' -o -name 'LEVIATAN_*' -o -name 'leviatan_*' -o -name 'Leviathan_*' \
        -o -name 'Abi_final' -o -name 'llama.cpp' \
        -o -name 'skills*' -o -name 'HADES_PROMPTS_MASTER' -o -name 'prompts_extraidos' \
        -o -name 'buscador.onion*' -o -name 'apex-corpus' -o -name 'mi-*' \
    \) -printf '%p\t%M\t%s\t%TY-%Tm-%Td %TH:%TM\t%u\n' 2>/dev/null | sort
} > "$TMP_WORK/inv.tsv"
mv -f -- "$TMP_WORK/inv.tsv" "$INV_TSV"
INV_COUNT="$(awk 'NR>1{c++} END{print c+0}' "$INV_TSV")"

# [2/8] SHA-256 por componente (Bug #3: evita colision de directorios vacios)
echo "[2/8] Calculando SHA-256 por componente (streaming)..."
: > "$TMP_WORK/sha.tsv"
while IFS=$'\t' read -r path perms size mtime owner; do
    [[ "$path" == "path" ]] && continue
    [[ -d "$path" ]] || continue
    file_list="$TMP_WORK/flist.bin"
    find "$path" -maxdepth 3 -type f \( \
        -name '*.so' -o -name '*.py' -o -name '*.sh' -o -name '*.c' \
        -o -name '*.h' -o -name '*.json' -o -name '*.md' -o -name '*.key' \
    \) -print0 2>/dev/null | sort -z > "$file_list"
    if [[ ! -s "$file_list" ]]; then
        sha="empty_dir_$(basename -- "$path")"
    else
        sha="$(xargs -0 -r sha256sum < "$file_list" 2>/dev/null | sha256sum | awk '{print $1}')"
    fi
    printf '%s\t%s\t%s\t%s\n' "$sha" "$path" "$size" "$mtime" >> "$TMP_WORK/sha.tsv"
done < "$INV_TSV"
mv -f -- "$TMP_WORK/sha.tsv" "$SHA_TSV"

# [3/8] Duplicados exactos (excluye empty_dir_*)
echo "[3/8] Detectando duplicados exactos..."
awk -F'\t' '
    $1 !~ /^empty_dir_/ {
        count[$1]++
        paths[$1] = (paths[$1] ? paths[$1] " | " $2 : $2)
    }
    END {
        for (k in count) if (count[k] > 1) printf "%s\t%d\t%s\n", k, count[k], paths[k]
    }
' "$SHA_TSV" | sort -k2,2nr > "$TMP_WORK/dup.tsv"
mv -f -- "$TMP_WORK/dup.tsv" "$DUP_TSV"
DUP_GROUPS="$(wc -l < "$DUP_TSV" | tr -d ' ')"

# [4/8] Consolidacion de codigo fuente unico (Bug #4: distingue unicos vs referencias)
echo "[4/8] Consolidando codigo fuente unico en $FED_DIR..."
printf 'sha8\tarchivo_destino\torigen\n' > "$TMP_WORK/manifest.tsv"
while IFS=$'\t' read -r sha path _ _; do
    [[ -d "$path" ]] || continue
    while IFS= read -r -d '' key_file; do
        [[ -f "$key_file" ]] || continue
        fsha="$(sha256sum -- "$key_file" | awk '{print $1}')"
        base="$(basename -- "$key_file")"
        dest="$FED_DIR/${fsha:0:8}_${base}"
        if [[ ! -f "$dest" ]]; then
            cp -p -- "$key_file" "$dest"
        fi
        printf '%s\t%s\t%s\n' "${fsha:0:8}" "$dest" "$key_file" >> "$TMP_WORK/manifest.tsv"
    done < <(
        find "$path" -maxdepth 2 -type f \( \
            -name 'hades_core*.c' -o -name 'hades_core*.so' \
            -o -name 'hades_agent*.py' -o -name 'HADES_ABI*.h' \
        \) -print0 2>/dev/null
    )
done < "$SHA_TSV"
mv -f -- "$TMP_WORK/manifest.tsv" "$MANIFEST_TSV"
FED_REFS="$(awk 'NR>1{c++} END{print c+0}' "$MANIFEST_TSV")"
FED_UNIQUE="$(awk -F'\t' 'NR>1{u[$2]=1} END{print length(u)}' "$MANIFEST_TSV")"

# [5/8] Materializacion real de prompts/skills + sonda CLI --help (Bugs #1 y #10)
echo "[5/8] Materializando prompts/skills en corpus e inspeccionando CLI..."
CORPUS_DOCS_BEFORE="$(find "$CORPUS_DIR/docs" -type f 2>/dev/null | wc -l | tr -d ' ')"
STAGE_DOCS="$CORPUS_DIR/docs/tesoro_federado"
STAGE_PROMPTS="$STAGE_DOCS/prompts"
mkdir -p -- "$STAGE_PROMPTS"

cat > "$STAGE_DOCS/INDEX_TESORO.md" << MDEOF
# Indice Federado del Tesoro HADES
Snapshot UTC: $SNAPSHOT_TS
Componentes escaneados: $INV_COUNT (primer nivel)
Grupos duplicados reales: $DUP_GROUPS
Archivos nucleo: $FED_UNIQUE unicos ($FED_REFS referencias de origen)

## Fuentes materializadas (maxdepth 4)
MDEOF

PROMPTS_COPIED=0
for src_dir in "$HOME/HADES_PROMPTS_MASTER" "$HOME/prompts_extraidos" "$HOME"/skills*; do
    [[ -d "$src_dir" ]] || continue
    tag="$(basename -- "$src_dir")"
    dest_sub="$STAGE_PROMPTS/$tag"
    mkdir -p -- "$dest_sub"
    n_copied=0
    while IFS= read -r -d '' src_file; do
        rel="${src_file#"$src_dir/"}"
        # Defensa contra rutas relativas anómalas
        [[ "$rel" != /* && "$rel" != *../* ]] || continue
        dst="$dest_sub/$rel"
        mkdir -p -- "$(dirname -- "$dst")"
        if cp -p -- "$src_file" "$dst" 2>/dev/null; then
            n_copied=$((n_copied + 1))
        fi
    done < <(
        find "$src_dir" -maxdepth 4 -type f \
            \( -name '*.md' -o -name '*.txt' -o -name '*.prompt' \) -print0 2>/dev/null
    )
    PROMPTS_COPIED=$((PROMPTS_COPIED + n_copied))
    printf -- '- `%s` (%s archivos materializados en `%s`)\n' "$src_dir" "$n_copied" "$dest_sub" >> "$STAGE_DOCS/INDEX_TESORO.md"
done

HELP_OUT="$(timeout 10 bash "$APEX_SCRIPT" --help 2>&1 || true)"
{
    printf '=== HEAD apex_corpus.sh ===\n'
    head -n 30 -- "$APEX_SCRIPT"
    printf '\n=== CLI probe (--help) ===\n%s\n' "$HELP_OUT"
} > "$TMP_WORK/apex_probe.txt"
mv -f -- "$TMP_WORK/apex_probe.txt" "$CORPUS_PROBE"

CORPUS_STATUS="BLOQUEADO_CLI_DESCONOCIDA"
if printf '%s\n' "$HELP_OUT" | grep -qiE '^[[:space:]]*index\b|--index\b|\bindex[[:space:]]*<'; then
    if timeout 120 bash "$APEX_SCRIPT" index "$STAGE_DOCS" >>"$CORPUS_PROBE" 2>&1; then
        CORPUS_STATUS="INDEXADO_VIA_index"
    else
        CORPUS_STATUS="BLOQUEADO_ERROR_EN_index"
    fi
elif printf '%s\n' "$HELP_OUT" | grep -qiE '^[[:space:]]*build\b|--build\b'; then
    if timeout 120 bash "$APEX_SCRIPT" build >>"$CORPUS_PROBE" 2>&1; then
        CORPUS_STATUS="INDEXADO_VIA_build"
    else
        CORPUS_STATUS="BLOQUEADO_ERROR_EN_build"
    fi
fi
CORPUS_DOCS_AFTER="$(find "$CORPUS_DIR/docs" -type f 2>/dev/null | wc -l | tr -d ' ')"

# [6/8] Escaneo de DAGs secundarios + backup rotativo + registro atomico (Bug #5)
echo "[6/8] Respaldando DAG y registrando componentes federados..."
find "$HOME" -maxdepth 3 -type f -name 'hades_dag.json' 2>/dev/null | sort > "$TMP_WORK/dags.txt"
mv -f -- "$TMP_WORK/dags.txt" "$DAGS_FOUND"

DAG_BEFORE=0
DAG_AFTER=0
read -r DAG_BEFORE DAG_AFTER < <(
python3 - "$DAG_FILE" "$SHA_TSV" "$DAGS_FOUND" << 'PYEOF'
import hashlib, hmac, json, os, secrets, sys, time
from pathlib import Path

dag_path = Path(sys.argv[1])
sha_tsv = Path(sys.argv[2])
dags_found = Path(sys.argv[3])

key = hashlib.sha256(os.uname().release.encode() + b"DEPREDADOR90").digest()
if dag_path.exists():
    raw_bytes = dag_path.read_bytes()
    backup = dag_path.with_suffix(f".json.bak.{int(time.time())}")
    fd_bak = os.open(str(backup), os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600)
    try:
        os.write(fd_bak, raw_bytes)
        os.fsync(fd_bak)
    finally:
        os.close(fd_bak)
    baks = sorted(dag_path.parent.glob("hades_dag.json.bak.*"))
    for old in baks[:-5]:
        try:
            old.unlink()
        except OSError:
            pass
    data = json.loads(raw_bytes.decode("utf-8"))
else:
    data = {"anchor_prev": "0" * 64, "entries": [], "last_hash": "0" * 64}

entries = data.get("entries", [])
before = len(entries)
prev = data.get("last_hash", "0" * 64)

def append_entry(act: str, res_obj: dict):
    global prev
    ts = time.time_ns() // 1000
    nonce = secrets.randbits(63) or 1
    res_str = json.dumps(res_obj, ensure_ascii=False, separators=(",", ":"))[:2000]
    payload = json.dumps({"act": act, "res": res_str}, separators=(",", ":")).encode()
    sha = hashlib.sha256(bytes.fromhex(prev) + payload).hexdigest()
    seal_obj = {"ts": ts, "act": act, "res": res_str, "nonce": nonce, "hash": sha}
    seal = hmac.new(key, json.dumps(seal_obj, sort_keys=True).encode(), hashlib.sha256).hexdigest()
    entries.append({
        "ts": ts, "act": act, "res": res_str,
        "prev": prev, "nonce": nonce, "hash": sha, "seal": seal,
    })
    prev = sha

for line in sha_tsv.read_text(encoding="utf-8").splitlines():
    parts = line.split("\t")
    if len(parts) < 4:
        continue
    append_entry("tesoro_component", {
        "sha256": parts[0], "path": parts[1], "size": parts[2], "mtime": parts[3],
    })

sec_dags = [ln.strip() for ln in dags_found.read_text(encoding="utf-8").splitlines() if ln.strip()]
append_entry("tesoro_dags_scan", {"count": len(sec_dags), "paths": sec_dags[:30]})

data["entries"] = entries
data["last_hash"] = prev
tmp = dag_path.with_suffix(f".json.tmp.{os.getpid()}")
fd = os.open(str(tmp), os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600)
try:
    os.write(fd, json.dumps(data, indent=2, ensure_ascii=False).encode("utf-8"))
    os.fsync(fd)
finally:
    os.close(fd)
os.replace(str(tmp), str(dag_path))
print(before, len(entries))
PYEOF
)

# [7/8] Auditoria runsv (Bug #9: pgrep robusto) y tunel_*.sh
echo "[7/8] Auditando runsv (12 servicios) y scripts tunel_*.sh..."
{
    printf '=== RUNSV INVENTORY (%s) ===\n' "$SNAPSHOT_TS"
    for svc in cloudflared tor mysqld nginx php-fpm frida-server bitcoind \
               dockerd telnetd cupsd busybox-httpd crond; do
        pid="$(pgrep -f "runsv[[:space:]]+${svc}(\$|[[:space:]])" 2>/dev/null | head -n 1 || true)"
        if [[ -n "$pid" ]]; then
            printf '[ACTIVO]   %-16s runsv_pid=%s\n' "$svc" "$pid"
        else
            printf '[INACTIVO] %-16s -\n' "$svc"
        fi
    done
    printf '\n=== PUERTOS TCP EN ESCUCHA ===\n'
    if command -v ss >/dev/null 2>&1; then
        ss -ltnp 2>/dev/null || ss -ltn 2>/dev/null || true
    elif command -v netstat >/dev/null 2>&1; then
        netstat -ltn 2>/dev/null || true
    else
        printf '(ss/netstat no disponibles)\n'
    fi
} > "$TMP_WORK/runsv.txt"
mv -f -- "$TMP_WORK/runsv.txt" "$RUNSV_TXT"

{
    printf '=== TUNEL AUDIT (%s) ===\n' "$SNAPSHOT_TS"
    printf 'DECISION: DORMIR hasta implementar WireGuard P2P o auth HMAC verificada.\n\n'
    for tf in "$HOME"/tunel_hades.sh "$HOME"/tunel[2-9].sh; do
        [[ -f "$tf" ]] || continue
        printf -- '--- %s ---\n' "$tf"
        grep -nE 'cloudflared|mcp_termux|trycloudflare|--url|--port|--token|--host|http://|https://' "$tf" || printf '(sin coincidencias)\n'
    done
} > "$TMP_WORK/tunel.txt"
mv -f -- "$TMP_WORK/tunel.txt" "$TUNEL_TXT"

# [8/8] Header ABI v5.2 + link test real contra hades_core_v52.so (Bug #6)
echo "[8/8] Sincronizando HADES_ABI_v52.h y ejecutando link test real..."
cat << 'HEOF' > "$TMP_WORK/HADES_ABI_v52.h"
#ifndef HADES_ABI_V52_H
#define HADES_ABI_V52_H

#include <stddef.h>
#include <stdint.h>

#define HADES_ABI_V52        0x00050200U
#define HADES_SIGNATURE      0x48414445535F564FULL
#define HADES_MAX_OPCODE     4096U
#define HADES_REPLAY_SLOTS   1024U
#define HADES_MAX_PAYLOAD    16U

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

#define OP_XOR    0x110U
#define OP_SWAP   0x220U
#define OP_CHK    0x330U
#define OP_NOP    0x440U
#define OP_CMP    0x550U
#define OP_PING   0x880U
#define OP_TIME   0xBB0U
#define OP_COMP   0xE10U
#define OP_DECOMP 0xE20U

uint32_t hades_version_v52(void);
int hades_init_v52(const char *hex_key);
int hades_sign_v52(JetPacketV52 *pkt);
int dispatch_packet_v52(JetPacketV52 *in, JetPacketV52 *out);

#endif
HEOF
mv -f -- "$TMP_WORK/HADES_ABI_v52.h" "$ABI_HEADER"

ABI_CHECK="NO_COMPILADOR"
CC_BIN=""
command -v clang >/dev/null 2>&1 && CC_BIN="clang"
[[ -z "$CC_BIN" ]] && command -v gcc >/dev/null 2>&1 && CC_BIN="gcc"
if [[ -n "$CC_BIN" ]]; then
    cat > "$TMP_WORK/abi_link_test.c" << 'CEOF'
#include "HADES_ABI_v52.h"
#include <stdio.h>
int main(void) {
    JetPacketV52 p = {0};
    p.version = HADES_ABI_V52;
    if (hades_version_v52() != HADES_ABI_V52) {
        fprintf(stderr, "version mismatch\n");
        return 1;
    }
    if (hades_init_v52("0000000000000000000000000000000000000000000000000000000000000000") != 0) {
        fprintf(stderr, "init failed\n");
        return 2;
    }
    return 0;
}
CEOF
    if "$CC_BIN" -Wall -Wextra -Werror -I"$HADES_DIR" "$TMP_WORK/abi_link_test.c" \
        "$CORE_SO" -Wl,-rpath,"$HADES_DIR" -o "$TMP_WORK/abi_link_test" >/dev/null 2>&1 \
        && "$TMP_WORK/abi_link_test"; then
        ABI_CHECK="OK_${CC_BIN^^}+LINK_OK"
    else
        ABI_CHECK="ERROR_${CC_BIN^^}+LINK_FAIL"
    fi
fi

# Bug #8: Verificacion de cadena DAG (incluye anchor_prev)
DAG_VERIFY_OUT="$(python3 "$DAG_VERIFY" 2>&1 || true)"

cat << MDEOF > "$TMP_WORK/FEDERACION_VERIFICACION.md"
# FEDERACION_VERIFICACION — HADES Tesoro -> Corpus Cerebral (v2.0)

- Snapshot UTC: \`$SNAPSHOT_TS\`
- Respuesta A/B: \`install_hades_v52.sh\` = **A (endurecimiento)**; \`hades_federar_tesoro.sh\` = **B (federacion)**

## 1. Inventario
- Directorios escaneados (-maxdepth 1): **$INV_COUNT** (\`$INV_TSV\`)
- Hashes SHA-256 (empty_dir aislado): \`$SHA_TSV\`

## 2. Duplicados
- Grupos reales con hash identico: **$DUP_GROUPS** (\`$DUP_TSV\`)

## 3. Codigo fuente unico consolidado
- Archivos unicos en \`$FED_DIR\`: **$FED_UNIQUE**
- Referencias de origen en \`$MANIFEST_TSV\`: **$FED_REFS**

## 4. Corpus Cerebral (\`apex_corpus.sh\`)
- Prompts/skills materializados (-maxdepth 4): **$PROMPTS_COPIED**
- Docs antes: **$CORPUS_DOCS_BEFORE** | Docs despues: **$CORPUS_DOCS_AFTER**
- Estado indexacion: \`$CORPUS_STATUS\`
- Sonda real de CLI: \`$CORPUS_PROBE\`

## 5. DAG Criptografico (\`hades_dag.json\`)
- Bloques antes: **$DAG_BEFORE** | Bloques despues: **$DAG_AFTER**
- Backup rotativo: ultimos 5 \`hades_dag.json.bak.*\`
- Verificacion (\`hades_dag_verify.py\`): \`$DAG_VERIFY_OUT\`
- DAGs secundarios detectados: \`$DAGS_FOUND\`

## 6. runsv (12 servicios) y puertos
- Reporte: \`$RUNSV_TXT\`
- Mitigacion de colision: HADES v92 usa socket Unix \`$SOCK_PATH\` (0 puertos TCP abiertos).

## 7. Tunel (\`tunel_hades.sh\`)
- Reporte: \`$TUNEL_TXT\`
- Decision operativa: **DORMIR** hasta WireGuard P2P o auth HMAC verificada.

## 8. Sincronia ABI
- Header: \`$ABI_HEADER\`
- Verificacion y link test real: \`$ABI_CHECK\`
MDEOF
mv -f -- "$TMP_WORK/FEDERACION_VERIFICACION.md" "$VERIF_MD"

echo "[OK] Federacion v2.0 completada: $VERIF_MD"
echo "     Inv=$INV_COUNT | Dup=$DUP_GROUPS | Unicos=$FED_UNIQUE (refs=$FED_REFS) | Prompts=$PROMPTS_COPIED | DAG=${DAG_BEFORE}->${DAG_AFTER} | ABI=$ABI_CHECK | Corpus=$CORPUS_STATUS"

