# docs/.apex/cache/7114593c5547fe7bdd668eb2be1df0d169a938109e85829028da90c86a2a2fa3.txt

- Unidades analizadas: 130
- Bytes: 21623 · SHA256: `cc858ff4f03ffda425c747eab99eb81bebf8bbfc9d9a70c47a536d2c43fc4e1d`
- Score maximo: 9.4000 · PROC=12 COND=20 MED=13 CAUSA=4

## 1. Sintesis extractiva

- (L302) El separador es `|` porque el heredoc se pasa por `tr '|' '\t'`
- (L4) **Clasificación:** Auditoría técnica de artefactos Bash / Termux · Sin root **Objeto:** `echok_hades_v17_apex_10_10.sh` (monolito) y `frecuencia_x.sh` (builder + `echok_unified.sh`) **Criterio:** Verificación de promesas funcionales de
- (L66) Este es el defecto **disqualificante**
- (L106) Y dentro del bucle de progreso lee el fichero con `read_sensor_value "$SENSOR_TELEM_FILE"`, escribiendo el valor real por segundo en el CSV
- (L185) | Dimensión ↕▾ | V17 ↕▾ | V18 ↕▾ | |---|---|---| | −**Telemetría real** | ❌ Nunca invoca `sensor_publisher` → CSV siempre `STANDBY` | ✅ Invoca por segundo → CSV con valores reales | | −**Guardas de hardware** | ⚠

## 2. Nucleos rankeados

### 2.1 [L302] score 9.4000 · RARO,DEF,CAUSA,PROC,COND

> El separador es `|` porque el heredoc se pasa por `tr '|' '\t'`. Si el TSV se genera directamente con tabuladores, la línea debe usar `\t`.

### 2.2 [L4] score 8.4000 · RARO,DEF,COND,MED,NUM

> **Clasificación:** Auditoría técnica de artefactos Bash / Termux · Sin root **Objeto:** `echok_hades_v17_apex_10_10.sh` (monolito) y `frecuencia_x.sh` (builder + `echok_unified.sh`) **Criterio:** Verificación de promesas funcionales declaradas vs implementación real. 0% simulación. **Fecha de emisión:** 2026-11-10 **Veredicto global:** **V18 es superior en arquitectura**, pero **ninguno de los dos es 100% perfecto**. V18 requiere 3 parches concretos para alcanzar 8/8 PASS. V17 tiene un fallo funcional disqualificante en su promesa central de telemetría.

### 2.3 [L66] score 7.6000 · RARO,DEF,PROC,MED

> Este es el defecto **disqualificante**. La promesa del sistema es registrar el indicador de acelerómetro por segundo en el CSV de sesión. Sin embargo:

### 2.4 [L106] score 7.6000 · RARO,DEF,PROC,MED

> Y dentro del bucle de progreso lee el fichero con `read_sensor_value "$SENSOR_TELEM_FILE"`, escribiendo el valor real por segundo en el CSV. La telemetría es **funcional**.

### 2.5 [L185] score 7.5000 · RARO,PROC,COND,MED,NUM

> | Dimensión ↕▾ | V17 ↕▾ | V18 ↕▾ | |---|---|---| | −**Telemetría real** | ❌ Nunca invoca `sensor_publisher` → CSV siempre `STANDBY` | ✅ Invoca por segundo → CSV con valores reales | | −**Guardas de hardware** | ⚠️ Definidas pero no invocadas en `run_audio` | ✅ Invocadas antes de arrancar SoX | | −**Guardián de proceso** | ❌ Ausente | ✅ Subshell mata SoX si el padre muere | | −**Detección de salida temprana** | ❌ Ausente | ✅ `EARLY_EXIT` y `TIMEOUT` explícitos | | −**Validación de parámetros** | ⚠️ Parcial (frecuencia, modo) | ✅ Completa (categoría, nombre, frecuencia, offset, duración) | | −**Integridad TSV** | ❌ Sin `flock` ni SHA-256 | ✅ `flock` + manifiesto SHA-256 | | −**Duplicación de código** | ❌ 8 funciones duplicadas | ✅ Sin duplicación | | −**`--selftest` verde** | ❌ Falla T1 y T2 | ⚠️ Pasa 7/8 (falla T2) | | −**Menú 1-86 sin shadowing** | ✅ Cableado completo | ❌ 77, 78, 79 shadowed por `[1-7][0-9]` | | −**Vector 23 presente** | ✅ Cableado en `case 23` | ❌ Ausente del TSV | | −**Audio en Termux stock** | ✅ `termux-media-player` por defecto | ❌ `sox -d` requiere `HADES_AUDIO_BACKEND=termux` | | −**Separación builder/app** | ❌ Monolito | ✅ `frecuencia_x.sh` + `echok_unified.sh` + `install_deps.sh` | | −**Verificación criptográfica del paquete** | ❌ Ausente | 

