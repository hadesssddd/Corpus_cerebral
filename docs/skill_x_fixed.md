---
name: systematic-debugging
description: Trigger this AUTOMATICALLY anytime you encounter a stack trace, test failure, production bug, or unexpected behavior. Do NOT guess the fix, propose code changes, or call replace_file_content before passing gates G0→G1→G2→G3 with every state transition appended to /tmp/debug-trace.log. Any code edit without a prior logged HYPOTHESIS line is a mechanical VIOLATION. The persistent STRIKES counter in the log enforces a hard HALT at 3. Toda transición se ejecuta mediante /tmp/dbg_lib.sh con `source` explícito en cada run_command aislado; sin `source`, el shell no conoce el protocolo.
---

# Systematic Debugging — Protocolo Ejecutable (Máquina de Estados G0→G3)

## Overview

Este documento no es una guía: es una máquina de estados con estado persistente en `/tmp/debug-trace.log` y ejecutable en `/tmp/dbg_lib.sh`. **Si un evento no está en el log, no ocurrió. Si el log contiene una secuencia prohibida, la sesión es inválida.**

**Ley de Hierro (forma ejecutable):** la transición a `EDIT` es imposible sin una línea `HYPOTHESIS` previa en el mismo incidente y sin `G1_PASS=1`. El contador de strikes vive en disco, nunca en la memoria del modelo: complejidad de estado O(1) por transición, O(N) por auditoría de incidente. Ninguna función `dbg_*` depende de variables de shell que no estén persistidas en disco (`/tmp/dbg_inc`, `/tmp/debug-trace.log`), porque cada `run_command` abre un shell nuevo.

```
G0 TRIGGER → G1 INVESTIGACIÓN → G2 HIPÓTESIS+EDIT ÚNICO → G3 VERIFICACIÓN → DONE
                  ↑ BLOQUEO          ↑ VERIFY=FAIL: REVERT → STRIKE → (strikes<3: re-G2 | strikes≥3: HALT)
```

### Invariantes I1–I7 (verificables por inspección del log)

- **I1** — Ninguna línea `EDIT` sin línea `HYPOTHESIS` previa en el mismo incidente.
- **I2** — Ninguna línea `EDIT` cuyo `file=` carezca de `READ` previo con la misma cadena `file=`.
- **I3** — Máximo UN (1) `EDIT` por `HYPOTHESIS`. Prohibido empaquetar limpieza de formato, typos o fixes ajenos al bug.
- **I4** — Ningún `EDIT` posterior a `VERIFY result=FAIL` sin `REVERT` intermedio.
- **I5** — Ninguna línea de actividad posterior a `HALT`, con tres excepciones mecánicas: `VIOLATION`, `STRIKE` y `HALT` (el motor de sanción escribe después del cierre para dejar rastro).
- **I6** — Ningún `EDIT` sin `REPRO result=FAIL_CONFIRMED` (o `REPRO result=BLOCKED` + `TELEMETRY` en ≥2 fronteras) en el incidente.
- **I7** — Todo gate fallido emite su frase literal de bloqueo y registra línea `BLOCKED` antes de cualquier otra salida.

El log es append-only: prohibido truncar, editar o borrar `/tmp/debug-trace.log`. Es evidencia forense auditable por un humano con `grep`.

## Bootstrap de Entorno (obligatorio antes de G0)

Idempotente: `touch` no trunca, y la biblioteca se reescribe completa en cada ejecución para propagar correcciones sin perder evidencia.

