# docs/.apex/cache/1be937bc7e52b51c4b4e815350971f6cfa155643961d56f64aed43afc2d09a80.txt

- Unidades analizadas: 109
- Bytes: 22900 · SHA256: `1be937bc7e52b51c4b4e815350971f6cfa155643961d56f64aed43afc2d09a80`
- Score maximo: 9.4000 · PROC=14 COND=25 MED=3 CAUSA=2

## 1. Sintesis extractiva

- (L373) Un segundo `EDIT` sin nueva `HYPOTHESIS` es `VIOLATION V2`
- (L164) # dbg_seq_audit INC -> líneas "code|detail"
- (L12) **Ley de Hierro (forma ejecutable):** la transición a `EDIT` es imposible sin una línea `HYPOTHESIS` previa en el mismo incidente y sin `G1_PASS=1`
- (L310) # Caso B: repro imposible (multi-capa sin entrada aislable)
- (L438) | Código | Condición detectada | |---|---| | V1 | `EDIT` sin `HYPOTHESIS` previa en el incidente | | V2 | segundo `EDIT` sin `HYPOTHESIS` nueva | | V3 | `EDIT` con `file=` sin `READ` previo con la misma cadena | | V4 | `EDIT` tras `VERIFY

## 2. Nucleos rankeados

### 2.1 [L373] score 9.4000 · RARO,DEF,PROC,COND,MED,NUM

> Un segundo `EDIT` sin nueva `HYPOTHESIS` es `VIOLATION V2`. Un `EDIT` de un archivo sin `READ` previo es `VIOLATION V3`.

### 2.2 [L164] score 8.5000 · RARO,PROC,COND,MED,NUM,ESTRUCT

> # dbg_seq_audit INC -> líneas "code|detail". Campos: $1=[ts] TOKEN $2=incident= $3..=clave=valor dbg_seq_audit() { local inc="$1" [ -r "$DBG_LOG" ] || return 1 awk -F'\037' -v inc="incident=$inc" ' FNR==NR { if ($2 != inc) next tok=$1; sub(/^\[[^]]*\] /,"",tok) if (tok=="REPRO") { if ($0 ~ /result=FAIL_CONFIRMED/) ok=1; else if ($0 ~ /result=BLOCKED/) blk=1 } if (tok=="TELEMETRY") tl++ next } $2 != inc { next } { tok=$1; sub(/^\[[^]]*\] /,"",tok) g1 = (ok || (blk && tl>=2)) if (halted==1 && tok!="HALT" && tok!="STRIKE" && tok!="VIOLATION") print "V5|actividad tras HALT: " tok if (tok=="HYPOTHESIS") { hyp=1 } else if (tok=="READ") { if ($3 ~ /^file=/) seen[$3]=1 } else if (tok=="EDIT") { if (hyp==0) print "V1|EDIT sin HYPOTHESIS previa en el incidente" if (hyp==2) print "V2|segundo EDIT sin HYPOTHESIS nueva (monocambio violado)" if (seen[$3]!=1) print "V3|EDIT sin READ previo de " substr($3,6) if (fail==1) print "V4|EDIT tras VERIFY FAIL sin REVERT" if (g1!=1) print "V6|EDIT sin REPRO FAIL_CONFIRMED ni (BLOCKED+2 TELEMETRY)" hyp=2 } else if (tok=="VERIFY") { hyp=0 if ($0 ~ /result=FAIL/) fail=1 else if ($0 ~ /result=PASS/) { fail=0; if (v7==1) print "V7|VERIFY PASS consecutivo sin SUITE regressions=0"; v7=1 } } else if (tok=="REVERT") { fail=0; hyp=0 } else if (tok=="SUITE") { if ($0 ~ /regressions=0/) v7=0 } else if (tok=="HALT") { halted=1 } else if (tok=="DONE") { if (v7==1)

### 2.3 [L12] score 8.0000 · RARO,DEF,CAUSA,NUM

> **Ley de Hierro (forma ejecutable):** la transición a `EDIT` es imposible sin una línea `HYPOTHESIS` previa en el mismo incidente y sin `G1_PASS=1`. El contador de strikes vive en disco, nunca en la memoria del modelo: complejidad de estado O(1) por transición, O(N) por auditoría de incidente. Ninguna función `dbg_*` depende de variables de shell que no estén persistidas en disco (`/tmp/dbg_inc`, `/tmp/debug-trace.log`), porque cada `run_command` abre un shell nuevo.

### 2.4 [L310] score 7.9000 · RARO,DEF,COND,NUM,ESTRUCT

> # Caso B: repro imposible (multi-capa sin entrada aislable). dbg_repro_block "$INC" "sin punto de entrada aislable: dependencia de daemon externo" # Inyectar telemetría en ≥2 fronteras; cada sonda es un EDIT completo # (exige HYPOTHESIS id=TELE-n + READ previo del archivo a instrumentar + REVERT al retirarla). dbg_telemetry "$INC" "frontera_http" "payload=<bytes>" "status=<codigo>" dbg_telemetry "$INC" "frontera_db" "query=<sql>" "rows=<n>" ```

