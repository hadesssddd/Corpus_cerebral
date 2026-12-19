# docs/.apex/out/019_INFORME_APEX_R8.md_ad04e21e.md

- Unidades analizadas: 41
- Bytes: 7656 · SHA256: `76bc3e5a8293fbc5f86aaaf6308abc28aefffd6a368123ffbf10b17c619729da`
- Score maximo: 8.4000 · PROC=3 COND=6 MED=1 CAUSA=1

## 1. Sintesis extractiva

- (L19) > 1
- (L75) - [L30] ### P3 — mkfifo race (BAJO, APLICADO) `AUDIO_TEMP_PATHS+=()` registraba DESPUES de `mkfifo`
- (L9) - (L85) 1 - (L30) ### P3 — mkfifo race (BAJO, APLICADO) `AUDIO_TEMP_PATHS+=()` registraba DESPUES de `mkfifo` - (L54) 1 - (L76) - **Antes de auditoria:** 9/10 declarado por el autor - **Despues de auditoria + 6 parches:** 9.5/10 real - **
- (L23) > ### P3 — mkfifo race (BAJO, APLICADO) `AUDIO_TEMP_PATHS+=()` registraba DESPUES de `mkfifo`
- (L27) > 1

## 2. Nucleos rankeados

### 2.1 [L19] score 8.4000 · RARO,DEF,PROC,COND,NUM

> > 1. Upload de Gemini en Android trunca archivos > 15KB. Pegar como texto plano o split. 2. Nunca confiar en hash de LLM sin verificar. Gemini v1 reporto hash de cadena vacia. 3. `--selftest` debe ser silencioso. T7 reproducia audio 4s sin aviso. 4. Guards de `read` requieren verificar tipo de archivo. `/dev/zero` es trampa clasica. 5. Un LLM que aborta honestamente vale mas que uno que alucina. 6. `/tmp` no es escribible en Termux. Usar `~/storage/downloads/` para scripts. 7. `python3 -c "..."` es fragil con backticks. Usar heredoc `<< 'EOF'`. 8. `sed -i "${LINE}c..."` falla si LINE esta mal. Usar `str.replace()` de Python por patron exacto. 9. Backups con nombres personalizados (`.3fix.`, `.reapply.`) no matchean globs genericos. Verificar con `wc -l` antes de restaurar.

### 2.2 [L75] score 8.4000 · RARO,DEF,PROC,COND,NUM

> - [L30] ### P3 — mkfifo race (BAJO, APLICADO) `AUDIO_TEMP_PATHS+=()` registraba DESPUES de `mkfifo`. Race de microsegundos si fallaba a medias. Fix: registrar en array ANTES de `mkfifo` en binaural + isochronic (2 bloques). - [L54] 1. TOCTOU pgrep→kill en purge_orphan_sensor_wrappers — requiere pidfd_send_signal (no en bash). Mitigado con ppid + cmdline exacta. TODO-R9. 2. terminate_pid no captura nietos re-parentando entre SIGTERM y SIGKILL (ventana ~50us). Snapshot estatico cubre 99%. 3. hardware_guard termica: heuristica t>=100 = decimas de °C. Inalcanzable fisico en movil. 4. resume_session con rem>86400: falla silencioso. Requiere CSV manipulado. No explotable. 5. --selftest --config no lee config (short-circuit antes de load_config). Cosmetico. 6. _latest_sessions no filtra CSVs vacios. run_analytics devuelve NO_DATA correctamente. - [L76] - **Antes de auditoria:** 9/10 declarado por el autor - **Despues de auditoria + 6 parches:** 9.5/10 real - **Cobertura auditoria:** 100% (1868/1868 lineas) - **Parches aplicados:** 6/7 (P1, P2, P3, P4, A, C) - **Pendiente:** B (--analytics --json-out) — no critico, documentado - **Simulacion:** 0% en las lineas auditadas - [L85] 1. Upload de Gemini en Android trunca archivos > 15KB. Pegar como texto plano o split. 2. Nunca confiar en hash de LLM sin verificar. Gemini v1 reporto hash de cadena vacia. 3. `--selftest` debe ser si

### 2.3 [L9] score 5.5000 · RARO,COND,NUM