```bash
# Termux — dependencias exactas
pkg update -y
pkg install -y coreutils grep sed gawk proot termux-tools

# /tmp escribible (Termux puro no lo monta: ejecutar el protocolo dentro de `termux-chroot`)
mkdir -p /tmp 2>/dev/null || true
[ -w /tmp ] || { printf 'BLOQUEO G0: /tmp no escribible — ejecuta termux-chroot y reinicia G0. Sin log no hay enforcement.\n' >&2; exit 1; }
touch /tmp/debug-trace.log

cat > /tmp/dbg_lib.sh <<'DBGLIB'
#!/data/data/com.termux/files/usr/bin/bash
# dbg_lib.sh — biblioteca única del protocolo G0→G3. Sin estado en memoria.
set -Eeuo pipefail

readonly US=$'\x1f'
: "${DBG_LOG:=/tmp/debug-trace.log}"
readonly DBG_INC_FILE=/tmp/dbg_inc

dbg_ts() { date '+%Y-%m-%dT%H:%M:%S%z'; }

# count PATTERN -> entero; tolera ausencia de match bajo set -u/set -e y pipefail.
count_fixed() {
  local tok="$1" inc="$2" n
  n=$(grep -cE -- "${tok}incident=${inc}(|$)" "$DBG_LOG" 2>/dev/null || true)
  printf "%s" "${n:-0}"
}
count() {
  local n
  n=$(grep -cF -- "$1" "$DBG_LOG" 2>/dev/null || true)
  printf '%s' "${n:-0}"
}

# dbg_log TOKEN INC clave=valor...  — único punto de escritura del log.
dbg_log() {
  local tok="$1" inc="$2"; shift 2
  local line kv
  line="[$(dbg_ts)] ${tok}${US}incident=${inc}"
  for kv in "$@"; do line="${line}${US}${kv}"; done
  printf '%s\n' "$line" >> "$DBG_LOG"
}

dbg_init() {
  mkdir -p /tmp 2>/dev/null || true
  if [ ! -w /tmp ]; then
    printf 'BLOQUEO G0: /tmp no escribible — ejecuta termux-chroot y reinicia G0. Sin log no hay enforcement.\n' >&2
    return 1
  fi
  touch "$DBG_LOG"
  return 0
}

dbg_inc() { cat "$DBG_INC_FILE" 2>/dev/null || true; }

dbg_reset_incident() {
  local inc="$1"
  printf '%s\n' "$inc" > "$DBG_INC_FILE"
  dbg_log TRIGGER "$inc" "signal=${2:-anomaly}" "origin=${3:-reopen_manual}"
  printf '%s\n' "$inc"
}

dbg_trigger() {
  local signal="$1" origin="$2" inc n
  dbg_init || return 1
  case "$signal" in
    stack_trace|test_failure|prod_bug|anomaly) ;;
    *) printf 'BLOQUEO G0: signal inválido (%s) — incidente no creado.\n' "$signal" >&2; return 1 ;;
  esac
  n=$(count "TRIGGER${US}")
  inc="INC-$((n+1))"
  printf '%s\n' "$inc" > "$DBG_INC_FILE"
  dbg_log TRIGGER "$inc" "signal=$signal" "origin=$origin"
  printf '%s\n' "$inc"
}

dbg_read_stack()  { dbg_log READ  "$1" "type=stacktrace" "scope=full"; }
dbg_read_file()   { dbg_log READ  "$1" "file=$2" "lines=$3" "context=±50"; }
dbg_grep()        { dbg_log GREP  "$1" "pattern=$2" "scope=defs+usos" "hits=$3"; }
dbg_repro_fail()  { dbg_log REPRO "$1" "result=FAIL_CONFIRMED" "script=$2" "exit=$3"; }
dbg_repro_block() { dbg_log REPRO "$1" "result=BLOCKED" "reason=$2"; }
dbg_telemetry()   { dbg_log TELEMETRY "$1" "layer=$2" "in=$3" "out=$4"; }

dbg_hyp() {
  local inc="$1" n
  n=$(count_fixed "HYPOTHESIS" "$inc"); n=$((n+1))
  dbg_log HYPOTHESIS "$inc" "id=HYP-$n" "root_cause=$2" "evidence=$3" "minimal_change=$4" "expected_observable=$5"
  printf 'HYP-%s\n' "$n"
}

dbg_edit()  { dbg_log EDIT    "$1" "file=$2" "hunk=1" "hypothesis=$3"; }
dbg_verify(){ dbg_log VERIFY  "$1" "result=$2" "cmd=$3" "hypothesis=$4"; }
dbg_suite() { dbg_log SUITE   "$1" "result=$2" "regressions=$3" "scope=$4"; }
dbg_revert(){ dbg_log REVERT  "$1" "file=$2" "hypothesis=$3" "restored=estado_exacto_pre_edit"; }

dbg_block() {
  local inc="$1" gate="$2" missing="$3"
  dbg_log BLOCKED "$inc" "gate=$gate" "missing=$missing"
  printf 'BLOQUEO %s: %s — edición de código DENEGADA.\n' "$gate" "$missing" >&2
  return 1
}

dbg_g1_pass() {
  local inc="$1" sig="$2" rst rf g rpc rb tl
  rst=$(count "READ${US}incident=$inc${US}type=stacktrace")
  rf=$(count  "READ${US}incident=$inc${US}file=")
  g=$(count   "GREP${US}incident=$inc")
  rpc=$(count "REPRO${US}incident=$inc${US}result=FAIL_CONFIRMED")
  rb=$(count  "REPRO${US}incident=$inc${US}result=BLOCKED")
  tl=$(count  "TELEMETRY${US}incident=$inc")
  if [ "$sig" = "stack_trace" ]; then { [ "$rst" -ge 1 ] || [ "$rf" -ge 1 ]; } || return 1; else [ "$rf" -ge 1 ] || return 1; fi
  { [ "$rf" -ge 1 ] && [ "$g" -ge 1 ]; } || return 1
  { [ "$rpc" -ge 1 ] || { [ "$rb" -ge 1 ] && [ "$tl" -ge 2 ]; }; } || return 1
  return 0
}

dbg_g2_pass() {
  local inc="$1" sig="$2" h e
  dbg_g1_pass "$inc" "$sig" || return 1
  h=$(count_fixed "HYPOTHESIS" "$inc")
  e=$(count_fixed "EDIT" "$inc")
  [ "$h" -gt "$e" ] || return 1
  return 0
}

dbg_strike() {
  local inc="$1" cause="$2" st
  st=$(count_fixed "STRIKE" "$inc"); st=$((st+1))
  dbg_log STRIKE "$inc" "count=$st" "cause=$cause"
  if [ "$st" -ge 3 ] && [ "$(count_fixed "HALT" "$inc")" -eq 0 ]; then
    dbg_log HALT "$inc" "reason=3_STRIKES" "state=FROZEN"
    printf 'HALT G3: STRIKES 3/3 — protocolo detenido. Informe forense: /tmp/bug-report.md. Se requiere decisión humana para reabrir el incidente.\n' >&2
  fi
}

# dbg_seq_audit INC -> líneas "code|detail". Campos: $1=[ts] TOKEN  $2=incident=  $3..=clave=valor
dbg_seq_audit() {
  local inc="$1"
  [ -r "$DBG_LOG" ] || return 1
  awk -F'\037' -v inc="incident=$inc" '
    FNR==NR {
      if ($2 != inc) next
      tok=$1; sub(/^\[[^]]*\] /,"",tok)
      if (tok=="REPRO") { if ($0 ~ /result=FAIL_CONFIRMED/) ok=1; else if ($0 ~ /result=BLOCKED/) blk=1 }
      if (tok=="TELEMETRY") tl++
      next
    }
    $2 != inc { next }
    {
      tok=$1; sub(/^\[[^]]*\] /,"",tok)
      g1 = (ok || (blk && tl>=2))
      if (halted==1 && tok!="HALT" && tok!="STRIKE" && tok!="VIOLATION") print "V5|actividad tras HALT: " tok
      if (tok=="HYPOTHESIS") { hyp=1 }
      else if (tok=="READ") { if ($3 ~ /^file=/) seen[$3]=1; if ($0 ~ /type=stacktrace/) stack_seen=1 }
      else if (tok=="EDIT") {
        if (hyp==0) print "V1|EDIT sin HYPOTHESIS previa en el incidente"
        if (hyp==2) print "V2|segundo EDIT sin HYPOTHESIS nueva (monocambio violado)"
        if (seen[$3]!=1 && stack_seen!=1) print "V3|EDIT sin READ previo de " substr($3,6)
        if (fail==1) print "V4|EDIT tras VERIFY FAIL sin REVERT"
        if (g1!=1) print "V6|EDIT sin REPRO FAIL_CONFIRMED ni (BLOCKED+2 TELEMETRY)"
        hyp=2
      }
      else if (tok=="VERIFY") {
        hyp=0
        if ($0 ~ /result=FAIL/) fail=1
        else if ($0 ~ /result=PASS/) { fail=0; if (v7==1) print "V7|VERIFY PASS consecutivo sin SUITE regressions=0"; v7=1 }
      }
      else if (tok=="REVERT") { fail=0; hyp=0 }
      else if (tok=="SUITE") { if ($0 ~ /regressions=0/) v7=0 }
      else if (tok=="HALT") { halted=1 }
      else if (tok=="DONE") { if (v7==1) { print "V7|DONE sin SUITE regressions=0 tras VERIFY PASS"; v7=0 } }
    }
    END { if (v7==1) print "V7|VERIFY PASS sin SUITE regressions=0 posterior" }
  ' "$DBG_LOG" "$DBG_LOG"
}

# dbg_audit INC — cada detección se convierte en VIOLATION + STRIKE ejecutable (idempotente).
dbg_audit() {
  local inc="$1" v code detail
  dbg_seq_audit "$inc" | while IFS= read -r v; do
    [ -n "$v" ] || continue
    code=${v%%|*}; detail=${v#*|}
    if [ "$(count "VIOLATION${US}incident=$inc${US}code=$code${US}detail=$detail")" -eq 0 ]; then
      dbg_log VIOLATION "$inc" "code=$code" "detail=$detail"
      dbg_strike "$inc" "VIOLACION_$code"
    fi
  done
}

dbg_done_pass() {
  local inc="$1" vp sz st vi le lp
  vp=$(count "VERIFY${US}incident=$inc${US}result=PASS")
  sz=$(count "SUITE${US}incident=$inc${US}result=PASS${US}regressions=0")
  st=$(count_fixed "STRIKE" "$inc")
  vi=$(count_fixed "VIOLATION" "$inc")
  le=$(grep -nE -- "EDIT${US}incident=${inc}(${US}|$)" "$DBG_LOG" | tail -1 | cut -d: -f1 || true); le=${le:-0}
  lp=$(grep -nE -- "VERIFY${US}incident=${inc}${US}result=PASS" "$DBG_LOG" | tail -1 | cut -d: -f1 || true); lp=${lp:-0}
  [ "$vp" -ge 1 ] && [ "$sz" -ge 1 ] && [ "$st" -lt 3 ] && [ "$vi" -eq 0 ] \
    && [ "$lp" -gt "$le" ] && [ -z "$(dbg_seq_audit "$inc")" ]
}

DBGLIB

bash -n /tmp/dbg_lib.sh && printf 'LIB OK: /tmp/dbg_lib.sh sintaxis válida\n' || { printf 'BLOQUEO G0: dbg_lib.sh corrupta\n' >&2; exit 1; }
source /tmp/dbg_lib.sh
dbg_init && printf 'BOOTSTRAP OK: log idempotente, listo para G0\n'
```