### 2.6 [L437] score 7.5000 · RARO,DEF,PROC,NUM

> **V18 no es 100% perfecto en su forma actual.** Tres parches de una línea cada uno lo dejan en 8/8 PASS con menú completo y vector 23 operativo. Un cuarto parche opcional lo hace funcional en Termux stock sin configuración de backend de audio.

### 2.7 [L31] score 7.4000 · RARO,DEF,COND,NUM

> **Hallazgo principal:** la diferencia entre ambos no es de tamaño ni de cantidad de features declaradas, sino de **coherencia entre la promesa y la implementación**. V17 declara telemetría biométrica pero **nunca invoca el publicador del sensor** dentro del ciclo de audio, dejando la columna de indicador en `STANDBY` de forma permanente. V18 sí invoca el publicador, pero adolece de tres defectos corregibles en superficie (menú, vector ausente, expectativa de test).

### 2.8 [L33] score 7.4000 · RARO,DEF,COND,NUM

> **Veredicto:** V18 es el artefacto superior como base de producción, con 3 parches obligatorios antes de declararlo listo. V17 es más cómodo de arrancar, pero su fallo central es estructural, no cosmético.

### 2.9 [L60] score 6.9000 · RARO,DEF,COND,NUM

> El bloque `HADES_AUDIO_BACKEND_DETECT` en la cabecera intenta envolver `run_audio` con `declare -f run_audio` **antes de que `run_audio` exista** (está definido más abajo en el archivo). La condición `declare -f run_audio >/dev/null 2>&1` es falsa en ese punto, por lo que el bloque `eval` y la redefinición del wrapper **no se ejecutan**. Código muerto.

### 2.10 [L68] score 6.9000 · RARO,DEF,COND,NUM

> - `sensor_publisher` está definida. - `SENSOR_TELEM_FILE` se declara vacío al arrancar. - El `run_audio` de V17 **no llama a `sensor_publisher`**. Busca en el código: no hay una línea `sensor_publisher "$SENSOR_TELEM_FILE" &` dentro del `run_audio`. - El daemon Node (`eprd_v90.js`) escribe en `TELEMETRY_IPC`, pero `run_audio` en modo no-termux lee `TELEMETRY_IPC` con `head -n 1`. El daemon solo escribe `ACCEL-INDICATOR: ...` cuando lee `TELEMETRY_IPC`, que nadie actualiza. Es un **círculo cerrado vacío**.

### 2.11 [L141] score 6.9000 · RARO,DEF,COND,NUM

> El patrón `[1-7][0-9]` matchea `77`, `78` y `79`. Por tanto **nunca llegan a sus `case` específicos**. Las opciones 77 (tono libre), 78 (analítica) y 79 (auditar) son **inalcanzables desde el menú**. Sí funcionan vía CLI (`--hz`, `--analytics`, `--audit`), pero la promesa del menú queda rota.

### 2.12 [L262] score 6.9000 · RARO,DEF,COND,NUM

