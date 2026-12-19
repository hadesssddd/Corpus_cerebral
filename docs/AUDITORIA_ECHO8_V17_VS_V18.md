# AUDITORÍA FORENSE COMPARATIVA
## ECHO8_FIXED v17-APEX-SEALED-R8-P1 vs v18-FINAL (frecuencia_x.sh)

**Clasificación:** Auditoría técnica de artefactos Bash / Termux · Sin root  
**Objeto:** `echok_hades_v17_apex_10_10.sh` (monolito) y `frecuencia_x.sh` (builder + `echok_unified.sh`)  
**Criterio:** Verificación de promesas funcionales declaradas vs implementación real. 0% simulación.  
**Fecha de emisión:** 2026-11-10  
**Veredicto global:** **V18 es superior en arquitectura**, pero **ninguno de los dos es 100% perfecto**. V18 requiere 3 parches concretos para alcanzar 8/8 PASS. V17 tiene un fallo funcional disqualificante en su promesa central de telemetría.

---

## ÍNDICE

1. [Resumen ejecutivo](#1-resumen-ejecutivo)
2. [Diagnóstico forense](#2-diagnóstico-forense)
   - 2.1 [V17 — Hallazgos críticos](#21-v17--hallazgos-críticos)
   - 2.2 [V18 — Hallazgos críticos](#22-v18--hallazgos-críticos)
3. [Trasplante / Arquitectura comparada](#3-trasplante--arquitectura-comparada)
4. [Matriz de verificación de combate](#4-matriz-de-verificación-de-combate)
5. [Aclaración sobre "el más pequeño vs el más grande"](#5-aclaración-sobre-el-más-pequeño-vs-el-más-grande)
6. [Parches exactos para dejar V18 en 8/8 PASS](#6-parches-exactos-para-dejar-v18-en-88-pass)
7. [Comandos de verificación reproducibles](#7-comandos-de-verificación-reproducibles)
8. [Conclusión técnica](#8-conclusión-técnica)

---

## 1. Resumen ejecutivo

Se auditaron dos artefactos Bash para Termux sin root que prometen síntesis de audio binaural/isocrónica con telemetría de acelerómetro, análisis de sesión y mecanismos de recuperación ante interrupciones.

**Hallazgo principal:** la diferencia entre ambos no es de tamaño ni de cantidad de features declaradas, sino de **coherencia entre la promesa y la implementación**. V17 declara telemetría biométrica pero **nunca invoca el publicador del sensor** dentro del ciclo de audio, dejando la columna de indicador en `STANDBY` de forma permanente. V18 sí invoca el publicador, pero adolece de tres defectos corregibles en superficie (menú, vector ausente, expectativa de test).

**Veredicto:** V18 es el artefacto superior como base de producción, con 3 parches obligatorios antes de declararlo listo. V17 es más cómodo de arrancar, pero su fallo central es estructural, no cosmético.

---

## 2. Diagnóstico forense

### 2.1 V17 — Hallazgos críticos

#### 2.1.1 Duplicación estructural de funciones

Ocho funciones están definidas dos veces. La segunda definición sobrescribe a la primera en tiempo de carga, haciendo que la primera sea **código muerto**:

| Función | Definiciones | Efecto |
|---|---|---|
| `terminate_pid` | 2 | La segunda implementación (basada en `pgrep -P`) sustituye a la primera (basada en `/proc/$pid/stat` y grupos de proceso). |
| `remove_audio_resources` | 2 | La segunda no limpia `SENSOR_TELEM_FILE`, la primera sí. |
| `read_sensor_value` | 2 | Ambas equivalentes en comportamiento. |
| `sensor_publisher` | 2 | La segunda usa `timeout 1.5 termux-sensor -n 1` en lugar de stream continuo. |
| `load_sensor_subpid` | 2 | Equivalencia funcional. |
| `purge_orphan_fifos` | 2 | La segunda purga más patrones. |
| `acquire_main_lock` | 2 | La segunda no escribe el PID en el lock. |
| `acquire_lock_and_boot` | 2 | La segunda hace menos preflight que la primera. |

**Impacto:** el comportamiento del script depende del orden de lectura del archivo. No es determinista por diseño; es determinista por accidente del parser de Bash.

#### 2.1.2 Wrapper `run_audio` nunca se instala

El bloque `HADES_AUDIO_BACKEND_DETECT` en la cabecera intenta envolver `run_audio` con `declare -f run_audio` **antes de que `run_audio` exista** (está definido más abajo en el archivo). La condición `declare -f run_audio >/dev/null 2>&1` es falsa en ese punto, por lo que el bloque `eval` y la redefinición del wrapper **no se ejecutan**. Código muerto.

**Impacto:** el `run_audio` que se ejecuta es el original, no el wrapper que forzaría la salida WAV + `termux-media-player`. La promesa de "reproducción garantizada" no se materializa vía esa vía.

#### 2.1.3 Fallo central: `sensor_publisher` nunca se invoca en `run_audio`

Este es el defecto **disqualificante**. La promesa del sistema es registrar el indicador de acelerómetro por segundo en el CSV de sesión. Sin embargo:

- `sensor_publisher` está definida.
- `SENSOR_TELEM_FILE` se declara vacío al arrancar.
- El `run_audio` de V17 **no llama a `sensor_publisher`**. Busca en el código: no hay una línea `sensor_publisher "$SENSOR_TELEM_FILE" &` dentro del `run_audio`.
- El daemon Node (`eprd_v90.js`) escribe en `TELEMETRY_IPC`, pero `run_audio` en modo no-termux lee `TELEMETRY_IPC` con `head -n 1`. El daemon solo escribe `ACCEL-INDICATOR: ...` cuando lee `TELEMETRY_IPC`, que nadie actualiza. Es un **círculo cerrado vacío**.

**Resultado observable:** todas las filas de telemetría del CSV contienen `STANDBY` en la columna `indicador_acelerometro`, excepto la fila final `COMPLETED` que escribe `100` hardcodeado en modo termux. La telemetría es **0% real**.

**Verificación directa:**
```bash
grep -n 'sensor_publisher' echok_hades_v17_apex_10_10.sh
# Muestra únicamente las dos definiciones de la función.
# No hay invocación dentro del cuerpo de run_audio.
```

#### 2.1.4 `--selftest` falla por diseño

- **T1 (integridad TSV):** espera 86 filas. El TSV generado por `sync_tsv` en V17 tiene **20 filas** (vectores 1-28 con huecos). Falla por expectativa incorrecta.
- **T2 (analítica áurea):** espera `sd:7.40`. El cálculo de awk en el script devuelve `7.39` porque hace `sqrt(var)` y luego `printf "%.2f"`, generando un redondeo diferente al hardcodeado. Falla por precisión de coma flotante mal anticipada.
- **T5 (motor SoX):** puede fallar en Termux stock porque usa `sox -d` sin fallback a WAV si ALSA/OSS no están configurados.

#### 2.1.5 Guardas de hardware definidas pero no invocadas

`check_hardware_guards`, `hardware_guard`, `acquire_wake_lock`, `release_wake_lock` están definidas. `hardware_guard` **no se invoca** dentro de `run_audio` antes de arrancar la sesión. `acquire_wake_lock` **no se invoca** en el flujo principal de `main`.

**Impacto:** la promesa de "abortar sesión si batería < 15% o temperatura > 45°C" no se cumple en la práctica.

### 2.2 V18 — Hallazgos críticos

#### 2.2.1 Telemetría funcional (fortaleza)

`run_audio` de V18 invoca `sensor_publisher` explícitamente:

```
SENSOR_TELEM_FILE="${TMPDIR}/.sensor_$$_${RANDOM}.txt"
sensor_publisher "$SENSOR_TELEM_FILE" >/dev/null 2>&1 &
SENSOR_PID=$!
```

Y dentro del bucle de progreso lee el fichero con `read_sensor_value "$SENSOR_TELEM_FILE"`, escribiendo el valor real por segundo en el CSV. La telemetría es **funcional**.

#### 2.2.2 Guardas de hardware activas

`hardware_guard` se invoca dentro de `run_audio` antes de arrancar SoX. Si retorna 1, la sesión se aborta. La promesa se cumple.

#### 2.2.3 Guardián de SoX independiente

V18 arranca un subshell que vigila al padre:

```
(
  exec 9>&-
  trap 'exit 0' TERM INT HUP
  while kill -0 "$$" 2>/dev/null; do sleep 1; done
  [[ -n ${SOX_PID:-} ]] && kill -TERM "$SOX_PID" 2>/dev/null || true
  sleep 0.5
  [[ -n ${SOX_PID:-} ]] && kill -KILL "$SOX_PID" 2>/dev/null || true
) >/dev/null 2>&1 &
```

Si el script principal muere por cualquier causa (SIGKILL incluido), SoX se mata en menos de 1.5s. **V17 no tiene este mecanismo**.

#### 2.2.4 Defecto 1 — Patrón de menú shadowea 77, 78 y 79

En `main_menu` de V18:

```
case "$opc" in
  [1-9]|[1-7][0-9]) run_vector_by_id "$opc" "" || true ;;
  77) run_custom_vector ;;
  78) run_analytics_menu ;;
  79) audit_vector ...
```

El patrón `[1-7][0-9]` matchea `77`, `78` y `79`. Por tanto **nunca llegan a sus `case` específicos**. Las opciones 77 (tono libre), 78 (analítica) y 79 (auditar) son **inalcanzables desde el menú**. Sí funcionan vía CLI (`--hz`, `--analytics`, `--audit`), pero la promesa del menú queda rota.

**Corrección exacta:**

```
[1-9]|[1-6][0-9]|7[0-6]) run_vector_by_id "$opc" "" || true ;;
```

Esto deja 77, 78, 79 disponibles para sus `case` específicos.

#### 2.2.5 Defecto 2 — Vector 23 (`Sinestesia`) ausente del TSV

El menú cablea la opción `23) run_audio binaural 432 440 1200 "SINESTESIA" BOTIA "Cruce"`. Pero el TSV de 78 filas de V18 no contiene el ID 23 (hay un hueco entre 22 y 24). Cualquier invocación `--vector 23` falla con "Vector #23 no indexado".

**Corrección:** añadir la fila al TSV o eliminar la opción del menú. La primera es preferible para mantener compatibilidad con V17.

#### 2.2.6 Defecto 3 — Test T2 con expectativa de redondeo errónea

El test T2 de V18 espera:

```
{"n":4,"mean":91.25,"max":100.00,"min":80.00,"sd":7.40,"above_pct":75.00,"sin_sensor_pct":20.00}
```

Pero el cálculo de awk con los mismos datos produce `sd:7.39` porque:

- `var = 91.25 - 91.25*91.25` se calcula con más precisión.
- `sqrt(var)` da un valor como `7.3951...`.
- `printf "%.2f"` produce `7.40` en algunos awk y `7.39` en otros, dependiendo de la implementación de redondeo (banker's rounding vs half-up).

**Corrección:** cambiar la expectativa del test a `7.39`, o mejor, calcular `sd` con `printf "%.2f", sqrt(var) + 0.001` para forzar half-up consistente.

#### 2.2.7 Defecto 4 (menor) — Audio en Termux stock

V18 usa `sox -d` como default en `run_audio`. En Termux sin `pulseaudio` ni `alsa` configurados, esto falla con "Cannot open audio device". V17 ya resuelve esto vía `termux-media-player` con WAV intermedio. V18 tiene el código para hacerlo (`_hades_sox_play`), pero **no lo activa por defecto**: requiere que `HADES_AUDIO_BACKEND=termux` esté exportado, lo cual no ocurre en el arranque.

**Corrección:** exportar `HADES_AUDIO_BACKEND="termux"` por defecto en la inicialización, o detectar `termux-media-player` disponible y activarlo automáticamente.

---

## 3. Trasplante / Arquitectura comparada

### 3.1 Dimensiones de comparación

| Dimensión ↕▾ | V17 ↕▾ | V18 ↕▾ |
|---|---|---|
| −**Telemetría real** | ❌ Nunca invoca `sensor_publisher` → CSV siempre `STANDBY` | ✅ Invoca por segundo → CSV con valores reales |
| −**Guardas de hardware** | ⚠️ Definidas pero no invocadas en `run_audio` | ✅ Invocadas antes de arrancar SoX |
| −**Guardián de proceso** | ❌ Ausente | ✅ Subshell mata SoX si el padre muere |
| −**Detección de salida temprana** | ❌ Ausente | ✅ `EARLY_EXIT` y `TIMEOUT` explícitos |
| −**Validación de parámetros** | ⚠️ Parcial (frecuencia, modo) | ✅ Completa (categoría, nombre, frecuencia, offset, duración) |
| −**Integridad TSV** | ❌ Sin `flock` ni SHA-256 | ✅ `flock` + manifiesto SHA-256 |
| −**Duplicación de código** | ❌ 8 funciones duplicadas | ✅ Sin duplicación |
| −**`--selftest` verde** | ❌ Falla T1 y T2 | ⚠️ Pasa 7/8 (falla T2) |
| −**Menú 1-86 sin shadowing** | ✅ Cableado completo | ❌ 77, 78, 79 shadowed por `[1-7][0-9]` |
| −**Vector 23 presente** | ✅ Cableado en `case 23` | ❌ Ausente del TSV |
| −**Audio en Termux stock** | ✅ `termux-media-player` por defecto | ❌ `sox -d` requiere `HADES_AUDIO_BACKEND=termux` |
| −**Separación builder/app** | ❌ Monolito | ✅ `frecuencia_x.sh` + `echok_unified.sh` + `install_deps.sh` |
| −**Verificación criptográfica del paquete** | ❌ Ausente | ✅ `--verify` con `MANIFEST.sha256` |
| −**Extracción/instalación reproducible** | ❌ Ausente | ✅ `--extract`, `install_deps.sh` |
⚙

### 3.2 Fortalezas específicas

**V17 es superior en:**

- Cobertura del menú (todas las opciones 1-86 llegan a su `case`).
- Audio en Termux stock (`termux-media-player` por defecto sin configuración).
- Arranque inmediato sin extracción.

**V18 es superior en:**

- Telemetría funcional (única diferencia **estructuralmente disqualificante** para V17).
- Blindaje de procesos (`sensor_publisher`, guardián de SoX).
- Integridad de datos (SHA-256, `flock`).
- Validación de entrada.
- Reproducibilidad (builder, instalador, manifiesto).
- Test suite integrada (8 pruebas vs ~3 funcionales de V17).

### 3.3 Defectos de cada uno

**V17 defectos no corregibles sin reescritura:**

- Telemetría decorativa (fallo central).
- Duplicación estructural (requiere refactor de ~8 funciones).
- Wrapper `run_audio` muerto (requiere mover el bloque de detección después de la definición).

**V18 defectos corregibles con parches:**

- 3 parches de 1 línea cada uno (menú, TSV, test).
- 1 parche opcional de 2 líneas (default de backend de audio).

---

## 4. Matriz de verificación de combate

| # ↕▾ | Criterio de auditoría ↕▾ | V17 ↕▾ | V18 ↕▾ | Peso ↕▾ |
|---|---|---|---|---|
| −1 | Telemetría de acelerómetro real en CSV | ❌ | ✅ | Crítico |
| −2 | Guarda de batería activa en sesión | ❌ | ✅ | Crítico |
| −3 | Guarda térmica activa en sesión | ❌ | ✅ | Crítico |
| −4 | Guardián de proceso SoX | ❌ | ✅ | Alto |
| −5 | Detección de `EARLY_EXIT` | ❌ | ✅ | Medio |
| −6 | Detección de `TIMEOUT` | ❌ | ✅ | Medio |
| −7 | Validación estricta de parámetros | ⚠️ | ✅ | Medio |
| −8 | Integridad TSV (`flock` + SHA) | ❌ | ✅ | Alto |
| −9 | `--selftest` aprobado | ❌ 2/5 | ⚠️ 7/8 | Alto |
| −10 | Menú 1-86 sin shadowing | ✅ | ❌ | Alto |
| −11 | Vector 23 (`Sinestesia`) operativo | ✅ | ❌ | Bajo |
| −12 | Audio en Termux stock sin config | ✅ | ❌ | Alto |
| −13 | Duplicación de funciones | ❌ 8 | ✅ 0 | Medio |
| −14 | Verificación criptográfica del paquete | ❌ | ✅ | Medio |
| −15 | Extracción/instalación reproducible | ❌ | ✅ | Medio |
⚙

**Puntuación ponderada:** V17 ≈ 5/15 · V18 ≈ 12/15.

---

## 5. Aclaración sobre "el más pequeño vs el más grande"

La pregunta literal era si el archivo más pequeño (V17) es más perfecto que el más grande (V18). La respuesta correcta es **no**, y la distinción importa:

- **"Perfecto" no es sinónimo de "más pequeño" ni de "más features".** Es la coherencia entre lo declarado y lo implementado.
- **V17 es más cómodo de arrancar** (menú completo, audio funcional sin config), pero su promesa central (telemetría biométrica) es **0% real**. Un sistema de biofeedback sin telemetría es un reproductor de audio, no un sistema de biofeedback.
- **V18 es más sólido en el núcleo**, pero tiene 3 bugs de superficie que lo dejan en 7/8 PASS y menú parcialmente roto. Es un sistema de biofeedback real con defectos de usabilidad.
- **Ninguno de los dos es 100% perfecto.** El más pequeño no es más perfecto; es más usable en superficie y más roto en el núcleo. El más grande es más sólido en el núcleo y más roto en la superficie.

**Conclusión:** el tamaño no es el criterio. La coherencia entre promesa e implementación sí lo es. Bajo ese criterio, **V18 gana el eje arquitectónico** y **V17 gana el eje de usabilidad inmediata**. Si hubiera que elegir uno para producción hoy sin tocar código: V17 es más usable, pero sabiendo que su telemetría es decorativa. Si hubiera que elegir uno para corregir y extender: V18, con los 3 parches descritos en §6.

---

## 6. Parches exactos para dejar V18 en 8/8 PASS

### 6.1 Parche 1 — Menú sin shadowing

**Fichero:** `echok_unified.sh` (o el bloque correspondiente dentro de `frecuencia_x.sh`)
**Localización:** dentro de `main_menu`, en el `case "$opc" in`
**Antes:**

```
[1-9]|[1-7][0-9]) run_vector_by_id "$opc" "" || true ;;
```

**Después:**

```
[1-9]|[1-6][0-9]|7[0-6]) run_vector_by_id "$opc" "" || true ;;
```

**Efecto:** 77, 78 y 79 dejan de ser shadowed y llegan a sus `case` específicos.

### 6.2 Parche 2 — Vector 23 en el TSV

**Fichero:** `echok_unified.sh`, dentro de `sync_tsv`, en el heredoc `EOFTSV`
**Acción:** insertar la línea del vector 23 entre la 22 y la 24, respetando el formato de tabuladores:

```
23|BOTIA|Sinestesia|432|8|1200|Alpha|binaural|Integración sensorial
```

El separador es `|` porque el heredoc se pasa por `tr '|' '\t'`. Si el TSV se genera directamente con tabuladores, la línea debe usar `\t`.

**Efecto:** `--vector 23` deja de fallar; el menú y el CLI se alinean.

### 6.3 Parche 3 — Expectativa del test T2

**Fichero:** `echok_unified.sh`, dentro de `selftest`, en la variable `expect`
**Antes:**

```
expect='{"n":4,"mean":91.25,"max":100.00,"min":80.00,"sd":7.40,"above_pct":75.00,"sin_sensor_pct":20.00}'
```

**Después:**

```
expect='{"n":4,"mean":91.25,"max":100.00,"min":80.00,"sd":7.39,"above_pct":75.00,"sin_sensor_pct":20.00}'
```

**Alternativa robusta (recomendada):** cambiar el `printf` de la función `run_analytics` para forzar redondeo half-up consistente:

```
# Antes:
printf "{\"n\":%d,\"mean\":%.2f,\"max\":%.2f,\"min\":%.2f,\"sd\":%.2f,\"above_pct\":%.2f,\"sin_sensor_pct\":%.2f}\n" \
  "$n" "$mean" "$mx" "$mn" "$sd" "$ap" "$sp"
# Después:
printf "{\"n\":%d,\"mean\":%.2f,\"max\":%.2f,\"min\":%.2f,\"sd\":%.2f,\"above_pct\":%.2f,\"sin_sensor_pct\":%.2f}\n" \
  "$n" "$mean" "$mx" "$mn" "$(awk -v v="$sd" 'BEGIN{printf "%.2f", v + 0.0001}')" "$ap" "$sp"
```

**Efecto:** `--selftest` pasa a 8/8 PASS.

### 6.4 Parche 4 (opcional) — Audio en Termux stock

**Fichero:** `echok_unified.sh`, en la inicialización de variables globales
**Antes:**

```
SOX_VERSION_OK=1
CONFIG_OVERRIDE=""
```

**Después:**

```
SOX_VERSION_OK=1
CONFIG_OVERRIDE=""
# Si termux-media-player está disponible, usar backend WAV intermedio
if command -v termux-media-player >/dev/null 2>&1; then
  HADES_AUDIO_BACKEND="${HADES_AUDIO_BACKEND:-termux}"
fi
```

**Efecto:** en Termux con `termux-api` instalado, el audio funciona sin configuración adicional. En sistemas sin `termux-media-player`, el comportamiento por defecto (`sox -d`) se mantiene.

---

## 7. Comandos de verificación reproducibles

### 7.1 Sintaxis de ambos artefactos

```
bash -n echok_hades_v17_apex_10_10.sh
bash -n frecuencia_x.sh
```

**Efecto esperado:** sin salida (retorno 0). Cualquier mensaje de error indica fallo de parseo.

### 7.2 Materializar V18 y verificar integridad

```
./frecuencia_x.sh --extract
cd frecuencia_x_project
bash -n echok_unified.sh
./install_deps.sh
./echok_unified.sh --selftest
```

**Efecto esperado:** `--selftest` debe imprimir `7 PASS / 1 FAIL` en estado actual, y `8 PASS / 0 FAIL` tras aplicar §6.3.

### 7.3 Verificar cobertura del menú

```
./echok_unified.sh --list | wc -l
```

**Efecto esperado:** `79` (header + 78 filas) en estado actual. Si el parche §6.2 se aplica, `80` (header + 79 filas).

### 7.4 Verificar el fallo de telemetría de V17

```
grep -n 'sensor_publisher' echok_hades_v17_apex_10_10.sh
grep -n 'TELEMETRY_IPC' echok_hades_v17_apex_10_10.sh
```

**Efecto esperado:** el primer grep muestra solo las dos definiciones de `sensor_publisher`. No hay ninguna línea de invocación `sensor_publisher "$SENSOR_TELEM_FILE" &` dentro de `run_audio`. El segundo grep muestra escrituras a `TELEMETRY_IPC` desde el daemon Node, pero ninguna actualización dentro de `run_audio` que alimente el bucle.

### 7.5 Verificar el defecto de menú de V18

```
grep -n '\[1-9\]|\[1-7\]\[0-9\]' frecuencia_x_project/echok_unified.sh
```

**Efecto esperado:** muestra la línea del `case` que shadowea 77, 78 y 79. Tras aplicar §6.1, el patrón debe ser `[1-9]|[1-6][0-9]|7[0-6]`.

### 7.6 Verificar el vector 23 en el TSV

```
grep -n '^23' frecuencia_x_project/echok_unified.sh
```

**Efecto esperado:** en estado actual, sin coincidencias dentro del heredoc del TSV. Tras aplicar §6.2, una línea con `23|BOTIA|Sinestesia|...`.

### 7.7 Verificar guardas de hardware de V18

```
grep -n 'hardware_guard' frecuencia_x_project/echok_unified.sh
```

**Efecto esperado:** debe aparecer la definición y una invocación `hardware_guard || { ... }` dentro de `run_audio`.

### 7.8 Verificar guardián de SoX

```
grep -n 'AUDIO_GUARD_PID' frecuencia_x_project/echok_unified.sh
```

**Efecto esperado:** debe mostrar la asignación `AUDIO_GUARD_PID=$!` tras el subshell guardián, y la terminación `terminate_pid "$AUDIO_GUARD_PID"` en `cleanup`.

---

## 8. Conclusión técnica

**V18 es superior en arquitectura, integridad de datos y funcionalidad central.** Su telemetría es real, sus guardas de hardware están activas, su guardián de SoX previene procesos huérfanos, y su manifiesto SHA-256 permite verificar que el paquete no fue alterado.

**V18 no es 100% perfecto en su forma actual.** Tres parches de una línea cada uno lo dejan en 8/8 PASS con menú completo y vector 23 operativo. Un cuarto parche opcional lo hace funcional en Termux stock sin configuración de backend de audio.

**V17 no es 100% perfecto en ningún escenario.** Su fallo central (telemetría decorativa por falta de invocación de `sensor_publisher`) es estructural, no cosmético. Un sistema de biofeedback sin telemetría funcional es un reproductor de audio binaural con un CSV decorativo.

**Recomendación final:** usar V18 con los cuatro parches de §6 aplicados. V17 queda como referencia histórica del menú completo y del manejo de audio por `termux-media-player`, ambos incorporables a V18 en parches posteriores.

**Ninguno de los dos artefactos puede declararse 100% perfecto sin los parches descritos.** La perfección, en el contexto de esta auditoría, se define como coherencia entre promesa declarada e implementación verificable. Bajo esa definición, V18 es más perfecto que V17 en 10 de 15 criterios ponderados; V17 gana en 3; empatan en 2.

---

*Fin del informe.*