**Contrato de invocación:** todo `run_command` posterior empieza con `source /tmp/dbg_lib.sh` y obtiene el incidente con `INC=$(dbg_inc)`. Las funciones de gate retornan 1 por diseño; se invocan como `dbg_g1_pass "$INC" "$SIGNAL" || dbg_block "$INC" G1 P1.4`.

## Formato Obligatorio del Log Forense

```
[<timestamp ISO-8601>] <TOKEN>\x1f incident=<INC>\x1f clave=valor\x1f clave=valor
```

- Separador EXACTO entre campos: `\x1f` (Unit Separator, byte 0x1F, no embebible por entrada de usuario). En bruto se ve como `^_` con `cat -v`.
- Lectura humana: `cat -v /tmp/debug-trace.log` o `tr '\037' '|' < /tmp/debug-trace.log`.
- Parseo mecánico: `awk -F'\037'`.
- **Orden de campos fijo:** tras `incident=`, el primer campo es la clave discriminante — `result=` en `REPRO`/`VERIFY`/`SUITE`, `file=` en `READ`/`EDIT`. Los parsers dependen de esa posición.
- Tokens legales: `TRIGGER READ GREP REPRO TELEMETRY BLOCKED HYPOTHESIS EDIT VERIFY SUITE REVERT STRIKE HALT VIOLATION DONE`.
- La ruta se escribe SIEMPRE idéntica (absoluta) en `READ` y `EDIT` para que I2 sea verificable por igualdad de cadena.