> La pregunta literal era si el archivo más pequeño (V17) es más perfecto que el más grande (V18). La respuesta correcta es **no**, y la distinción importa:

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L302) score 9.4000 · RARO,DEF,CAUSA,PROC,COND — El separador es `|` porque el heredoc se pasa por `tr '|' '\t'`
- (L66) score 7.6000 · RARO,DEF,PROC,MED — Este es el defecto **disqualificante**
- (L106) score 7.6000 · RARO,DEF,PROC,MED — Y dentro del bucle de progreso lee el fichero con `read_sensor_value "$SENSOR_TELEM_FILE"`, escribiendo el valor real por segundo en el CSV
- (L62) score 6.6000 · RARO,DEF,PROC — **Impacto:** el `run_audio` que se ejecuta es el original, no el wrapper que forzaría la salida WAV + `termux-media-player`
- (L397) score 5.9000 · RARO,PROC,MED — **Efecto esperado:** el primer grep muestra solo las dos definiciones de `sensor_publisher`

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L62] **Impacto:** el `run_audio` que se ejecuta es el original, no el wrapper que forzaría la salida WAV + `termux-media-player`. La promesa de "reproducción garantizada" no se materializa vía esa vía.
2. [L66] Este es el defecto **disqualificante**. La promesa del sistema es registrar el indicador de acelerómetro por segundo en el CSV de sesión. Sin embargo:
3. [L106] Y dentro del bucle de progreso lee el fichero con `read_sensor_value "$SENSOR_TELEM_FILE"`, escribiendo el valor real por segundo en el CSV. La telemetría es **funcional**.
4. [L185] | Dimensión ↕▾ | V17 ↕▾ | V18 ↕▾ | |---|---|---| | −**Telemetría real** | ❌ Nunca invoca `sensor_publisher` → CSV siempre `STANDBY` | ✅ Invoca por segundo → CSV con valores reales | | −**Guardas de hardware** | ⚠️ Definidas pero no invocadas en `run_audio` | ✅ Invocadas antes de arrancar SoX | | −**Guardián de proceso** | ❌ Ausente | ✅ Subshell mata SoX si el padre muere | | −**Detección de salida temprana** | ❌ Ausente | ✅ `EARLY_EXIT` y `TIMEOUT` explícitos | | −**Validación de parámetros** | ⚠️ Parcial (frecuencia, modo) | ✅ Completa (categoría, nombre, frecuencia, offset, duración) | | −**Integridad TSV** | ❌ Sin `flock` ni SHA-256 | ✅ `flock` + manifiesto SHA-256 | | −**Duplicación de código** | ❌ 8 funciones duplicadas | ✅ Sin duplicación | | −**`--selftest` verde** | ❌ Falla T1 y T2 | ⚠️ Pasa 7/8 (falla T2) | | −**Menú 1-86 sin shadowing** | ✅ Cableado completo | ❌ 77, 78, 79 shadowed por `[1-7][0-9]` | | −**Vector 23 presente** | ✅ Cableado en `case 23` | ❌ Ausente del TSV | | −**Audio en Termux stock** | ✅ `termux-media-player` por defecto | ❌ `sox -d` requiere `HADES_AUDIO_BACKEND=termux` | | −**Separación builder/app** | ❌ Monolito | ✅ `frecuencia_x.sh` + `echok_unified.sh` + `install_deps.sh` | | −**Verificación criptográfica del paquete** | ❌ Ausente | 
5. [L302] El separador es `|` porque el heredoc se pasa por `tr '|' '\t'`. Si el TSV se genera directamente con tabuladores, la línea debe usar `\t`.
6. [L380] **Efecto esperado:** `--selftest` debe imprimir `7 PASS / 1 FAIL` en estado actual, y `8 PASS / 0 FAIL` tras aplicar §6.3.
7. [L388] **Efecto esperado:** `79` (header + 78 filas) en estado actual. Si el parche §6.2 se aplica, `80` (header + 79 filas).
8. [L397] **Efecto esperado:** el primer grep muestra solo las dos definiciones de `sensor_publisher`. No hay ninguna línea de invocación `sensor_publisher "$SENSOR_TELEM_FILE" &` dentro de `run_audio`. El segundo grep muestra escrituras a `TELEMETRY_IPC` desde el daemon Node, pero ninguna actualización dentro de `run_audio` que alimente el bucle.
9. [L405] **Efecto esperado:** muestra la línea del `case` que shadowea 77, 78 y 79. Tras aplicar §6.1, el patrón debe ser `[1-9]|[1-6][0-9]|7[0-6]`.
10. [L421] **Efecto esperado:** debe aparecer la definición y una invocación `hardware_guard || { ... }` dentro de `run_audio`.
11. [L429] **Efecto esperado:** debe mostrar la asignación `AUDIO_GUARD_PID=$!` tras el subshell guardián, y la terminación `terminate_pid "$AUDIO_GUARD_PID"` en `cleanup`.
12. [L437] **V18 no es 100% perfecto en su forma actual.** Tres parches de una línea cada uno lo dejan en 8/8 PASS con menú completo y vector 23 operativo. Un cuarto parche opcional lo hace funcional en Termux stock sin configuración de backend de audio.

### 4.1 Precondiciones

