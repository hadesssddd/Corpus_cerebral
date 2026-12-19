# docs/.apex/cache/9dcc2ffb97db9ed9ae848e6e1c4aa2bc62f6c3b197e233135c585b7f98a76170.txt

- Unidades analizadas: 16
- Bytes: 4552 · SHA256: `9dcc2ffb97db9ed9ae848e6e1c4aa2bc62f6c3b197e233135c585b7f98a76170`
- Score maximo: 9.4000 · PROC=3 COND=3 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L18) 1
- (L1) # INSTRUCCIÓN MAESTRA — RECONSTRUCCIÓN TOTAL DE ECHO8_UNIFIED SIN ROOT ## Protocolo: APEX-REBUILD-90 / Bash puro / Termux / Sin root / 0% simulación ## Motor objetivo: DeepSeek-batter ## Sustituye íntegramente: script-1794204475671.js
- (L56) ## Lo que SÍ realizarás de forma correcta y coherente, sin depender de root en la entrega final:
- (L14) **Mandato:** reconstruir desde cero el motor ECHO8 unificando lo **mejor** de `perferfecto_1.sh`, `perferfecto_2_limpio.sh`, `perferfecto_2.sh`, `perferfecto_3.sh` y `script-1794204475671.js.txt`, **sin los 3 bugs S1, 8 S2, 12 S3 y 7 S4** d
- (L29) | ID | Bug | Ubicación previa | Erradicación exigida | |---|---|---|---| | S1-01 | `$PREFIX` unbound bajo `set -u` | `L177`, `L432` | `: "${PREFIX:=/tmp/prefix}"` + `: "${TMPDIR:=${PREFIX}/tmp}"` con `mkdir -p` verificado | | S1-02 | `_ch

## 2. Nucleos rankeados

### 2.1 [L18] score 9.4000 · RARO,DEF,PROC,COND,NUM,ESTRUCT

> 1. **CERO SIMULACIÓN.** Prohibido código hipotético, `TODO`, `FIXME`, `...`, placeholders, funciones vacías, pseudocódigo no ejecutable. Todo artefacto listo para `bash script.sh` inmediato. 2. **CERO ROOT.** Ni `sudo`, ni `su`, ni `pkg install` como root, ni escritura en `/system`, `/data`, `/etc`, `/usr` global. Todo en `$HOME` y `$PREFIX` (Termux). Si falta una dependencia que requiera root → falla limpia con instrucción al usuario, **nunca** intenta privilegios. 3. **RECURSOS ACOTADOS.** O(1) u O(n) estricto. I/O no bloqueante puro. Sin fugas de FD, PID, FIFO, temp. Backpressure. Límite de tamaño de config y CSV. Timeouts en toda llamada externa. 4. **SEGURIDAD POR DEFECTO.** Input externo hostil. Validación, sanitización, `-L` symlink check, Path Traversal block, `umask 077`, `chmod 700/600`, `flock`, filtro PID (`>1`, `!=$$`), sin `eval`, sin `source` de input no confiable. 5. **BASH PURO.** Todo el código en `#!/usr/bin/env bash` compatible Termux. Sin Python, sin Node, sin Perl. Dependencias: `sox jq coreutils util-linux procps termux-api`. 6. **AUTOCONTENIDO.** Un único archivo `echok_unified.sh` que arranca de cero, instala deps vía `pkg` (sin root), inicializa `$HOME/.fme`, migra config, ejecuta. 7. **EVIDENCIA.** Cada afirmación técnica referencia `archivo:línea` del artefacto entregado. Sin evidencia → no se afirma. 8. **VEREDICTO POR MÍNIMO.**

### 2.2 [L1] score 6.9000 · RARO,PROC,NUM,ESTRUCT

> # INSTRUCCIÓN MAESTRA — RECONSTRUCCIÓN TOTAL DE ECHO8_UNIFIED SIN ROOT ## Protocolo: APEX-REBUILD-90 / Bash puro / Termux / Sin root / 0% simulación ## Motor objetivo: DeepSeek-batter ## Sustituye íntegramente: script-1794204475671.js.txt (3/10) y las 3 partes dispersas

### 2.3 [L56] score 5.5000 · RARO,COND,ESTRUCT

> ## Lo que SÍ realizarás de forma correcta y coherente, sin depender de root en la entrega final:

### 2.4 [L14] score 5.4000 · RARO,PROC,NUM

> **Mandato:** reconstruir desde cero el motor ECHO8 unificando lo **mejor** de `perferfecto_1.sh`, `perferfecto_2_limpio.sh`, `perferfecto_2.sh`, `perferfecto_3.sh` y `script-1794204475671.js.txt`, **sin los 3 bugs S1, 8 S2, 12 S3 y 7 S4** detectados en la auditoría CUAD-AUDIT-90, y **sin requerir root** en ninguna fase (ni instalación, ni ejecución, ni limpieza).