### 2.5 [L438] score 7.7000 · RARO,PROC,COND,MED,NUM

> | Código | Condición detectada | |---|---| | V1 | `EDIT` sin `HYPOTHESIS` previa en el incidente | | V2 | segundo `EDIT` sin `HYPOTHESIS` nueva | | V3 | `EDIT` con `file=` sin `READ` previo con la misma cadena | | V4 | `EDIT` tras `VERIFY result=FAIL` sin `REVERT` | | V5 | actividad tras `HALT` | | V6 | `EDIT` sin `REPRO FAIL_CONFIRMED` ni (`BLOCKED` + ≥2 `TELEMETRY`) | | V7 | `VERIFY PASS` (o `DONE`) sin `SUITE regressions=0` posterior |

### 2.6 [L508] score 7.3000 · RARO,CAUSA,PROC,NUM

> | Herramienta | Uso obligatorio en este protocolo | Línea que produce | |---|---|---| | `view_file` | P1.1/P1.2: stack trace completo, archivo origen ±50 líneas, archivos a instrumentar | `READ` | | `grep_search` | P1.3: definiciones y usos del símbolo que falla | `GREP` | | `write_to_file` | `/tmp/repro_$INC.<ext>`, sondas de telemetría, `/tmp/bug-report.md` | `REPRO` / `TELEMETRY` / HALT | | `replace_file_content` | 1 hunk por `HYPOTHESIS`; sondas con `id=TELE-<n>` | `EDIT` | | `run_command` | repro (`VERIFY`), suite adyacente (`SUITE`), auditoría (`VIOLATION`/`STRIKE`) | `VERIFY` / `SUITE` / `VIOLATION` |

### 2.7 [L21] score 7.0000 · RARO,PROC,COND,NUM

> - **I1** — Ninguna línea `EDIT` sin línea `HYPOTHESIS` previa en el mismo incidente. - **I2** — Ninguna línea `EDIT` cuyo `file=` carezca de `READ` previo con la misma cadena `file=`. - **I3** — Máximo UN (1) `EDIT` por `HYPOTHESIS`. Prohibido empaquetar limpieza de formato, typos o fixes ajenos al bug. - **I4** — Ningún `EDIT` posterior a `VERIFY result=FAIL` sin `REVERT` intermedio. - **I5** — Ninguna línea de actividad posterior a `HALT`, con tres excepciones mecánicas: `VIOLATION`, `STRIKE` y `HALT` (el motor de sanción escribe después del cierre para dejar rastro). - **I6** — Ningún `EDIT` sin `REPRO result=FAIL_CONFIRMED` (o `REPRO result=BLOCKED` + `TELEMETRY` en ≥2 fronteras) en el incidente. - **I7** — Todo gate fallido emite su frase literal de bloqueo y registra línea `BLOCKED` antes de cualquier otra salida.

### 2.8 [L40] score 6.9000 · RARO,PROC,NUM,ESTRUCT