- [L4] **Clasificación:** Auditoría técnica de artefactos Bash / Termux · Sin root **Objeto:** `echok_hades_v17_apex_10_10.sh` (monolito) y `frecuencia_x.sh` (builder + `echok_unified.sh`) **Criterio:** Verificación de promesas funcionales declaradas vs implementación real. 0% simulación. **Fecha de emisión:** 2026-11-10 **Veredicto global:** **V18 es superior en arquitectura**, pero **ninguno de los dos es 100% perfecto**. V18 requiere 3 parches concretos para alcanzar 8/8 PASS. V17 tiene un fallo funcional disqualificante en su promesa central de telemetría.
- [L31] **Hallazgo principal:** la diferencia entre ambos no es de tamaño ni de cantidad de features declaradas, sino de **coherencia entre la promesa y la implementación**. V17 declara telemetría biométrica pero **nunca invoca el publicador del sensor** dentro del ciclo de audio, dejando la columna de indicador en `STANDBY` de forma permanente. V18 sí invoca el publicador, pero adolece de tres defectos corregibles en superficie (menú, vector ausente, expectativa de test).
- [L33] **Veredicto:** V18 es el artefacto superior como base de producción, con 3 parches obligatorios antes de declararlo listo. V17 es más cómodo de arrancar, pero su fallo central es estructural, no cosmético.
- [L45] | Función | Definiciones | Efecto | |---|---|---| | `terminate_pid` | 2 | La segunda implementación (basada en `pgrep -P`) sustituye a la primera (basada en `/proc/$pid/stat` y grupos de proceso). | | `remove_audio_resources` | 2 | La segunda no limpia `SENSOR_TELEM_FILE`, la primera sí. | | `read_sensor_value` | 2 | Ambas equivalentes en comportamiento. | | `sensor_publisher` | 2 | La segunda usa `timeout 1.5 termux-sensor -n 1` en lugar de stream continuo. | | `load_sensor_subpid` | 2 | Equivalencia funcional. | | `purge_orphan_fifos` | 2 | La segunda purga más patrones. | | `acquire_main_lock` | 2 | La segunda no escribe el PID en el lock. | | `acquire_lock_and_boot` | 2 | La segunda hace menos preflight que la primera. |
- [L60] El bloque `HADES_AUDIO_BACKEND_DETECT` en la cabecera intenta envolver `run_audio` con `declare -f run_audio` **antes de que `run_audio` exista** (está definido más abajo en el archivo). La condición `declare -f run_audio >/dev/null 2>&1` es falsa en ese punto, por lo que el bloque `eval` y la redefinición del wrapper **no se ejecutan**. Código muerto.
- [L68] - `sensor_publisher` está definida. - `SENSOR_TELEM_FILE` se declara vacío al arrancar. - El `run_audio` de V17 **no llama a `sensor_publisher`**. Busca en el código: no hay una línea `sensor_publisher "$SENSOR_TELEM_FILE" &` dentro del `run_audio`. - El daemon Node (`eprd_v90.js`) escribe en `TELEMETRY_IPC`, pero `run_audio` en modo no-termux lee `TELEMETRY_IPC` con `head -n 1`. El daemon solo escribe `ACCEL-INDICATOR: ...` cuando lee `TELEMETRY_IPC`, que nadie actualiza. Es un **círculo cerrado vacío**.
- [L84] - **T1 (integridad TSV):** espera 86 filas. El TSV generado por `sync_tsv` en V17 tiene **20 filas** (vectores 1-28 con huecos). Falla por expectativa incorrecta. - **T2 (analítica áurea):** espera `sd:7.40`. El cálculo de awk en el script devuelve `7.39` porque hace `sqrt(var)` y luego `printf "%.2f"`, generando un redondeo diferente al hardcodeado. Falla por precisión de coma flotante mal anticipada. - **T5 (motor SoX):** puede fallar en Termux stock porque usa `sox -d` sin fallback a WAV si ALSA/OSS no están configurados.
- [L90] `check_hardware_guards`, `hardware_guard`, `acquire_wake_lock`, `release_wake_lock` están definidas. `hardware_guard` **no se invoca** dentro de `run_audio` antes de arrancar la sesión. `acquire_wake_lock` **no se invoca** en el flujo principal de `main`.

### 4.2 Comprobaciones