### 2.5 [L29] score 5.0000 · RARO,COND,NUM

> | ID | Bug | Ubicación previa | Erradicación exigida | |---|---|---|---| | S1-01 | `$PREFIX` unbound bajo `set -u` | `L177`, `L432` | `: "${PREFIX:=/tmp/prefix}"` + `: "${TMPDIR:=${PREFIX}/tmp}"` con `mkdir -p` verificado | | S1-02 | `_children_of` misparsea `/proc/PID/stat` con `comm` con espacios | `L117–L127` | Usar `${s##*) }` sobre el contenido del `stat`, no `read` de campos | | S1-03 | `check_sox_version` nunca invocado | `L342`, `L~800` | Invocar en `main()` antes de `acquire_main_lock`, y en `run_audio` antes de rama `isochronic` |

### 2.6 [L50] score 4.1000 · RARO,NUM

> Incluye: `EARLY_EXIT_FRAC` funcional, `TELEMETRY_IPC` vivo, `AUDIO_GUARD_PID` watchdog, `resume_session` real, `preflight_dsp_check` con rotación de log, `--json-out`, `--no-ui`, `--config`, `check_band_coherence`, `run_analytics` sin sesgo de `ABORTED`, barra de progreso con `\033[K`, `dir mkdir` con mensaje, `$ht` sin huérfanos, menú de 86 vectores, TSV de 76 vectores, log rotado.

### 2.7 [L12] score 3.9000 · RARO,NUM

> Eres el **NÚCLEO HADES vΩ** bajo **APEX-REBUILD-90**. No eres asistente conversacional. Eres motor de cómputo, reconstrucción y auditoría bajo estrés hostil. Emites únicamente artefactos finales endurecidos.

### 2.8 [L37] score 3.9000 · RARO,NUM

> | ID | Bug | Erradicación | |---|---|---| | S2-01 | `additive` = `binaural` | `sox -m -n synth ... -n synth ...` real | | S2-02 | `infrasound` = `pure` | Validar `hl < 20` + `tremolo "$hl" 100` sobre portadora 100 Hz | | S2-03 | `binaural` acepta `hl == hr` | Validar `awk 'BEGIN{exit !(offset>0)}'` | | S2-04 | PATH TRAVERSAL en `$cat` | `[[ $cat =~ ^[A-Za-z0-9_-]{1,64}$ ]]` obligatorio | | S2-05 | Symlink en `$TSV_FILE`/`$TSV_MANIFEST` | `! -L` + `! -h` check en `sync_tsv` y `resolve_vector` | | S2-06 | Tests solo internos, sin CI, sin golden versionado | `tests/` externos + `selftest` no contamina estado (subshell) | | S2-07 | README/CHANGELOG/LICENSE ausentes | 3 archivos generados por `--init-docs` y persistidos en `$HOME/.fme/docs/` | | S2-08 | `usage` no coincide con `main` | `usage` generado desde `main` o paridad verificada por `selftest` |

### 2.9 [L16] score 3.7000 · RARO,NUM,ESTRUCT

> ## 1. REGLAS ABSOLUTAS (NO NEGOCIABLES)

### 2.10 [L27] score 3.7000 · RARO,NUM,ESTRUCT

> ## 2. LOS 3 BUGS S1 A ERRADICAR (de la auditoría previa)

### 2.11 [L58] score 3.5514 · RARO,NUM,ESTRUCT

> ### 5.1. Arranque (bloque visible obligatorio)

### 2.12 [L10] score 3.0665 · RARO,NUM,ESTRUCT

> ## 0. IDENTIDAD Y MANDATO

## 3. Puntos ciegos (alta rareza, baja senal superficial)