Ejemplo de dos líneas consecutivas (visualizadas con `tr`):

```
[2026-01-01T00:00:00+0000] READ|incident=INC-1|file=/srv/app/a.sh|lines=10-40|context=±50
[2026-01-01T00:00:01+0000] EDIT|incident=INC-1|file=/srv/app/a.sh|hunk=1|hypothesis=HYP-1
```

## When to Use — Disparo Automático (GATE G0)

Condición booleana de disparo:

```
G0_TRIG = (stack_trace_visible ∨ test_exit_code≠0 ∨ production_alert ∨ desviación_del_comportamiento_especificado)
```

Al evaluarse `G0_TRIG=1`, crear el incidente y anclarlo en disco:

```bash
source /tmp/dbg_lib.sh
INC=$(dbg_trigger stack_trace "/srv/app/a.sh:42"); printf 'INCIDENTE ACTIVO: %s\n' "$INC"
# señal válida: stack_trace | test_failure | prod_bug | anomaly
```

`G0_PASS = (línea TRIGGER registrada) ∧ (signal ∈ {stack_trace, test_failure, prod_bug, anomaly})`. Si `G0_PASS=0`, el incidente no existe y todo `EDIT` posterior es `VIOLATION V1`.

## Phase 1: Root Cause Investigation (GATE G1)