> # /tmp escribible (Termux puro no lo monta: ejecutar el protocolo dentro de `termux-chroot`) mkdir -p /tmp 2>/dev/null || true [ -w /tmp ] || { printf 'BLOQUEO G0: /tmp no escribible — ejecuta termux-chroot y reinicia G0. Sin log no hay enforcement.\n' >&2; exit 1; } touch /tmp/debug-trace.log

### 2.9 [L274] score 6.9000 · RARO,DEF,COND,NUM

> `G0_PASS = (línea TRIGGER registrada) ∧ (signal ∈ {stack_trace, test_failure, prod_bug, anomaly})`. Si `G0_PASS=0`, el incidente no existe y todo `EDIT` posterior es `VIOLATION V1`.

### 2.10 [L329] score 6.9000 · RARO,DEF,COND,NUM

> Si `dbg_g1_pass` retorna 1, el ÚNICO texto permitido hacia el usuario es la frase literal:

### 2.11 [L10] score 6.7000 · RARO,DEF,COND

> Este documento no es una guía: es una máquina de estados con estado persistente en `/tmp/debug-trace.log` y ejecutable en `/tmp/dbg_lib.sh`. **Si un evento no está en el log, no ocurrió. Si el log contiene una secuencia prohibida, la sesión es inválida.**

### 2.12 [L154] score 6.5000 · RARO,PROC,COND,NUM

