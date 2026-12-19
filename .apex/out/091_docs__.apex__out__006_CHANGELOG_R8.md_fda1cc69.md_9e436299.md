# docs/.apex/out/006_CHANGELOG_R8.md_fda1cc69.md

- Unidades analizadas: 41
- Bytes: 10151 · SHA256: `7f3c1228f43335a216748d3e3f0034dca59b6df2a53aa802c5793ae98ac7299d`
- Score maximo: 6.9000 · PROC=1 COND=3 MED=1 CAUSA=1

## 1. Sintesis extractiva

- (L19) > 1
- (L75) - [L7] | ID | Ubicación | Causa | Fix | Verificación literal | |----|-----------|-------|-----|----------------------| | **D1** | `selftest()` T7, CSV sintético (L1482-1483) | `rem=60/55` en el fixture → `resume_session` invoca `run_au
- (L3) - Unidades analizadas: 15 - Bytes: 8451 · SHA256: `183cb5b7a9b326d7183d4fa1ca8e72fd370c958bd4b625a5bf426ac930c57b1c` - Score maximo: 7.9000 · PROC=0 COND=2 MED=0 CAUSA=0
- (L9) - (L22) 1 - (L7) | ID | Ubicación | Causa | Fix | Verificación literal | |----|-----------|-------|-----|----------------------| | **D1** | `selftest()` T7, CSV sintético (L1482-1483) | `rem=60/55` en el fixture → `resume_session` invo
- (L88) - Sin secuencia replicable completa

## 2. Nucleos rankeados

### 2.1 [L19] score 6.9000 · RARO,DEF,COND,NUM

> > 1. **P1[4]** `_resume_scan_row` sin `local` para `_ts/_rem/_ind/_est/_hl/_off/_band/_mode` — fuga intencional documentada como interfaz; variables de sólo escritura. 2. **P1[5]** `auditar_vector` sincroniza el TSV con `! -f` mientras sus gemelas usan `! -r` — diverge sólo si el TSV existe ilegible (modo 000); inalcanzable en los flujos probados. 3. **P2[7]** Heurística térmica `t>=100` (décimas vs °C): un valor REAL de 100°C mapearía a 10.0°C — físicamente inalcanzable en dispositivo; cambiarla = riesgo de regresión (no-bug histórico). 4. **P2[8]** TOCTOU `pgrep→cmdline` en purga tier-2 (PID reutilizado por casualidad) — riesgo latente aceptado; mitigación actual (ppid + cmdline EXACTA) es la diseñada; refactor mayor → **TODO-R9**. 5. **P2[9]** Fixture T7: la fila sintética de interrupción lleva la marca en columna distinta a las sesiones reales (en cleanup va en col. estado; en el fixture quedó en col. modo) — `_resume_scan_row` la rechaza y el escaneo respalda en la fila telemétrica superior; T7 verificado PASS; reordenar el fixture = cambio cosmético prohibido. 6. **`--audit 1 \| wc -l`** = **4**, no 3: la línea en blanco inicial forma parte del formato original de `auditar_vector` desde V15 (printf con `\n` inicial); NO es ruido de cleanup (verificable: `tail` sin `[💀]`/`[✔]`). Eliminarla sería cambio cosmético no listado. El inten

### 2.2 [L75] score 6.9000 · RARO,DEF,COND,NUM

> - [L7] | ID | Ubicación | Causa | Fix | Verificación literal | |----|-----------|-------|-----|----------------------| | **D1** | `selftest()` T7, CSV sintético (L1482-1483) | `rem=60/55` en el fixture → `resume_session` invoca `run_audio` con dur=60: el selftest tarda ~65s en dispositivo con hardware OK | `rem=4` (mínimo aceptado por `run_audio`); T7 conserva la semántica M3 (monaural offset=0 llega a `run_audio`) | `time --selftest` → **7/7 PASS, real 0m6.890s, elapsed 7.73s < 20s** (R7: ~65s). Checklist C1 ✅ | | **D2** | `cleanup()` (L386-392) | El trap EXIT imprime `[💀] LIMPIEZA ATÓMICA` + `[✔] RECURSOS…` en modos read-only (`--list/--audit/--selftest/--analytics`) → contamina pipes, rompe `wc -l`, `jq` | Guarda temprana: si no hay NINGÚN recurso (ACTIVE_SESSION, AUDIO_PID, SENSOR_PID, GEN_L/R, GUARD, SENSOR_TELEM_FILE, DAEMON_STARTED, WAKE_LOCK) → `exit "$rc"` silencioso (traps ya desarmados) | `--audit 1 \| grep -c LIMPIEZA` = **0** (R7: 2 líneas de ruido); `--selftest \| grep -c LIMPIEZA` = **0**; `--vector 74` (con daemon) = 1, como corresponde. Checklist B8/C2 ✅ | | **D3** | `_descendants_of()` awk (L198-201) | `index()` busca la PRIMERA ocurrencia de `") "`; un comm con paréntesis+espacio (`exec -a "foo) bar"`) desplaza el parseo de ppid → árbol roto, huérfanos | `sub(/.*\) /, "", line)` greedy desde el final (último `") "` = separador

### 2.3 [L3] score 4.4000 · RARO,NUM

> - Unidades analizadas: 15 - Bytes: 8451 · SHA256: `183cb5b7a9b326d7183d4fa1ca8e72fd370c958bd4b625a5bf426ac930c57b1c` - Score maximo: 7.9000 · PROC=0 COND=2 MED=0 CAUSA=0

### 2.4 [L9] score 4.4000 · RARO,NUM

> - (L22) 1 - (L7) | ID | Ubicación | Causa | Fix | Verificación literal | |----|-----------|-------|-----|----------------------| | **D1** | `selftest()` T7, CSV sintético (L1482-1483) | `rem=60/55` en el fixture → `resume_session` invoca `run_audio` co - (L46) 1 - (L3) **Base**: 1713 líneas → **R8**: 1783 líneas - (L57) ``` Script V17-APEX-SEALED-R8 verificado en dos pasadas (sintáctica y semántica), con 5 defectos residuales corregidos y 7+9 hallazgos adicionales documentados (5 corregidos: H1/F1/H2/H3/P1-7; 5 observaciones no aplicadas bajo regla de or

### 2.5 [L88] score 4.4000 · RARO,MED

> - Sin secuencia replicable completa. - Sin mecanismo causal declarado. - Sin criterios de medicion.

### 2.6 [L27] score 3.9000 · RARO,NUM

> > 1. D1-D5 aplicados y verificados → `CHECKLIST_R8_output.txt` (35 PASS / 0 FAIL). 2. 2 pasadas ejecutadas; hallazgos en el bloque de auditoría del script (PASADA 1: 7, PASADA 2: 9). 3. Checklist Bloques A-H: **35 PASS / 0 FAIL** (incluye A3 greps de fixes, B/C/D/E/F/G/H). 4. `--selftest`: **7 PASS / 0 FAIL**, real 0m6.890s / elapsed 7.73s **< 20s**. 5. `--list \| wc -l` = **77 exactamente** (header + 76; R7: 80). 6. `--audit 1 \| grep -c 'LIMPIEZA'` = **0**.

### 2.7 [L31] score 3.9000 · RARO,NUM

> > **Base**: 1713 líneas → **R8**: 1783 líneas. `bash -n` rc=0 · shellcheck 6 warnings (R7) = 6 (R8), cuerpos idénticos, 0 nuevos · 14 hunks exactos (`DIFF_R7_a_R8.txt`).

### 2.8 [L35] score 3.9000 · RARO,NUM

> > ``` Script V17-APEX-SEALED-R8 verificado en dos pasadas (sintáctica y semántica), con 5 defectos residuales corregidos y 7+9 hallazgos adicionales documentados (5 corregidos: H1/F1/H2/H3/P1-7; 5 observaciones no aplicadas bajo regla de oro). Score 10/10. Bugs conocidos: 0. Vulnerabilidades conocidas: 0. Listo para producción. ```

### 2.9 [L39] score 3.9000 · RARO,NUM

> > - LFO cuadrado (square) — NO cambiado a trapezium (M1) · T-Q: quiet=0.499, mid=0.043 bimodal vs tremolo 0.266. - `SOX_VERSION_OK` umbral 14.4.1 (NB3) — intacto. - `readonly VOL` (NB4) — intacto. - `case "" in ""|"")` ya no existe (B4 corregido en R6) — guardas de no-vacío intactas. - `$(<file)` rápido sólo sin redirecciones extra (B3) — intacto. - Umbral EARLY_EXIT proporcional sólo para salidas realtime (#10) — intacto; T-Q (wav:, CPU-speed) COMPLETED. - Sin `eval`, sin `sudo/su/pkexec`, sin `chmod 777`, sin `pkill -9/killall` (usa `terminate_pid`) — verificado con greps del Bloque F = 0.

### 2.10 [L43] score 3.9000 · RARO,NUM

> > - **PASADA 1** (sintáctica/estructural): 7 hallazgos — documentados en el bloque `🔍 AUDITORÍA DOBLE` del propio script (L1720+). Verificaciones sin defecto: quoting 100%, traps `_exrc` (B2), 13 cierres `9>&-` reales, nullglob, heredocs citados, fallback EPOCH, sin `clear`, sin `head -c`. - **PASADA 2** (semántica/lógica): 9 hallazgos — ídem. Verificaciones sin defecto: unidades P2.1 (batería string/int, freq 0.5/20000.5, dur 3/86401), parsing CSV 7/9 columnas (read agrupa el resto en el último campo → `case` rechaza), coherencia de bandas 76/76, estados de sesión, concurrencia flock, D6.

### 2.11 [L47] score 3.9000 · RARO,NUM

> > Banco de combate: **30/30 × 2 corridas estables (RC=0 ambas)** — `bank_run1.txt` / `bank_run2.txt`.

### 2.12 [L71] score 3.9000 · RARO,NUM

> El material no contiene una secuencia procedimental suficiente (unidades PROC=0). No se sintetizan pasos ausentes.

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L88) score 4.4000 · RARO,MED — - Sin secuencia replicable completa
- (L84) score 2.2000 · RARO — El texto no expone relaciones causales explicitas.
- (L59) score 2.0000 · RARO — > ## Observaciones NO aplicadas (regla de oro: duda → no tocar)
- (L67) score 2.0000 · RARO — No se detectaron unidades de alta rareza fuera de estructura.
- (L80) score 1.4360 · RARO — Sin magnitudes ni criterios de verificacion declarados.

## 4. Protocolo de replica

El material no contiene una secuencia procedimental suficiente (unidades PROC=1). No se sintetizan pasos ausentes.

### 4.1 Precondiciones

- [L19] > 1. **P1[4]** `_resume_scan_row` sin `local` para `_ts/_rem/_ind/_est/_hl/_off/_band/_mode` — fuga intencional documentada como interfaz; variables de sólo escritura. 2. **P1[5]** `auditar_vector` sincroniza el TSV con `! -f` mientras sus gemelas usan `! -r` — diverge sólo si el TSV existe ilegible (modo 000); inalcanzable en los flujos probados. 3. **P2[7]** Heurística térmica `t>=100` (décimas vs °C): un valor REAL de 100°C mapearía a 10.0°C — físicamente inalcanzable en dispositivo; cambiarla = riesgo de regresión (no-bug histórico). 4. **P2[8]** TOCTOU `pgrep→cmdline` en purga tier-2 (PID reutilizado por casualidad) — riesgo latente aceptado; mitigación actual (ppid + cmdline EXACTA) es la diseñada; refactor mayor → **TODO-R9**. 5. **P2[9]** Fixture T7: la fila sintética de interrupción lleva la marca en columna distinta a las sesiones reales (en cleanup va en col. estado; en el fixture quedó en col. modo) — `_resume_scan_row` la rechaza y el escaneo respalda en la fila telemétrica superior; T7 verificado PASS; reordenar el fixture = cambio cosmético prohibido. 6. **`--audit 1 \| wc -l`** = **4**, no 3: la línea en blanco inicial forma parte del formato original de `auditar_vector` desde V15 (printf con `\n` inicial); NO es ruido de cleanup (verificable: `tail` sin `[💀]`/`[✔]`). Eliminarla sería cambio cosmético no listado. El inten
- [L23] > | ID | Ubicación | Causa | Fix | Verificación literal | |----|-----------|-------|-----|----------------------| | **D1** | `selftest()` T7, CSV sintético (L1482-1483) | `rem=60/55` en el fixture → `resume_session` invoca `run_audio` con dur=60: el selftest tarda ~65s en dispositivo con hardware OK | `rem=4` (mínimo aceptado por `run_audio`); T7 conserva la semántica M3 (monaural offset=0 llega a `run_audio`) | `time --selftest` → **7/7 PASS, real 0m6.890s, elapsed 7.73s < 20s** (R7: ~65s). Checklist C1 ✅ | | **D2** | `cleanup()` (L386-392) | El trap EXIT imprime `[💀] LIMPIEZA ATÓMICA` + `[✔] RECURSOS…` en modos read-only (`--list/--audit/--selftest/--analytics`) → contamina pipes, rompe `wc -l`, `jq` | Guarda temprana: si no hay NINGÚN recurso (ACTIVE_SESSION, AUDIO_PID, SENSOR_PID, GEN_L/R, GUARD, SENSOR_TELEM_FILE, DAEMON_STARTED, WAKE_LOCK) → `exit "$rc"` silencioso (traps ya desarmados) | `--audit 1 \| grep -c LIMPIEZA` = **0** (R7: 2 líneas de ruido); `--selftest \| grep -c LIMPIEZA` = **0**; `--vector 74` (con daemon) = 1, como corresponde. Checklist B8/C2 ✅ | | **D3** | `_descendants_of()` awk (L198-201) | `index()` busca la PRIMERA ocurrencia de `") "`; un comm con paréntesis+espacio (`exec -a "foo) bar"`) desplaza el parseo de ppid → árbol roto, huérfanos | `sub(/.*\) /, "", line)` greedy desde el final (último `") "` = separador real
- [L75] - [L7] | ID | Ubicación | Causa | Fix | Verificación literal | |----|-----------|-------|-----|----------------------| | **D1** | `selftest()` T7, CSV sintético (L1482-1483) | `rem=60/55` en el fixture → `resume_session` invoca `run_audio` con dur=60: el selftest tarda ~65s en dispositivo con hardware OK | `rem=4` (mínimo aceptado por `run_audio`); T7 conserva la semántica M3 (monaural offset=0 llega a `run_audio`) | `time --selftest` → **7/7 PASS, real 0m6.890s, elapsed 7.73s < 20s** (R7: ~65s). Checklist C1 ✅ | | **D2** | `cleanup()` (L386-392) | El trap EXIT imprime `[💀] LIMPIEZA ATÓMICA` + `[✔] RECURSOS…` en modos read-only (`--list/--audit/--selftest/--analytics`) → contamina pipes, rompe `wc -l`, `jq` | Guarda temprana: si no hay NINGÚN recurso (ACTIVE_SESSION, AUDIO_PID, SENSOR_PID, GEN_L/R, GUARD, SENSOR_TELEM_FILE, DAEMON_STARTED, WAKE_LOCK) → `exit "$rc"` silencioso (traps ya desarmados) | `--audit 1 \| grep -c LIMPIEZA` = **0** (R7: 2 líneas de ruido); `--selftest \| grep -c LIMPIEZA` = **0**; `--vector 74` (con daemon) = 1, como corresponde. Checklist B8/C2 ✅ | | **D3** | `_descendants_of()` awk (L198-201) | `index()` busca la PRIMERA ocurrencia de `") "`; un comm con paréntesis+espacio (`exec -a "foo) bar"`) desplaza el parseo de ppid → árbol roto, huérfanos | `sub(/.*\) /, "", line)` greedy desde el final (último `") "` = separador

### 4.2 Comprobaciones

- [L88] - Sin secuencia replicable completa. - Sin mecanismo causal declarado. - Sin criterios de medicion.

### 4.3 Por que ocurre

- [L82] ### 4.3 Por que ocurre

## 5. Vacios declarados

- Sin secuencia replicable completa.