Prohibido invocar `replace_file_content` mientras `G1_PASS=0`. Precondiciones booleanas:

### P1.1 — Lectura completa del stack trace (o del punto de entrada si no existe trace)

```bash
source /tmp/dbg_lib.sh; INC=$(dbg_inc)
# Existe stack trace:
dbg_read_stack "$INC"
# No existe stack trace: dbg_read_file "$INC" /ruta/entrada 1-60 y continuar en P1.2.
```

### P1.2 — view_file del archivo origen con contexto ±50 líneas

```bash
source /tmp/dbg_lib.sh; INC=$(dbg_inc)
dbg_read_file "$INC" /ruta/absoluta/origen 120-220
```

### P1.3 — grep_search de definiciones y usos del símbolo que falla

```bash
source /tmp/dbg_lib.sh; INC=$(dbg_inc)
dbg_grep "$INC" "simbolo_que_falla" 7
```

### P1.4 — Reproducción aislada o telemetría de fronteras

```bash
source /tmp/dbg_lib.sh; INC=$(dbg_inc)
# Caso A: repro aislado (write_to_file → run_command), debe fallar determinista antes de cualquier fix.
dbg_repro_fail "$INC" "/tmp/repro_$INC.sh" 1

# Caso B: repro imposible (multi-capa sin entrada aislable).
dbg_repro_block "$INC" "sin punto de entrada aislable: dependencia de daemon externo"
# Inyectar telemetría en ≥2 fronteras; cada sonda es un EDIT completo
# (exige HYPOTHESIS id=TELE-n + READ previo del archivo a instrumentar + REVERT al retirarla).
dbg_telemetry "$INC" "frontera_http" "payload=<bytes>" "status=<codigo>"
dbg_telemetry "$INC" "frontera_db" "query=<sql>" "rows=<n>"
```