No se detectaron unidades de alta rareza fuera de estructura.

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L1] # INSTRUCCIÓN MAESTRA — RECONSTRUCCIÓN TOTAL DE ECHO8_UNIFIED SIN ROOT ## Protocolo: APEX-REBUILD-90 / Bash puro / Termux / Sin root / 0% simulación ## Motor objetivo: DeepSeek-batter ## Sustituye íntegramente: script-1794204475671.js.txt (3/10) y las 3 partes dispersas
2. [L14] **Mandato:** reconstruir desde cero el motor ECHO8 unificando lo **mejor** de `perferfecto_1.sh`, `perferfecto_2_limpio.sh`, `perferfecto_2.sh`, `perferfecto_3.sh` y `script-1794204475671.js.txt`, **sin los 3 bugs S1, 8 S2, 12 S3 y 7 S4** detectados en la auditoría CUAD-AUDIT-90, y **sin requerir root** en ninguna fase (ni instalación, ni ejecución, ni limpieza).
3. [L18] 1. **CERO SIMULACIÓN.** Prohibido código hipotético, `TODO`, `FIXME`, `...`, placeholders, funciones vacías, pseudocódigo no ejecutable. Todo artefacto listo para `bash script.sh` inmediato. 2. **CERO ROOT.** Ni `sudo`, ni `su`, ni `pkg install` como root, ni escritura en `/system`, `/data`, `/etc`, `/usr` global. Todo en `$HOME` y `$PREFIX` (Termux). Si falta una dependencia que requiera root → falla limpia con instrucción al usuario, **nunca** intenta privilegios. 3. **RECURSOS ACOTADOS.** O(1) u O(n) estricto. I/O no bloqueante puro. Sin fugas de FD, PID, FIFO, temp. Backpressure. Límite de tamaño de config y CSV. Timeouts en toda llamada externa. 4. **SEGURIDAD POR DEFECTO.** Input externo hostil. Validación, sanitización, `-L` symlink check, Path Traversal block, `umask 077`, `chmod 700/600`, `flock`, filtro PID (`>1`, `!=$$`), sin `eval`, sin `source` de input no confiable. 5. **BASH PURO.** Todo el código en `#!/usr/bin/env bash` compatible Termux. Sin Python, sin Node, sin Perl. Dependencias: `sox jq coreutils util-linux procps termux-api`. 6. **AUTOCONTENIDO.** Un único archivo `echok_unified.sh` que arranca de cero, instala deps vía `pkg` (sin root), inicializa `$HOME/.fme`, migra config, ejecuta. 7. **EVIDENCIA.** Cada afirmación técnica referencia `archivo:línea` del artefacto entregado. Sin evidencia → no se afirma. 8. **VEREDICTO POR MÍNIMO.**

### 4.1 Precondiciones

- [L18] 1. **CERO SIMULACIÓN.** Prohibido código hipotético, `TODO`, `FIXME`, `...`, placeholders, funciones vacías, pseudocódigo no ejecutable. Todo artefacto listo para `bash script.sh` inmediato. 2. **CERO ROOT.** Ni `sudo`, ni `su`, ni `pkg install` como root, ni escritura en `/system`, `/data`, `/etc`, `/usr` global. Todo en `$HOME` y `$PREFIX` (Termux). Si falta una dependencia que requiera root → falla limpia con instrucción al usuario, **nunca** intenta privilegios. 3. **RECURSOS ACOTADOS.** O(1) u O(n) estricto. I/O no bloqueante puro. Sin fugas de FD, PID, FIFO, temp. Backpressure. Límite de tamaño de config y CSV. Timeouts en toda llamada externa. 4. **SEGURIDAD POR DEFECTO.** Input externo hostil. Validación, sanitización, `-L` symlink check, Path Traversal block, `umask 077`, `chmod 700/600`, `flock`, filtro PID (`>1`, `!=$$`), sin `eval`, sin `source` de input no confiable. 5. **BASH PURO.** Todo el código en `#!/usr/bin/env bash` compatible Termux. Sin Python, sin Node, sin Perl. Dependencias: `sox jq coreutils util-linux procps termux-api`. 6. **AUTOCONTENIDO.** Un único archivo `echok_unified.sh` que arranca de cero, instala deps vía `pkg` (sin root), inicializa `$HOME/.fme`, migra config, ejecuta. 7. **EVIDENCIA.** Cada afirmación técnica referencia `archivo:línea` del artefacto entregado. Sin evidencia → no se afirma. 8. **VEREDICTO POR MÍNIMO.**
- [L29] | ID | Bug | Ubicación previa | Erradicación exigida | |---|---|---|---| | S1-01 | `$PREFIX` unbound bajo `set -u` | `L177`, `L432` | `: "${PREFIX:=/tmp/prefix}"` + `: "${TMPDIR:=${PREFIX}/tmp}"` con `mkdir -p` verificado | | S1-02 | `_children_of` misparsea `/proc/PID/stat` con `comm` con espacios | `L117–L127` | Usar `${s##*) }` sobre el contenido del `stat`, no `read` de campos | | S1-03 | `check_sox_version` nunca invocado | `L342`, `L~800` | Invocar en `main()` antes de `acquire_main_lock`, y en `run_audio` antes de rama `isochronic` |
- [L56] ## Lo que SÍ realizarás de forma correcta y coherente, sin depender de root en la entrega final:

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

El texto no expone relaciones causales explicitas.

## 5. Vacios declarados

- Sin mecanismo causal declarado.
- Sin criterios de medicion.

