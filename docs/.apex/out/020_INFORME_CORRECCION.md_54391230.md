# INFORME_CORRECCION.md

- Unidades analizadas: 23
- Bytes: 12857 · SHA256: `c72f985017a55790bdcf8be341fa78368a329b5566a53c4feaf557ca3075bdf5`
- Score maximo: 9.0000 · PROC=3 COND=4 MED=1 CAUSA=1

## 1. Sintesis extractiva

- (L129) **[INFERENCIA]** - A-1: el contrato decía "campo 8 del CSV" para el estado de sesión; el esquema real sellado del CSV pone el cierre en **campo 4** (y ABORT en campo 7 de las filas INTERRUPTED que escribe el cleanup)
- (L31) | ID | Ubicación original | Cambio realizado | Prueba validante (salida REAL) | |----|--------------------|------------------|--------------------------------| | **A-1** | echok.sh L1157: stub `[78] Analítica no implementada` | Función `
- (L3) **Protocolo:** DEPREDADOR⁹⁰ / NÚCLEO HADES vΩ — APEX PREDATOR CONTRACT **Alcance:** eliminación total y verificable de los 11 defectos catalogados (A-1…D-3) **Método:** corrección mínima sobre bases byte-idénticas + batería 
- (L154) [CONFIANZA: alta — 18/18 pruebas de ejecución real en verde, diffs mínimos verificados contra las prohibiciones P1–P7, y la batería cazó y corrigió una regresión latente antes de la entrega; el auditor humano conserva la última p
- (L56) T2 · SMOKE SANDBOX [T2-R4] RC=0 | banners(BLINDAJE APEX-HARDENED)=3 (min 2) | TSV=76 líneas | 9-campos-tab=76 | sello==real: SÍ | procesos residuales=0 [T2-R2] RC=0 | banners(BLINDAJE APEX-HARDENED)=3 (min 2) | TSV=76 líneas | 9-campos-

## 2. Nucleos rankeados

### 2.1 [L129] score 9.0000 · RARO,DEF,CAUSA,PROC,NUM

> **[INFERENCIA]** - A-1: el contrato decía "campo 8 del CSV" para el estado de sesión; el esquema real sellado del CSV pone el cierre en **campo 4** (y ABORT en campo 7 de las filas INTERRUPTED que escribe el cleanup). Se implementó la lectura del esquema REAL para no inventar métricas — el intento del contrato (categorías COMPLETED/EARLY_EXIT/AUDIO_ERROR/ABORT) se respeta al 100%. - B-4: se añadió una línea de log por ciclo con `ts + delay + ciclo` (R4 solo registra el colapso una vez) porque el criterio de aceptación exige "el intervalo crece observando los timestamps del log de fallback" — sin ese registro la observación sería imposible; el mecanismo de backoff es idéntico a R4. - A-2: el guard `Out_of_Range` de L327 es igualmente inalcanzable (implícito en la igualdad de L325) pero **no** fue ordenado eliminarlo: se preservó. - Instalador: se añadió shebang Termux (el original carecía de él); exigido por el diseño D-2/D-3, que require código de verificación ANTES del heredoc. - Marcador de menú D-1: `APEX-HARDENED` fue verificado como cadena presente SOLO en el banner del menú del núcleo embebido (1 ocurrencia en fuente, 0 en cleanup).

### 2.2 [L31] score 7.0000 · RARO,PROC,COND,MED,NUM

> | ID | Ubicación original | Cambio realizado | Prueba validante (salida REAL) | |----|--------------------|------------------|--------------------------------| | **A-1** | echok.sh L1157: stub `[78] Analítica no implementada` | Función `analitica_v14()` (L1010–1064): recorre `$LOG_DIR/*/*.csv`, cuenta sesiones por estado de cierre real del esquema CSV (COMPLETED/EARLY_EXIT/AUDIO_ERROR en campo 4; ABORT en campo 7 de filas INTERRUPTED), indicador máximo (campo 3, ignora SIN_SENSOR), top-5 sesiones recientes con ruta completa, bucket "Sin cierre" si aplica. Opción 78 → `78) analitica_v14 ;;` (L1214). `return 0` garantizado incluso con 0 sesiones. | T2-R4 + prueba dedicada con script real en sandbox: **0 sesiones → `[i] Sin sesiones registradas.` RC 0**; **1 sesión → `Sesiones totales : 1 | COMPLETED: 1 | Indicador máximo : 91.0% → <ruta completa>` RC 0** | | **A-2** | echok.sh L326 (CUSTOM/Tremolo) y L328-331 (bloque Schumann redundante) | Eliminadas las ramas inalcanzables; preservados firma `(l, r, declared)`, cálculo de offset, guard Out_of_Range, advertencia L332-333 y `return 0` final. | T3-R4: **`TOTAL llamadas simuladas: 76 | warnings incoherencia: 0`** | | **B-1** | echux2.sh get_band L272-278 (H1 7.60–8.10, H2 14.00–14.50, … solapados) | 7 umbrales alineados al canon R4: H1 7.70–7.95, H2 14.20–14.40, H3 20.70–20.90, H4 27.20–27.40, H5 33.7

### 2.3 [L3] score 5.9000 · RARO,PROC,NUM

> **Protocolo:** DEPREDADOR⁹⁰ / NÚCLEO HADES vΩ — APEX PREDATOR CONTRACT **Alcance:** eliminación total y verificable de los 11 defectos catalogados (A-1…D-3) **Método:** corrección mínima sobre bases byte-idénticas + batería T1–T6 de ejecución real **Resultado:** **18/18 verificaciones en verde** — `[BATERÍA COMPLETA EN VERDE]`

### 2.4 [L154] score 5.2000 · RARO,COND,NUM

> [CONFIANZA: alta — 18/18 pruebas de ejecución real en verde, diffs mínimos verificados contra las prohibiciones P1–P7, y la batería cazó y corrigió una regresión latente antes de la entrega; el auditor humano conserva la última palabra.]

### 2.5 [L56] score 5.0000 · RARO,COND,NUM

> T2 · SMOKE SANDBOX [T2-R4] RC=0 | banners(BLINDAJE APEX-HARDENED)=3 (min 2) | TSV=76 líneas | 9-campos-tab=76 | sello==real: SÍ | procesos residuales=0 [T2-R2] RC=0 | banners(BLINDAJE APEX-HARDENED)=3 (min 2) | TSV=76 líneas | 9-campos-tab=76 | sello==real: SÍ | procesos residuales=0 [T2-EMB] RC=0 | banners(APEX-HARDENED)=1 (min 1) | TSV=76 líneas | 9-campos-tab=76 | sello==real: SÍ | procesos residuales=0 [T2-R2-bis] RC=0 | mtime TSV antes=1792232935 después=1792232935 | mensajes de regeneración=0 [T2-R2-ter] líneas con delay=0.5s: 10 | con delay=1.0s: 6 (duplicación tras ciclo 10)

### 2.6 [L68] score 5.0000 · RARO,COND,NUM

> T4 · ARRANQUE EMBEBIDO [T4-a] RC=0 | línea del menú=3 | línea del HALT=19 | llamadas a cleanup en trace=1 [T4-a-PASS] el menú renderiza ANTES de cualquier salida/cleanup [T4-b] RC=0 | huérfano: MUERTO (purgado) | mensajes de purga en stderr: 1 | banners de menú: 1 [T4-b-PASS] purga ejecutada y menú operativo después — cero muertes post-purga

### 2.7 [L12] score 4.4000 · RARO,NUM

> | # | Artefacto | Ruta | Líneas | bash -n | |---|-----------|------|--------|---------| | A | echok.sh (R4 corregido) | `download/echok.sh` | 1223 | OK | | B | echux2.sh (R2 corregido) | `download/echux2.sh` | 1163 | OK | | C | Instalador regenerado (heredoc corregido + validador D-1/D-2/D-3) | `download/instalador_echok_corregido.sh` | 817 | OK | | D | Embebido corregido extraído (inspección) | `download/embebido_extraido_corregido.sh` | 731 | OK |

### 2.8 [L47] score 3.9807 · RARO,NUM,ESTRUCT

> ## [6].3 EVIDENCIA DE EJECUCIÓN (literal — log íntegro en `evidencia/bateria_salida.log`)

### 2.9 [L19] score 3.9000 · RARO,NUM

> Evidencia complementaria en `download/evidencia/`: diffs completos (`evid_diff_R4.txt`, `evid_diff_R2.txt`, `evid_diff_embebido.txt`), log íntegro de la batería (`bateria_salida.log`) y la batería reproducible (`bateria_T1_T6.sh`).

### 2.10 [L49] score 3.9000 · RARO,NUM

> ``` T1 · SINTAXIS — bash -n sobre los 4 artefactos corregidos [T1-PASS] bash -n OK: echok.sh [T1-PASS] bash -n OK: echux2.sh [T1-PASS] bash -n OK: embebido_extraido_corregido.sh [T1-PASS] bash -n OK: instalador_echok_corregido.sh

### 2.11 [L63] score 3.9000 · RARO,NUM

> T3 · COHERENCIA — 76 llamadas reales × 3 núcleos [T3] echok.sh → == TOTAL llamadas simuladas: 76 | warnings incoherencia: 0 == [T3] echux2.sh → == TOTAL llamadas simuladas: 76 | warnings incoherencia: 0 == [T3] embebido_extraido_corregido.sh → == TOTAL llamadas simuladas: 76 | warnings incoherencia: 0 ==

### 2.12 [L74] score 3.9000 · RARO,NUM

> T5 · VALIDADOR DEL INSTALADOR (positiva + 3 negativas) [T5-positiva] RC=0 [✔] Integridad verificada (SHA256): d28af03919743eac131db5875535f502c5f3c9258796098c1c8520b5341d2005 [✔] MENÚ VERIFICADO EN EJECUCIÓN REAL (marcador "APEX-HARDENED"). [✔] INSTALACIÓN COMPLETA: …/home/storage/downloads/echok.sh [T5-negativa-1] RC=1 | mensajes de éxito=0 | rechazo de menú ausente=1 ← patrón letal C-1 inyectado [T5-negativa-2 (D-2)] RC=1 | diagnóstico específico=1 | stacktrace crudo=0 [T5-negativa-3 (D-3)] RC=1 | alerta de integridad=1 | éxito=0 ← 1 byte alterado

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L148) score 1.1470 · RARO — **[HIPÓTESIS]** — ninguna abierta.

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L3] **Protocolo:** DEPREDADOR⁹⁰ / NÚCLEO HADES vΩ — APEX PREDATOR CONTRACT **Alcance:** eliminación total y verificable de los 11 defectos catalogados (A-1…D-3) **Método:** corrección mínima sobre bases byte-idénticas + batería T1–T6 de ejecución real **Resultado:** **18/18 verificaciones en verde** — `[BATERÍA COMPLETA EN VERDE]`
2. [L31] | ID | Ubicación original | Cambio realizado | Prueba validante (salida REAL) | |----|--------------------|------------------|--------------------------------| | **A-1** | echok.sh L1157: stub `[78] Analítica no implementada` | Función `analitica_v14()` (L1010–1064): recorre `$LOG_DIR/*/*.csv`, cuenta sesiones por estado de cierre real del esquema CSV (COMPLETED/EARLY_EXIT/AUDIO_ERROR en campo 4; ABORT en campo 7 de filas INTERRUPTED), indicador máximo (campo 3, ignora SIN_SENSOR), top-5 sesiones recientes con ruta completa, bucket "Sin cierre" si aplica. Opción 78 → `78) analitica_v14 ;;` (L1214). `return 0` garantizado incluso con 0 sesiones. | T2-R4 + prueba dedicada con script real en sandbox: **0 sesiones → `[i] Sin sesiones registradas.` RC 0**; **1 sesión → `Sesiones totales : 1 | COMPLETED: 1 | Indicador máximo : 91.0% → <ruta completa>` RC 0** | | **A-2** | echok.sh L326 (CUSTOM/Tremolo) y L328-331 (bloque Schumann redundante) | Eliminadas las ramas inalcanzables; preservados firma `(l, r, declared)`, cálculo de offset, guard Out_of_Range, advertencia L332-333 y `return 0` final. | T3-R4: **`TOTAL llamadas simuladas: 76 | warnings incoherencia: 0`** | | **B-1** | echux2.sh get_band L272-278 (H1 7.60–8.10, H2 14.00–14.50, … solapados) | 7 umbrales alineados al canon R4: H1 7.70–7.95, H2 14.20–14.40, H3 20.70–20.90, H4 27.20–27.40, H5 33.7
3. [L129] **[INFERENCIA]** - A-1: el contrato decía "campo 8 del CSV" para el estado de sesión; el esquema real sellado del CSV pone el cierre en **campo 4** (y ABORT en campo 7 de las filas INTERRUPTED que escribe el cleanup). Se implementó la lectura del esquema REAL para no inventar métricas — el intento del contrato (categorías COMPLETED/EARLY_EXIT/AUDIO_ERROR/ABORT) se respeta al 100%. - B-4: se añadió una línea de log por ciclo con `ts + delay + ciclo` (R4 solo registra el colapso una vez) porque el criterio de aceptación exige "el intervalo crece observando los timestamps del log de fallback" — sin ese registro la observación sería imposible; el mecanismo de backoff es idéntico a R4. - A-2: el guard `Out_of_Range` de L327 es igualmente inalcanzable (implícito en la igualdad de L325) pero **no** fue ordenado eliminarlo: se preservó. - Instalador: se añadió shebang Termux (el original carecía de él); exigido por el diseño D-2/D-3, que require código de verificación ANTES del heredoc. - Marcador de menú D-1: `APEX-HARDENED` fue verificado como cadena presente SOLO en el banner del menú del núcleo embebido (1 ocurrencia en fuente, 0 en cleanup).

### 4.1 Precondiciones

- [L31] | ID | Ubicación original | Cambio realizado | Prueba validante (salida REAL) | |----|--------------------|------------------|--------------------------------| | **A-1** | echok.sh L1157: stub `[78] Analítica no implementada` | Función `analitica_v14()` (L1010–1064): recorre `$LOG_DIR/*/*.csv`, cuenta sesiones por estado de cierre real del esquema CSV (COMPLETED/EARLY_EXIT/AUDIO_ERROR en campo 4; ABORT en campo 7 de filas INTERRUPTED), indicador máximo (campo 3, ignora SIN_SENSOR), top-5 sesiones recientes con ruta completa, bucket "Sin cierre" si aplica. Opción 78 → `78) analitica_v14 ;;` (L1214). `return 0` garantizado incluso con 0 sesiones. | T2-R4 + prueba dedicada con script real en sandbox: **0 sesiones → `[i] Sin sesiones registradas.` RC 0**; **1 sesión → `Sesiones totales : 1 | COMPLETED: 1 | Indicador máximo : 91.0% → <ruta completa>` RC 0** | | **A-2** | echok.sh L326 (CUSTOM/Tremolo) y L328-331 (bloque Schumann redundante) | Eliminadas las ramas inalcanzables; preservados firma `(l, r, declared)`, cálculo de offset, guard Out_of_Range, advertencia L332-333 y `return 0` final. | T3-R4: **`TOTAL llamadas simuladas: 76 | warnings incoherencia: 0`** | | **B-1** | echux2.sh get_band L272-278 (H1 7.60–8.10, H2 14.00–14.50, … solapados) | 7 umbrales alineados al canon R4: H1 7.70–7.95, H2 14.20–14.40, H3 20.70–20.90, H4 27.20–27.40, H5 33.7
- [L56] T2 · SMOKE SANDBOX [T2-R4] RC=0 | banners(BLINDAJE APEX-HARDENED)=3 (min 2) | TSV=76 líneas | 9-campos-tab=76 | sello==real: SÍ | procesos residuales=0 [T2-R2] RC=0 | banners(BLINDAJE APEX-HARDENED)=3 (min 2) | TSV=76 líneas | 9-campos-tab=76 | sello==real: SÍ | procesos residuales=0 [T2-EMB] RC=0 | banners(APEX-HARDENED)=1 (min 1) | TSV=76 líneas | 9-campos-tab=76 | sello==real: SÍ | procesos residuales=0 [T2-R2-bis] RC=0 | mtime TSV antes=1792232935 después=1792232935 | mensajes de regeneración=0 [T2-R2-ter] líneas con delay=0.5s: 10 | con delay=1.0s: 6 (duplicación tras ciclo 10)
- [L68] T4 · ARRANQUE EMBEBIDO [T4-a] RC=0 | línea del menú=3 | línea del HALT=19 | llamadas a cleanup en trace=1 [T4-a-PASS] el menú renderiza ANTES de cualquier salida/cleanup [T4-b] RC=0 | huérfano: MUERTO (purgado) | mensajes de purga en stderr: 1 | banners de menú: 1 [T4-b-PASS] purga ejecutada y menú operativo después — cero muertes post-purga
- [L154] [CONFIANZA: alta — 18/18 pruebas de ejecución real en verde, diffs mínimos verificados contra las prohibiciones P1–P7, y la batería cazó y corrigió una regresión latente antes de la entrega; el auditor humano conserva la última palabra.]

### 4.2 Comprobaciones

- [L31] | ID | Ubicación original | Cambio realizado | Prueba validante (salida REAL) | |----|--------------------|------------------|--------------------------------| | **A-1** | echok.sh L1157: stub `[78] Analítica no implementada` | Función `analitica_v14()` (L1010–1064): recorre `$LOG_DIR/*/*.csv`, cuenta sesiones por estado de cierre real del esquema CSV (COMPLETED/EARLY_EXIT/AUDIO_ERROR en campo 4; ABORT en campo 7 de filas INTERRUPTED), indicador máximo (campo 3, ignora SIN_SENSOR), top-5 sesiones recientes con ruta completa, bucket "Sin cierre" si aplica. Opción 78 → `78) analitica_v14 ;;` (L1214). `return 0` garantizado incluso con 0 sesiones. | T2-R4 + prueba dedicada con script real en sandbox: **0 sesiones → `[i] Sin sesiones registradas.` RC 0**; **1 sesión → `Sesiones totales : 1 | COMPLETED: 1 | Indicador máximo : 91.0% → <ruta completa>` RC 0** | | **A-2** | echok.sh L326 (CUSTOM/Tremolo) y L328-331 (bloque Schumann redundante) | Eliminadas las ramas inalcanzables; preservados firma `(l, r, declared)`, cálculo de offset, guard Out_of_Range, advertencia L332-333 y `return 0` final. | T3-R4: **`TOTAL llamadas simuladas: 76 | warnings incoherencia: 0`** | | **B-1** | echux2.sh get_band L272-278 (H1 7.60–8.10, H2 14.00–14.50, … solapados) | 7 umbrales alineados al canon R4: H1 7.70–7.95, H2 14.20–14.40, H3 20.70–20.90, H4 27.20–27.40, H5 33.7

### 4.3 Por que ocurre

- [L129] **[INFERENCIA]** - A-1: el contrato decía "campo 8 del CSV" para el estado de sesión; el esquema real sellado del CSV pone el cierre en **campo 4** (y ABORT en campo 7 de las filas INTERRUPTED que escribe el cleanup). Se implementó la lectura del esquema REAL para no inventar métricas — el intento del contrato (categorías COMPLETED/EARLY_EXIT/AUDIO_ERROR/ABORT) se respeta al 100%. - B-4: se añadió una línea de log por ciclo con `ts + delay + ciclo` (R4 solo registra el colapso una vez) porque el criterio de aceptación exige "el intervalo crece observando los timestamps del log de fallback" — sin ese registro la observación sería imposible; el mecanismo de backoff es idéntico a R4. - A-2: el guard `Out_of_Range` de L327 es igualmente inalcanzable (implícito en la igualdad de L325) pero **no** fue ordenado eliminarlo: se preservó. - Instalador: se añadió shebang Termux (el original carecía de él); exigido por el diseño D-2/D-3, que require código de verificación ANTES del heredoc. - Marcador de menú D-1: `APEX-HARDENED` fue verificado como cadena presente SOLO en el banner del menú del núcleo embebido (1 ocurrencia en fuente, 0 en cleanup).

## 5. Vacios declarados

- Ningun vacio critico detectado por marcadores.