- [L1] # AUDITORÍA FORENSE COMPARATIVA ## ECHO8_FIXED v17-APEX-SEALED-R8-P1 vs v18-FINAL (frecuencia_x.sh)
- [L4] **Clasificación:** Auditoría técnica de artefactos Bash / Termux · Sin root **Objeto:** `echok_hades_v17_apex_10_10.sh` (monolito) y `frecuencia_x.sh` (builder + `echok_unified.sh`) **Criterio:** Verificación de promesas funcionales declaradas vs implementación real. 0% simulación. **Fecha de emisión:** 2026-11-10 **Veredicto global:** **V18 es superior en arquitectura**, pero **ninguno de los dos es 100% perfecto**. V18 requiere 3 parches concretos para alcanzar 8/8 PASS. V17 tiene un fallo funcional disqualificante en su promesa central de telemetría.
- [L66] Este es el defecto **disqualificante**. La promesa del sistema es registrar el indicador de acelerómetro por segundo en el CSV de sesión. Sin embargo:
- [L106] Y dentro del bucle de progreso lee el fichero con `read_sensor_value "$SENSOR_TELEM_FILE"`, escribiendo el valor real por segundo en el CSV. La telemetría es **funcional**.
- [L185] | Dimensión ↕▾ | V17 ↕▾ | V18 ↕▾ | |---|---|---| | −**Telemetría real** | ❌ Nunca invoca `sensor_publisher` → CSV siempre `STANDBY` | ✅ Invoca por segundo → CSV con valores reales | | −**Guardas de hardware** | ⚠️ Definidas pero no invocadas en `run_audio` | ✅ Invocadas antes de arrancar SoX | | −**Guardián de proceso** | ❌ Ausente | ✅ Subshell mata SoX si el padre muere | | −**Detección de salida temprana** | ❌ Ausente | ✅ `EARLY_EXIT` y `TIMEOUT` explícitos | | −**Validación de parámetros** | ⚠️ Parcial (frecuencia, modo) | ✅ Completa (categoría, nombre, frecuencia, offset, duración) | | −**Integridad TSV** | ❌ Sin `flock` ni SHA-256 | ✅ `flock` + manifiesto SHA-256 | | −**Duplicación de código** | ❌ 8 funciones duplicadas | ✅ Sin duplicación | | −**`--selftest` verde** | ❌ Falla T1 y T2 | ⚠️ Pasa 7/8 (falla T2) | | −**Menú 1-86 sin shadowing** | ✅ Cableado completo | ❌ 77, 78, 79 shadowed por `[1-7][0-9]` | | −**Vector 23 presente** | ✅ Cableado en `case 23` | ❌ Ausente del TSV | | −**Audio en Termux stock** | ✅ `termux-media-player` por defecto | ❌ `sox -d` requiere `HADES_AUDIO_BACKEND=termux` | | −**Separación builder/app** | ❌ Monolito | ✅ `frecuencia_x.sh` + `echok_unified.sh` + `install_deps.sh` | | −**Verificación criptográfica del paquete** | ❌ Ausente | 
- [L277] **Fichero:** `echok_unified.sh` (o el bloque correspondiente dentro de `frecuencia_x.sh`) **Localización:** dentro de `main_menu`, en el `case "$opc" in` **Antes:**
- [L363] ``` bash -n echok_hades_v17_apex_10_10.sh bash -n frecuencia_x.sh ```
- [L372] ``` ./frecuencia_x.sh --extract cd frecuencia_x_project bash -n echok_unified.sh ./install_deps.sh ./echok_unified.sh --selftest ```

### 4.3 Por que ocurre

- [L302] El separador es `|` porque el heredoc se pasa por `tr '|' '\t'`. Si el TSV se genera directamente con tabuladores, la línea debe usar `\t`.
- [L84] - **T1 (integridad TSV):** espera 86 filas. El TSV generado por `sync_tsv` en V17 tiene **20 filas** (vectores 1-28 con huecos). Falla por expectativa incorrecta. - **T2 (analítica áurea):** espera `sd:7.40`. El cálculo de awk en el script devuelve `7.39` porque hace `sqrt(var)` y luego `printf "%.2f"`, generando un redondeo diferente al hardcodeado. Falla por precisión de coma flotante mal anticipada. - **T5 (motor SoX):** puede fallar en Termux stock porque usa `sox -d` sin fallback a WAV si ALSA/OSS no están configurados.
- [L167] - `var = 91.25 - 91.25*91.25` se calcula con más precisión. - `sqrt(var)` da un valor como `7.3951...`. - `printf "%.2f"` produce `7.40` en algunos awk y `7.39` en otros, dependiendo de la implementación de redondeo (banker's rounding vs half-up).
- [L165] Pero el cálculo de awk con los mismos datos produce `sd:7.39` porque:

## 5. Vacios declarados

- Ningun vacio critico detectado por marcadores.