> dbg_strike() { local inc="$1" cause="$2" st st=$(count "STRIKE${US}incident=$inc"); st=$((st+1)) dbg_log STRIKE "$inc" "count=$st" "cause=$cause" if [ "$st" -ge 3 ] && [ "$(count "HALT${US}incident=$inc")" -eq 0 ]; then dbg_log HALT "$inc" "reason=3_STRIKES" "state=FROZEN" printf 'HALT G3: STRIKES 3/3 — protocolo detenido. Informe forense: /tmp/bug-report.md. Se requiere decisión humana para reabrir el incidente.\n' >&2 fi }

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L10) score 6.7000 · RARO,DEF,COND — Este documento no es una guía: es una máquina de estados con estado persistente en `/tmp/debug-trace.log` y ejecutable en `/tmp/dbg_lib.sh`
- (L333) score 5.8000 · RARO,PROC,COND — Prohibido improvisar ante vacíos: si el dato falta, se registra `BLOCKED` con el dato faltante y se recolecta más evidencia
- (L29) score 5.6000 · RARO,DEF — El log es append-only: prohibido truncar, editar o borrar `/tmp/debug-trace.log`
- (L365) score 5.1000 · RARO,DEF — - Exactamente UNA llamada a `replace_file_content` por `HYPOTHESIS`: un hunk, un archivo
- (L389) score 5.1000 · RARO,DEF — Todo `VERIFY result=PASS` es inválido sin `SUITE` posterior

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L1] --- name: systematic-debugging description: Trigger this AUTOMATICALLY anytime you encounter a stack trace, test failure, production bug, or unexpected behavior. Do NOT guess the fix, propose code changes, or call replace_file_content before passing gates G0→G1→G2→G3 with every state transition appended to /tmp/debug-trace.log. Any code edit without a prior logged HYPOTHESIS line is a mechanical VIOLATION. The persistent STRIKES counter in the log enforces a hard HALT at 3. Toda transición se ejecuta mediante /tmp/dbg_lib.sh con `source` explícito en cada run_command aislado; sin `source`, el shell no conoce el protocolo. ---
2. [L6] # Systematic Debugging — Protocolo Ejecutable (Máquina de Estados G0→G3)
3. [L21] - **I1** — Ninguna línea `EDIT` sin línea `HYPOTHESIS` previa en el mismo incidente. - **I2** — Ninguna línea `EDIT` cuyo `file=` carezca de `READ` previo con la misma cadena `file=`. - **I3** — Máximo UN (1) `EDIT` por `HYPOTHESIS`. Prohibido empaquetar limpieza de formato, typos o fixes ajenos al bug. - **I4** — Ningún `EDIT` posterior a `VERIFY result=FAIL` sin `REVERT` intermedio. - **I5** — Ninguna línea de actividad posterior a `HALT`, con tres excepciones mecánicas: `VIOLATION`, `STRIKE` y `HALT` (el motor de sanción escribe después del cierre para dejar rastro). - **I6** — Ningún `EDIT` sin `REPRO result=FAIL_CONFIRMED` (o `REPRO result=BLOCKED` + `TELEMETRY` en ≥2 fronteras) en el incidente. - **I7** — Todo gate fallido emite su frase literal de bloqueo y registra línea `BLOCKED` antes de cualquier otra salida.
4. [L40] # /tmp escribible (Termux puro no lo monta: ejecutar el protocolo dentro de `termux-chroot`) mkdir -p /tmp 2>/dev/null || true [ -w /tmp ] || { printf 'BLOQUEO G0: /tmp no escribible — ejecuta termux-chroot y reinicia G0. Sin log no hay enforcement.\n' >&2; exit 1; } touch /tmp/debug-trace.log
5. [L45] cat > /tmp/dbg_lib.sh <<'DBGLIB' #!/data/data/com.termux/files/usr/bin/bash # dbg_lib.sh — biblioteca única del protocolo G0→G3. Sin estado en memoria. set -uo pipefail
6. [L72] dbg_init() { mkdir -p /tmp 2>/dev/null || true if [ ! -w /tmp ]; then printf 'BLOQUEO G0: /tmp no escribible — ejecuta termux-chroot y reinicia G0. Sin log no hay enforcement.\n' >&2 return 1 fi touch "$DBG_LOG" return 0 }
7. [L154] dbg_strike() { local inc="$1" cause="$2" st st=$(count "STRIKE${US}incident=$inc"); st=$((st+1)) dbg_log STRIKE "$inc" "count=$st" "cause=$cause" if [ "$st" -ge 3 ] && [ "$(count "HALT${US}incident=$inc")" -eq 0 ]; then dbg_log HALT "$inc" "reason=3_STRIKES" "state=FROZEN" printf 'HALT G3: STRIKES 3/3 — protocolo detenido. Informe forense: /tmp/bug-report.md. Se requiere decisión humana para reabrir el incidente.\n' >&2 fi }
8. [L164] # dbg_seq_audit INC -> líneas "code|detail". Campos: $1=[ts] TOKEN $2=incident= $3..=clave=valor dbg_seq_audit() { local inc="$1" [ -r "$DBG_LOG" ] || return 1 awk -F'\037' -v inc="incident=$inc" ' FNR==NR { if ($2 != inc) next tok=$1; sub(/^\[[^]]*\] /,"",tok) if (tok=="REPRO") { if ($0 ~ /result=FAIL_CONFIRMED/) ok=1; else if ($0 ~ /result=BLOCKED/) blk=1 } if (tok=="TELEMETRY") tl++ next } $2 != inc { next } { tok=$1; sub(/^\[[^]]*\] /,"",tok) g1 = (ok || (blk && tl>=2)) if (halted==1 && tok!="HALT" && tok!="STRIKE" && tok!="VIOLATION") print "V5|actividad tras HALT: " tok if (tok=="HYPOTHESIS") { hyp=1 } else if (tok=="READ") { if ($3 ~ /^file=/) seen[$3]=1 } else if (tok=="EDIT") { if (hyp==0) print "V1|EDIT sin HYPOTHESIS previa en el incidente" if (hyp==2) print "V2|segundo EDIT sin HYPOTHESIS nueva (monocambio violado)" if (seen[$3]!=1) print "V3|EDIT sin READ previo de " substr($3,6) if (fail==1) print "V4|EDIT tras VERIFY FAIL sin REVERT" if (g1!=1) print "V6|EDIT sin REPRO FAIL_CONFIRMED ni (BLOCKED+2 TELEMETRY)" hyp=2 } else if (tok=="VERIFY") { hyp=0 if ($0 ~ /result=FAIL/) fail=1 else if ($0 ~ /result=PASS/) { fail=0; if (v7==1) print "V7|VERIFY PASS consecutivo sin SUITE regressions=0"; v7=1 } } else if (tok=="REVERT") { fail=0; hyp=0 } else if (tok=="SUITE") { if ($0 ~ /regressions=0/) v7=0 } else if (tok=="HALT") { halted=1 } else if (tok=="DONE") { if (v7==1)
9. [L305] ```bash source /tmp/dbg_lib.sh; INC=$(dbg_inc) # Caso A: repro aislado (write_to_file → run_command), debe fallar determinista antes de cualquier fix. dbg_repro_fail "$INC" "/tmp/repro_$INC.sh" 1
10. [L333] Prohibido improvisar ante vacíos: si el dato falta, se registra `BLOCKED` con el dato faltante y se recolecta más evidencia. Nunca se “asume”.
11. [L373] Un segundo `EDIT` sin nueva `HYPOTHESIS` es `VIOLATION V2`. Un `EDIT` de un archivo sin `READ` previo es `VIOLATION V3`.
12. [L420] `HALT G3: STRIKES 3/3 — protocolo detenido. Informe forense: /tmp/bug-report.md. Se requiere decisión humana para reabrir el incidente.`
13. [L438] | Código | Condición detectada | |---|---| | V1 | `EDIT` sin `HYPOTHESIS` previa en el incidente | | V2 | segundo `EDIT` sin `HYPOTHESIS` nueva | | V3 | `EDIT` con `file=` sin `READ` previo con la misma cadena | | V4 | `EDIT` tras `VERIFY result=FAIL` sin `REVERT` | | V5 | actividad tras `HALT` | | V6 | `EDIT` sin `REPRO FAIL_CONFIRMED` ni (`BLOCKED` + ≥2 `TELEMETRY`) | | V7 | `VERIFY PASS` (o `DONE`) sin `SUITE regressions=0` posterior |
14. [L508] | Herramienta | Uso obligatorio en este protocolo | Línea que produce | |---|---|---| | `view_file` | P1.1/P1.2: stack trace completo, archivo origen ±50 líneas, archivos a instrumentar | `READ` | | `grep_search` | P1.3: definiciones y usos del símbolo que falla | `GREP` | | `write_to_file` | `/tmp/repro_$INC.<ext>`, sondas de telemetría, `/tmp/bug-report.md` | `REPRO` / `TELEMETRY` / HALT | | `replace_file_content` | 1 hunk por `HYPOTHESIS`; sondas con `id=TELE-<n>` | `EDIT` | | `run_command` | repro (`VERIFY`), suite adyacente (`SUITE`), auditoría (`VIOLATION`/`STRIKE`) | `VERIFY` / `SUITE` / `VIOLATION` |

### 4.1 Precondiciones

- [L10] Este documento no es una guía: es una máquina de estados con estado persistente en `/tmp/debug-trace.log` y ejecutable en `/tmp/dbg_lib.sh`. **Si un evento no está en el log, no ocurrió. Si el log contiene una secuencia prohibida, la sesión es inválida.**
- [L21] - **I1** — Ninguna línea `EDIT` sin línea `HYPOTHESIS` previa en el mismo incidente. - **I2** — Ninguna línea `EDIT` cuyo `file=` carezca de `READ` previo con la misma cadena `file=`. - **I3** — Máximo UN (1) `EDIT` por `HYPOTHESIS`. Prohibido empaquetar limpieza de formato, typos o fixes ajenos al bug. - **I4** — Ningún `EDIT` posterior a `VERIFY result=FAIL` sin `REVERT` intermedio. - **I5** — Ninguna línea de actividad posterior a `HALT`, con tres excepciones mecánicas: `VIOLATION`, `STRIKE` y `HALT` (el motor de sanción escribe después del cierre para dejar rastro). - **I6** — Ningún `EDIT` sin `REPRO result=FAIL_CONFIRMED` (o `REPRO result=BLOCKED` + `TELEMETRY` en ≥2 fronteras) en el incidente. - **I7** — Todo gate fallido emite su frase literal de bloqueo y registra línea `BLOCKED` antes de cualquier otra salida.
- [L31] ## Bootstrap de Entorno (obligatorio antes de G0)
- [L154] dbg_strike() { local inc="$1" cause="$2" st st=$(count "STRIKE${US}incident=$inc"); st=$((st+1)) dbg_log STRIKE "$inc" "count=$st" "cause=$cause" if [ "$st" -ge 3 ] && [ "$(count "HALT${US}incident=$inc")" -eq 0 ]; then dbg_log HALT "$inc" "reason=3_STRIKES" "state=FROZEN" printf 'HALT G3: STRIKES 3/3 — protocolo detenido. Informe forense: /tmp/bug-report.md. Se requiere decisión humana para reabrir el incidente.\n' >&2 fi }
- [L164] # dbg_seq_audit INC -> líneas "code|detail". Campos: $1=[ts] TOKEN $2=incident= $3..=clave=valor dbg_seq_audit() { local inc="$1" [ -r "$DBG_LOG" ] || return 1 awk -F'\037' -v inc="incident=$inc" ' FNR==NR { if ($2 != inc) next tok=$1; sub(/^\[[^]]*\] /,"",tok) if (tok=="REPRO") { if ($0 ~ /result=FAIL_CONFIRMED/) ok=1; else if ($0 ~ /result=BLOCKED/) blk=1 } if (tok=="TELEMETRY") tl++ next } $2 != inc { next } { tok=$1; sub(/^\[[^]]*\] /,"",tok) g1 = (ok || (blk && tl>=2)) if (halted==1 && tok!="HALT" && tok!="STRIKE" && tok!="VIOLATION") print "V5|actividad tras HALT: " tok if (tok=="HYPOTHESIS") { hyp=1 } else if (tok=="READ") { if ($3 ~ /^file=/) seen[$3]=1 } else if (tok=="EDIT") { if (hyp==0) print "V1|EDIT sin HYPOTHESIS previa en el incidente" if (hyp==2) print "V2|segundo EDIT sin HYPOTHESIS nueva (monocambio violado)" if (seen[$3]!=1) print "V3|EDIT sin READ previo de " substr($3,6) if (fail==1) print "V4|EDIT tras VERIFY FAIL sin REVERT" if (g1!=1) print "V6|EDIT sin REPRO FAIL_CONFIRMED ni (BLOCKED+2 TELEMETRY)" hyp=2 } else if (tok=="VERIFY") { hyp=0 if ($0 ~ /result=FAIL/) fail=1 else if ($0 ~ /result=PASS/) { fail=0; if (v7==1) print "V7|VERIFY PASS consecutivo sin SUITE regressions=0"; v7=1 } } else if (tok=="REVERT") { fail=0; hyp=0 } else if (tok=="SUITE") { if ($0 ~ /regressions=0/) v7=0 } else if (tok=="HALT") { halted=1 } else if (tok=="DONE") { if (v7==1)
- [L260] Condición booleana de disparo:
- [L274] `G0_PASS = (línea TRIGGER registrada) ∧ (signal ∈ {stack_trace, test_failure, prod_bug, anomaly})`. Si `G0_PASS=0`, el incidente no existe y todo `EDIT` posterior es `VIOLATION V1`.
- [L280] ### P1.1 — Lectura completa del stack trace (o del punto de entrada si no existe trace)

### 4.2 Comprobaciones

- [L164] # dbg_seq_audit INC -> líneas "code|detail". Campos: $1=[ts] TOKEN $2=incident= $3..=clave=valor dbg_seq_audit() { local inc="$1" [ -r "$DBG_LOG" ] || return 1 awk -F'\037' -v inc="incident=$inc" ' FNR==NR { if ($2 != inc) next tok=$1; sub(/^\[[^]]*\] /,"",tok) if (tok=="REPRO") { if ($0 ~ /result=FAIL_CONFIRMED/) ok=1; else if ($0 ~ /result=BLOCKED/) blk=1 } if (tok=="TELEMETRY") tl++ next } $2 != inc { next } { tok=$1; sub(/^\[[^]]*\] /,"",tok) g1 = (ok || (blk && tl>=2)) if (halted==1 && tok!="HALT" && tok!="STRIKE" && tok!="VIOLATION") print "V5|actividad tras HALT: " tok if (tok=="HYPOTHESIS") { hyp=1 } else if (tok=="READ") { if ($3 ~ /^file=/) seen[$3]=1 } else if (tok=="EDIT") { if (hyp==0) print "V1|EDIT sin HYPOTHESIS previa en el incidente" if (hyp==2) print "V2|segundo EDIT sin HYPOTHESIS nueva (monocambio violado)" if (seen[$3]!=1) print "V3|EDIT sin READ previo de " substr($3,6) if (fail==1) print "V4|EDIT tras VERIFY FAIL sin REVERT" if (g1!=1) print "V6|EDIT sin REPRO FAIL_CONFIRMED ni (BLOCKED+2 TELEMETRY)" hyp=2 } else if (tok=="VERIFY") { hyp=0 if ($0 ~ /result=FAIL/) fail=1 else if ($0 ~ /result=PASS/) { fail=0; if (v7==1) print "V7|VERIFY PASS consecutivo sin SUITE regressions=0"; v7=1 } } else if (tok=="REVERT") { fail=0; hyp=0 } else if (tok=="SUITE") { if ($0 ~ /regressions=0/) v7=0 } else if (tok=="HALT") { halted=1 } else if (tok=="DONE") { if (v7==1)
- [L373] Un segundo `EDIT` sin nueva `HYPOTHESIS` es `VIOLATION V2`. Un `EDIT` de un archivo sin `READ` previo es `VIOLATION V3`.
- [L438] | Código | Condición detectada | |---|---| | V1 | `EDIT` sin `HYPOTHESIS` previa en el incidente | | V2 | segundo `EDIT` sin `HYPOTHESIS` nueva | | V3 | `EDIT` con `file=` sin `READ` previo con la misma cadena | | V4 | `EDIT` tras `VERIFY result=FAIL` sin `REVERT` | | V5 | actividad tras `HALT` | | V6 | `EDIT` sin `REPRO FAIL_CONFIRMED` ni (`BLOCKED` + ≥2 `TELEMETRY`) | | V7 | `VERIFY PASS` (o `DONE`) sin `SUITE regressions=0` posterior |

### 4.3 Por que ocurre

- [L12] **Ley de Hierro (forma ejecutable):** la transición a `EDIT` es imposible sin una línea `HYPOTHESIS` previa en el mismo incidente y sin `G1_PASS=1`. El contador de strikes vive en disco, nunca en la memoria del modelo: complejidad de estado O(1) por transición, O(N) por auditoría de incidente. Ninguna función `dbg_*` depende de variables de shell que no estén persistidas en disco (`/tmp/dbg_inc`, `/tmp/debug-trace.log`), porque cada `run_command` abre un shell nuevo.
- [L508] | Herramienta | Uso obligatorio en este protocolo | Línea que produce | |---|---|---| | `view_file` | P1.1/P1.2: stack trace completo, archivo origen ±50 líneas, archivos a instrumentar | `READ` | | `grep_search` | P1.3: definiciones y usos del símbolo que falla | `GREP` | | `write_to_file` | `/tmp/repro_$INC.<ext>`, sondas de telemetría, `/tmp/bug-report.md` | `REPRO` / `TELEMETRY` / HALT | | `replace_file_content` | 1 hunk por `HYPOTHESIS`; sondas con `id=TELE-<n>` | `EDIT` | | `run_command` | repro (`VERIFY`), suite adyacente (`SUITE`), auditoría (`VIOLATION`/`STRIKE`) | `VERIFY` / `SUITE` / `VIOLATION` |

## 5. Vacios declarados

- Ningun vacio critico detectado por marcadores.