### Evaluación booleana G1

```
G1_PASS = P1.1 ∧ P1.2 ∧ P1.3 ∧ (P1.4a ∨ (P1.4b ∧ TELEMETRY≥2))
```

```bash
source /tmp/dbg_lib.sh; INC=$(dbg_inc); SIGNAL=stack_trace
dbg_g1_pass "$INC" "$SIGNAL" || dbg_block "$INC" G1 "P1.4 incompleta: falta REPRO FAIL_CONFIRMED o (BLOCKED + 2 TELEMETRY)"
```

Si `dbg_g1_pass` retorna 1, el ÚNICO texto permitido hacia el usuario es la frase literal:

`BLOQUEO G1: <P1.x incumplida> — edición de código DENEGADA.`

Prohibido improvisar ante vacíos: si el dato falta, se registra `BLOCKED` con el dato faltante y se recolecta más evidencia. Nunca se “asume”.

## Phase 2: Hypothesis & Minimal Fix (GATE G2)

### Formato literal OBLIGATORIO de hipótesis (una línea, claves completas, ANTES de cualquier edit)

```
HYPOTHESIS\x1fincident=<INC>\x1fid=HYP-<n>\x1froot_cause=<una sola afirmación causal>\x1fevidence=<READ|GREP|REPRO|TELEMETRY>:<detalle>\x1fminimal_change=<archivo>:<líneas> → <mutación exacta>\x1fexpected_observable=<salida exacta esperada del repro>
```

```bash
source /tmp/dbg_lib.sh; INC=$(dbg_inc)
HYP=$(dbg_hyp "$INC" \
  "índice de array desbordado al iterar hasta len en vez de len-1" \
  "READ:/srv/app/a.sh:120-220,REPRO:/tmp/repro_$INC.sh:exit=1" \
  "/srv/app/a.sh:134 → for i in 0..len-1" \
  "repro_$INC.sh imprime OK y exit=0")
```

### Gate pre-edit (ejecutar ANTES de cada replace_file_content)

```bash
source /tmp/dbg_lib.sh; INC=$(dbg_inc); SIGNAL=stack_trace
dbg_g2_pass "$INC" "$SIGNAL" || dbg_block "$INC" G2 "hipótesis ausente/consumida o G1 incompleto"
```

Si retorna 1, frase literal obligatoria:

`BLOQUEO G2: <hipótesis ausente/consumida o G1 incompleto> — edición de código DENEGADA.`

### Edición mínima y registro

- Exactamente UNA llamada a `replace_file_content` por `HYPOTHESIS`: un hunk, un archivo. Cambios multi-archivo = hipótesis encadenadas con `VERIFY` entre cada una.
- Inmediatamente después del edit, registrar:

```bash
source /tmp/dbg_lib.sh; INC=$(dbg_inc)
dbg_edit "$INC" /ruta/absoluta "$HYP"
```

Un segundo `EDIT` sin nueva `HYPOTHESIS` es `VIOLATION V2`. Un `EDIT` de un archivo sin `READ` previo es `VIOLATION V3`.

## Phase 3: Verification & 3 Strikes (GATE G3)

### VERIFY (run_command del repro)

```bash
source /tmp/dbg_lib.sh; INC=$(dbg_inc)
# PASS:
dbg_verify "$INC" PASS "/tmp/repro_$INC.sh" "$HYP"
# FAIL:
dbg_verify "$INC" FAIL "/tmp/repro_$INC.sh" "$HYP"
```

### Tras VERIFY PASS: suite adyacente obligatoria

Todo `VERIFY result=PASS` es inválido sin `SUITE` posterior. Ejecutar con `run_command` los tests del módulo afectado y registrar:

```bash
source /tmp/dbg_lib.sh; INC=$(dbg_inc)
dbg_suite "$INC" PASS 0 "tests/modulo_afectado"
```