> - (L85) 1 - (L30) ### P3 — mkfifo race (BAJO, APLICADO) `AUDIO_TEMP_PATHS+=()` registraba DESPUES de `mkfifo` - (L54) 1 - (L76) - **Antes de auditoria:** 9/10 declarado por el autor - **Despues de auditoria + 6 parches:** 9.5/10 real - **Cobertura auditoria:** 100% (1868/1868 lineas) - **Parches aplicados:** 6/7 (P1, P2, P3, P4, A, C) - **Pendiente:** B (--analytics - (L13) 1

### 2.4 [L23] score 5.0000 · RARO,COND,NUM

> > ### P3 — mkfifo race (BAJO, APLICADO) `AUDIO_TEMP_PATHS+=()` registraba DESPUES de `mkfifo`. Race de microsegundos si fallaba a medias. Fix: registrar en array ANTES de `mkfifo` en binaural + isochronic (2 bloques).

### 2.5 [L27] score 5.0000 · RARO,COND,NUM

> > 1. TOCTOU pgrep→kill en purge_orphan_sensor_wrappers — requiere pidfd_send_signal (no en bash). Mitigado con ppid + cmdline exacta. TODO-R9. 2. terminate_pid no captura nietos re-parentando entre SIGTERM y SIGKILL (ventana ~50us). Snapshot estatico cubre 99%. 3. hardware_guard termica: heuristica t>=100 = decimas de °C. Inalcanzable fisico en movil. 4. resume_session con rem>86400: falla silencioso. Requiere CSV manipulado. No explotable. 5. --selftest --config no lee config (short-circuit antes de load_config). Cosmetico. 6. _latest_sessions no filtra CSVs vacios. run_analytics devuelve NO_DATA correctamente.

### 2.6 [L31] score 5.0000 · RARO,COND,NUM

> > - **Antes de auditoria:** 9/10 declarado por el autor - **Despues de auditoria + 6 parches:** 9.5/10 real - **Cobertura auditoria:** 100% (1868/1868 lineas) - **Parches aplicados:** 6/7 (P1, P2, P3, P4, A, C) - **Pendiente:** B (--analytics --json-out) — no critico, documentado - **Simulacion:** 0% en las lineas auditadas

### 2.7 [L3] score 4.4000 · RARO,NUM

> - Unidades analizadas: 22 - Bytes: 4657 · SHA256: `ae5558386eb79a9cbde1df4a8f422db53d6752da2100e601859c5a798029315e` - Score maximo: 9.6000 · PROC=1 COND=4 MED=1 CAUSA=0

### 2.8 [L17] score 4.0497 · RARO,NUM,ESTRUCT

> ### 2.1 [L85] score 9.6000 · RARO,DEF,PROC,COND,NUM,ESTRUCT

### 2.9 [L35] score 3.9000 · RARO,NUM

> > 1. **Gemini v1** — Truncado a 742/1868 (40%). Hash falso (SHA-256 de cadena vacia). 1 falso positivo CRITICO: `/dev/zero` marcado PASS siendo hang infinito. 2. **Gemini v2** — Honesto (declaro no-ejecucion). Detecto `/dev/zero` como CRITICO. 3 parches validos. 3. **DeepSeek** — 100% cobertura (1868/1868 lineas). 7 defectos identificados. 6 parches aplicados. 1 pendiente por fragilidad tecnica.

### 2.10 [L39] score 3.9000 · RARO,NUM

> > ### P1 — Guard /dev/zero (CRITICO, APLICADO) `load_config()` colgaba con `/dev/zero` por `read` infinito sin EOF. Fix: rechazo de symlink/no-regular + rechazo de `/proc/kcore`, `/proc/self/mem`, `/dev/*` + cap de tamano 64KB. Verificado: `rc=2` para `/dev/zero` y `/dev/urandom`.

### 2.11 [L43] score 3.9000 · RARO,NUM

> > ### P4 — Header desactualizado (BAJO, APLICADO) Header declaraba "base R7 (1713 lineas)". Archivo real: 1883 lineas en el momento del parche. Fix: "base R8 (1883 lineas verificadas con wc -l)".