Si `regressions>0`, el fix falló: aplicar el camino FAIL (REVERT → STRIKE).

### Tras VERIFY FAIL: REVERT inmediato (obligatorio antes de cualquier nueva hipótesis)

```bash
source /tmp/dbg_lib.sh; INC=$(dbg_inc)
dbg_revert "$INC" /ruta/absoluta "$HYP"
dbg_audit "$INC"
dbg_strike "$INC" VERIFY_FAIL
```

Prohibido apilar fixes sobre fixes fallidos: `EDIT` posterior a `VERIFY result=FAIL` sin `REVERT` intermedio es `VIOLATION V4` → REVERT forzado + STRIKE.

## Motor Persistente de STRIKES — HALT a ≥3 (estado en disco, nunca en memoria del modelo)

Un único punto de incremento: `dbg_strike`. Toda violación detectada por la auditoría entra por el mismo contador, de modo que el HALT cubre tanto fixes fallidos como violaciones de secuencia.

```bash
source /tmp/dbg_lib.sh; INC=$(dbg_inc)
dbg_strike "$INC" "VERIFY_FAIL"        # cause ∈ {VERIFY_FAIL, VIOLACION_V1..V7}
```

`dbg_strike` escribe `STRIKE` con `count=<n>` y, al alcanzar 3, emite `HALT reason=3_STRIKES state=FROZEN` y la frase literal:

`HALT G3: STRIKES 3/3 — protocolo detenido. Informe forense: /tmp/bug-report.md. Se requiere decisión humana para reabrir el incidente.`

Cualquier token posterior a `HALT` (excepto `VIOLATION`, `STRIKE`, `HALT`) es `VIOLATION V5` e invalida la sesión completa.

## Auditoría Mecánica de Secuencia (tras cada REVERT y antes de DONE)

`dbg_seq_audit` detecta V1–V7 y emite `code|detail`; `dbg_audit` convierte cada detección en `VIOLATION` + `STRIKE` ejecutable, con guarda de idempotencia para que reauditar no infle el contador.

```bash
source /tmp/dbg_lib.sh; INC=$(dbg_inc)
# Solo diagnóstico:
dbg_seq_audit "$INC"
# Sanción ejecutable (VIOLATION + STRIKE por detección, idempotente):
dbg_audit "$INC"
```

Detección por código, todas mecánicas sobre el log:

| Código | Condición detectada |
|---|---|
| V1 | `EDIT` sin `HYPOTHESIS` previa en el incidente |
| V2 | segundo `EDIT` sin `HYPOTHESIS` nueva |
| V3 | `EDIT` con `file=` sin `READ` previo con la misma cadena |
| V4 | `EDIT` tras `VERIFY result=FAIL` sin `REVERT` |
| V5 | actividad tras `HALT` |
| V6 | `EDIT` sin `REPRO FAIL_CONFIRMED` ni (`BLOCKED` + ≥2 `TELEMETRY`) |
| V7 | `VERIFY PASS` (o `DONE`) sin `SUITE regressions=0` posterior |

Sanción estándar por `VIOLATION V1–V7`: REVERT inmediato del edit implicado + STRIKE en el mismo contador persistente.

## Red Flags → Detección Mecánica