### 2.12 [L47] score 3.9000 · RARO,NUM

> > ### A — --config sin argumento (ALTO, APLICADO) `shift` con `$#=1` bajo `set -e` abortaba con rc=1 sin mensaje. Fix: detectar `$#==1`, imprimir error, devolver rc=2. Verificado: `rc=2` con mensaje.

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L90) score 3.4000 · RARO — - Sin secuencia replicable completa
- (L86) score 2.2000 · RARO — El texto no expone relaciones causales explicitas.
- (L67) score 2.0000 · RARO — No se detectaron unidades de alta rareza fuera de estructura.

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L19] > 1. Upload de Gemini en Android trunca archivos > 15KB. Pegar como texto plano o split. 2. Nunca confiar en hash de LLM sin verificar. Gemini v1 reporto hash de cadena vacia. 3. `--selftest` debe ser silencioso. T7 reproducia audio 4s sin aviso. 4. Guards de `read` requieren verificar tipo de archivo. `/dev/zero` es trampa clasica. 5. Un LLM que aborta honestamente vale mas que uno que alucina. 6. `/tmp` no es escribible en Termux. Usar `~/storage/downloads/` para scripts. 7. `python3 -c "..."` es fragil con backticks. Usar heredoc `<< 'EOF'`. 8. `sed -i "${LINE}c..."` falla si LINE esta mal. Usar `str.replace()` de Python por patron exacto. 9. Backups con nombres personalizados (`.3fix.`, `.reapply.`) no matchean globs genericos. Verificar con `wc -l` antes de restaurar.
2. [L69] ## 4. Protocolo de replica
3. [L75] - [L30] ### P3 — mkfifo race (BAJO, APLICADO) `AUDIO_TEMP_PATHS+=()` registraba DESPUES de `mkfifo`. Race de microsegundos si fallaba a medias. Fix: registrar en array ANTES de `mkfifo` en binaural + isochronic (2 bloques). - [L54] 1. TOCTOU pgrep→kill en purge_orphan_sensor_wrappers — requiere pidfd_send_signal (no en bash). Mitigado con ppid + cmdline exacta. TODO-R9. 2. terminate_pid no captura nietos re-parentando entre SIGTERM y SIGKILL (ventana ~50us). Snapshot estatico cubre 99%. 3. hardware_guard termica: heuristica t>=100 = decimas de °C. Inalcanzable fisico en movil. 4. resume_session con rem>86400: falla silencioso. Requiere CSV manipulado. No explotable. 5. --selftest --config no lee config (short-circuit antes de load_config). Cosmetico. 6. _latest_sessions no filtra CSVs vacios. run_analytics devuelve NO_DATA correctamente. - [L76] - **Antes de auditoria:** 9/10 declarado por el autor - **Despues de auditoria + 6 parches:** 9.5/10 real - **Cobertura auditoria:** 100% (1868/1868 lineas) - **Parches aplicados:** 6/7 (P1, P2, P3, P4, A, C) - **Pendiente:** B (--analytics --json-out) — no critico, documentado - **Simulacion:** 0% en las lineas auditadas - [L85] 1. Upload de Gemini en Android trunca archivos > 15KB. Pegar como texto plano o split. 2. Nunca confiar en hash de LLM sin verificar. Gemini v1 reporto hash de cadena vacia. 3. `--selftest` debe ser si

### 4.1 Precondiciones