| Red-Flag (narrativa prohibida) | Detección mecánica en `/tmp/debug-trace.log` | Código |
|---|---|---|
| "Quick fix por ahora, investigo después" | `EDIT` en incidente sin `REPRO result=FAIL_CONFIRMED` ni (`REPRO result=BLOCKED` + ≥2 `TELEMETRY`) | V6 (gate G1) |
| "Cambio X a ver si funciona" | `EDIT` sin línea `HYPOTHESIS` previa en el mismo incidente | V1 |
| Proponer fixes sin leer el archivo origen del error | `EDIT file=F` sin `READ file=F` previo (igualdad exacta de cadena) | V3 |
| ≥3 cambios no relacionados en un solo intento | ≥2 líneas `EDIT` entre una `HYPOTHESIS` y su `VERIFY` | V2 |
| Apilar fixes sobre fixes fallidos | `EDIT` posterior a `VERIFY result=FAIL` sin `REVERT` intermedio | V4 |
| Nuevo bug no relacionado tras cada fix (rot arquitectónico) | `VERIFY result=PASS` sin `SUITE regressions=0` posterior; a la 3ª recurrencia el contador de STRIKES fuerza HALT | V7 (gate G3) |
| Continuar tras 3 fallos | Cualquier token posterior a `HALT` del incidente (excepto `VIOLATION`, `STRIKE`, `HALT`) | V5 |
| Declarar victoria sin verificación | `DONE` sin `VERIFY result=PASS` posterior al último `EDIT`, o con `STRIKES≥3`, o con `dbg_seq_audit` no limpio | gate DONE |

## HALT — Reporte Forense Obligatorio

Al alcanzar `HALT`, escribir `/tmp/bug-report.md` con `write_to_file` usando exactamente estas secciones:

```markdown
# BUG REPORT — <INC>
- Síntoma: <salida/error exacto>
- TRIGGER original: <signal + origin>
- Hipótesis probadas: <por cada HYP-<n>: root_cause, evidence, resultado VERIFY>
- Ediciones revertidas: <ruta:hunk por cada REVERT>
- STRIKES: 3/3 — causa por strike
- Causa raíz: NO DETERMINADA
- Preguntas de alineación arquitectónica: <enumeradas>
- Estado: REQUIERE DECISIÓN HUMANA — reabrir exige nuevo incidente autorizado explícitamente
```

Tras el reporte: notificar al usuario con la frase `HALT G3:` y detenerse. Silencio de código absoluto para ese incidente. Reapertura únicamente con `dbg_reset_incident "INC-<n+1>" anomaly reopen_humano`.

## DONE — Criterios de Cierre Medibles

```
DONE_PASS = D1 ∧ D2 ∧ D3 ∧ D4 ∧ D5
D1: ∃ VERIFY result=PASS posterior (línea-número mayor) al último EDIT del incidente
D2: ∃ SUITE regressions=0 posterior a ese VERIFY
D3: STRIKES < 3
D4: cero líneas VIOLATION en el incidente
D5: dbg_seq_audit "$INC" devuelve salida vacía (secuencia I1–I7 íntegra)
```

```bash
source /tmp/dbg_lib.sh; INC=$(dbg_inc)
dbg_done_pass "$INC"
```

Solo si `dbg_done_pass "$INC"` retorna 0, cerrar:

```bash
source /tmp/dbg_lib.sh; INC=$(dbg_inc); ST=$(count "STRIKE${US}incident=$INC")
dbg_log DONE "$INC" "root_cause=índice de array desbordado al iterar hasta len" "fix=/srv/app/a.sh:1" "strikes=$ST" "regressions=0" "audit=CLEAN"
```

Si `dbg_done_pass` retorna 1, salida nula: el incidente NO está cerrado y continúa en G2/G3 según su estado real.

## Mapeo Herramientas → Líneas de Log (compatibilidad total)

| Herramienta | Uso obligatorio en este protocolo | Línea que produce |
|---|---|---|
| `view_file` | P1.1/P1.2: stack trace completo, archivo origen ±50 líneas, archivos a instrumentar | `READ` |
| `grep_search` | P1.3: definiciones y usos del símbolo que falla | `GREP` |
| `write_to_file` | `/tmp/repro_$INC.<ext>`, sondas de telemetría, `/tmp/bug-report.md` | `REPRO` / `TELEMETRY` / HALT |
| `replace_file_content` | 1 hunk por `HYPOTHESIS`; sondas con `id=TELE-<n>` | `EDIT` |
| `run_command` | repro (`VERIFY`), suite adyacente (`SUITE`), auditoría (`VIOLATION`/`STRIKE`) | `VERIFY` / `SUITE` / `VIOLATION` |