- [L9] - (L85) 1 - (L30) ### P3 — mkfifo race (BAJO, APLICADO) `AUDIO_TEMP_PATHS+=()` registraba DESPUES de `mkfifo` - (L54) 1 - (L76) - **Antes de auditoria:** 9/10 declarado por el autor - **Despues de auditoria + 6 parches:** 9.5/10 real - **Cobertura auditoria:** 100% (1868/1868 lineas) - **Parches aplicados:** 6/7 (P1, P2, P3, P4, A, C) - **Pendiente:** B (--analytics - (L13) 1
- [L19] > 1. Upload de Gemini en Android trunca archivos > 15KB. Pegar como texto plano o split. 2. Nunca confiar en hash de LLM sin verificar. Gemini v1 reporto hash de cadena vacia. 3. `--selftest` debe ser silencioso. T7 reproducia audio 4s sin aviso. 4. Guards de `read` requieren verificar tipo de archivo. `/dev/zero` es trampa clasica. 5. Un LLM que aborta honestamente vale mas que uno que alucina. 6. `/tmp` no es escribible en Termux. Usar `~/storage/downloads/` para scripts. 7. `python3 -c "..."` es fragil con backticks. Usar heredoc `<< 'EOF'`. 8. `sed -i "${LINE}c..."` falla si LINE esta mal. Usar `str.replace()` de Python por patron exacto. 9. Backups con nombres personalizados (`.3fix.`, `.reapply.`) no matchean globs genericos. Verificar con `wc -l` antes de restaurar.
- [L23] > ### P3 — mkfifo race (BAJO, APLICADO) `AUDIO_TEMP_PATHS+=()` registraba DESPUES de `mkfifo`. Race de microsegundos si fallaba a medias. Fix: registrar en array ANTES de `mkfifo` en binaural + isochronic (2 bloques).
- [L27] > 1. TOCTOU pgrep→kill en purge_orphan_sensor_wrappers — requiere pidfd_send_signal (no en bash). Mitigado con ppid + cmdline exacta. TODO-R9. 2. terminate_pid no captura nietos re-parentando entre SIGTERM y SIGKILL (ventana ~50us). Snapshot estatico cubre 99%. 3. hardware_guard termica: heuristica t>=100 = decimas de °C. Inalcanzable fisico en movil. 4. resume_session con rem>86400: falla silencioso. Requiere CSV manipulado. No explotable. 5. --selftest --config no lee config (short-circuit antes de load_config). Cosmetico. 6. _latest_sessions no filtra CSVs vacios. run_analytics devuelve NO_DATA correctamente.
- [L31] > - **Antes de auditoria:** 9/10 declarado por el autor - **Despues de auditoria + 6 parches:** 9.5/10 real - **Cobertura auditoria:** 100% (1868/1868 lineas) - **Parches aplicados:** 6/7 (P1, P2, P3, P4, A, C) - **Pendiente:** B (--analytics --json-out) — no critico, documentado - **Simulacion:** 0% en las lineas auditadas
- [L75] - [L30] ### P3 — mkfifo race (BAJO, APLICADO) `AUDIO_TEMP_PATHS+=()` registraba DESPUES de `mkfifo`. Race de microsegundos si fallaba a medias. Fix: registrar en array ANTES de `mkfifo` en binaural + isochronic (2 bloques). - [L54] 1. TOCTOU pgrep→kill en purge_orphan_sensor_wrappers — requiere pidfd_send_signal (no en bash). Mitigado con ppid + cmdline exacta. TODO-R9. 2. terminate_pid no captura nietos re-parentando entre SIGTERM y SIGKILL (ventana ~50us). Snapshot estatico cubre 99%. 3. hardware_guard termica: heuristica t>=100 = decimas de °C. Inalcanzable fisico en movil. 4. resume_session con rem>86400: falla silencioso. Requiere CSV manipulado. No explotable. 5. --selftest --config no lee config (short-circuit antes de load_config). Cosmetico. 6. _latest_sessions no filtra CSVs vacios. run_analytics devuelve NO_DATA correctamente. - [L76] - **Antes de auditoria:** 9/10 declarado por el autor - **Despues de auditoria + 6 parches:** 9.5/10 real - **Cobertura auditoria:** 100% (1868/1868 lineas) - **Parches aplicados:** 6/7 (P1, P2, P3, P4, A, C) - **Pendiente:** B (--analytics --json-out) — no critico, documentado - **Simulacion:** 0% en las lineas auditadas - [L85] 1. Upload de Gemini en Android trunca archivos > 15KB. Pegar como texto plano o split. 2. Nunca confiar en hash de LLM sin verificar. Gemini v1 reporto hash de cadena vacia. 3. `--selftest` debe ser si

### 4.2 Comprobaciones

- [L82] - [L1] # INFORME APEX R8 — frecuencia_z.sh

### 4.3 Por que ocurre

- [L84] ### 4.3 Por que ocurre

## 5. Vacios declarados

- Ningun vacio critico detectado por marcadores.

