# docs/.apex/cache/77c4599495d9f68c1a442c441f38cf761d53e308766c2d7527c9a33cab836fff.txt

- Unidades analizadas: 38
- Bytes: 12881 · SHA256: `77c4599495d9f68c1a442c441f38cf761d53e308766c2d7527c9a33cab836fff`
- Score maximo: 10.6000 · PROC=2 COND=8 MED=0 CAUSA=1

## 1. Sintesis extractiva

- (L11) | # ↕▾ | Defecto ↕▾ | Severidad ↕▾ | Vector de fallo ↕▾ | |---|---|---|---| | −D1 | `printf -v o "\\$(printf '%03o' "$b")"` para bytes seguros: si `b` vale, p
- (L181) 1
- (L96) | Cambio ↕▾ | Motivo ↕▾ | |---|---| | −`od ..
- (L34) 1
- (L24) - **Rama `od`:** funciona correctamente y es la única 100% fiable para UTF-8, pero es ineficiente (fork por byte) y su activación depende de que `od` exista en `$PATH`

## 2. Nucleos rankeados

### 2.1 [L11] score 10.6000 · RARO,DEF,CAUSA,PROC,COND,NUM

> | # ↕▾ | Defecto ↕▾ | Severidad ↕▾ | Vector de fallo ↕▾ | |---|---|---|---| | −D1 | `printf -v o "\\$(printf '%03o' "$b")"` para bytes seguros: si `b` vale, p. ej., `48` (`0`), el octal `060` se reinterpreta correctamente, **pero** para bytes como `126` (`~`) se genera `176` octal = `~`, OK; el problema real es que esta rama **no es necesaria** y añade un `printf` anidado por byte (coste O(n) con fork de subshell por byte). | Media (rendimiento) | Bucle O(n²) por substracción de comando | | D2 | En la rama fallback, `case $c in [A-Za-z0-9._~-])` — el guion `-` al final del bracket es correcto en glob POSIX, pero **`~` dentro de `[...]` es literal**, no se expande; OK. Sin embargo `printf -v o '%%%02X' "'$c"` en Bash usa el **valor del carácter según el locale del shell**. Si el shell hereda `LC_ALL=es_MX.UTF-8` (no fijado a `C` en la función), `'ñ'` se convierte a un **code point Unicode** > 255 y `%02X` produce `F1` (truncado) en lugar de la secuencia UTF-8 `C3 B1`. | **Crítica** | Codificación incorrecta en fallback | | D3 | `LC_ALL=C` se asigna solo en la rama fallback (`local LC_ALL=C i c L=${#s}`). En la rama `od`, el `od` hereda el `LC_ALL` del shell padre (el script lo fija con `export LC_ALL` en el encabezado, pero **no lo fija la función**; si alguien la source en un shell con otro locale, `od -tu1` interpreta bytes como unidades de 1 byte

### 2.2 [L181] score 7.0000 · RARO,DEF,NUM,ESTRUCT

> 1. **RFC 3986 §2.3** — definición exacta del conjunto `unreserved` (se asume `ALPHA / DIGIT / "-" / "." / "_" / "~"`, estándar consolidado, pero no citado). 2. **Compatibilidad de `od -tu1` en busybox** — se asume que emite bytes individuales; no verificado contra la implementación real de busybox en Termux. 3. **Comportamiento de `printf -v o '%%%02X' "'$c"` con `c` multibyte bajo `LC_ALL=C`** — se asume que trunca al primer byte (comportamiento histórico de Bash), pero no verificado en la versión exacta de Bash de Termux (`bash --version`). 4. **Interacción de `local LC_ALL=C` con `${s:i:1}`** — conocido problema documentado en bash-completion; no citado. 5. **Robustez del `trap ERR`** con `BASH_COMMAND` y `set -u` — no auditada formalmente. 6. **Alternativas con `xxd`/`hexdump`** — no comparadas; `od` es la opción POSIX más portable. 7. **Rendimiento real** de la versión `od|awk` vs. la original — no medido con `time` en Termux.

### 2.3 [L96] score 6.9000 · RARO,DEF,COND,NUM

> | Cambio ↕▾ | Motivo ↕▾ | |---|---| | −`od ... | awk` en un solo pipeline | Elimina el fork por byte; pasa de O(n) procesos a O(1) procesos. | | `LC_ALL=C od` y `LC_ALL=C awk` explícitos | Independencia total del locale heredado del shell padre. | | Tabla `safe[]` en `awk` | Reemplaza la cadena de `||` por lookup O(1); añade `~` y `-` correctamente. | | `local s=${1-}` | Tolerante a `set -u`; evita aborto si se llama sin args. | | Tope 4096 bytes | Previene DoS en fallback; `val_q` ya limita a 200, pero `urlenc` es genérica. | | Fallback con `LC_ALL=C` en `local` **y** en el bucle | Aunque `local LC_ALL=C` no afecta `${s:i:1}` en todos los Bash, sí afecta a `printf "'$c"` y al `case`. La limitación conocida se documenta. | | `printf ''` en lugar de `printf '%s' ''` | Idéntico, pero más limpio. | ⚙

### 2.4 [L34] score 6.0000 · RARO,COND,NUM,ESTRUCT

> 1. **Forzar `LC_ALL=C` a nivel de función** mediante `local` en el **primer** statement, y adicionalmente re-exportarlo en la subshell del `od` con `env LC_ALL=C od ...` para garantizar independencia del padre. 2. **Eliminar el `printf` anidado** para bytes seguros: usar una **tabla de lookup** construida una sola vez (array asociativo Bash 4+) o, para compatibilidad, una cadena `safes` y `case` con `out+=$c`. 3. **Convertir el bucle por byte en un bucle por lote** usando `od` + `awk` para generar toda la secuencia percent-encoded en **un solo proceso** `awk`, evitando el fork por byte. 4. **Fallback bash puro** solo si `od` **no** existe; en ese fallback, fijar `LC_ALL=C` y usar `printf '%d' "'$c"` para obtener el byte (funciona en `LC_ALL=C`). 5. **Validación de entrada**: `local s=${1-}` para tolerar `set -u`. 6. **Tope de longitud** interno (`(( ${#s} <= 4096 ))`) para prevenir DoS por cadenas gigantes en fallback.

### 2.5 [L24] score 5.8000 · RARO,DEF,NUM

> - **Rama `od`:** funciona correctamente y es la única 100% fiable para UTF-8, pero es ineficiente (fork por byte) y su activación depende de que `od` exista en `$PATH`. - **Rama fallback:** rota para multibyte UTF-8 (`ñ`, `🔧`). El "delta de verificación" del usuario dice que ya está corregida, pero el código entregado **no** garantiza el fix: `local LC_ALL=C` no controla `${s:i:1}` en todas las versiones de Bash. - **Cobertura de tests:** el instalador incluye una prueba end-to-end (`ñ` → `%C3%B1`) y 28 asserts en `auditoria_matriz.sh`, pero **no** hay asserts para `🔧` (emoji, 4 bytes) ni para cadenas con NUL ni para strings largos (>1 KB). El fallback no está ejercitado en la auditoría (solo la rama `od`).

### 2.6 [L158] score 5.8000 · RARO,PROC,COND

> El instalador ya instala `coreutils` (para `od`) en el paso de dependencias; añadir `awk` a la lista `miss+=(awk)` si se quiere garantizar la rama rápida.

### 2.7 [L3] score 5.5000 · RARO,COND,NUM

> **Nota de cobertura:** El presupuesto de contexto se agotó antes de ejecutar los 10 pasos de investigación previstos (verificación RFC 3986, compatibilidad de `od` en Termux/busybox, comportamiento de `printf` fuera de rango, alternativas con `awk`/`xxd`, robustez del `trap ERR`). El presente reporte se basa en análisis estático directo del script `corregido.sh` y del fragmento `urlenc()` entregado, más conocimiento consolidado de Bash/POSIX.

### 2.8 [L189] score 5.2000 · RARO,COND,NUM

> **Recomendación operativa:** ejecutar los 7 checks de la §4.3 en un dispositivo Termux real antes de promover a producción. Si `od` de busybox no emite bytes individuales, el fallback bash (con `LC_ALL=C`) cubre el caso, pero a coste O(n) forks — aceptable para `val_q` ≤ 200 bytes.

### 2.9 [L146] score 5.0000 · RARO,COND,NUM

> Sustituir el bloque `urlenc()` completo (líneas ~15–35 de `lib/matriz.sh`) por la versión v2. **No** requiere cambios en `core.sh` ni en `matriz.sh` principal: la firma `urlenc <string>` se mantiene.

### 2.10 [L150] score 4.3000 · RARO,COND

> - **Obligatoria:** `awk` (POSIX, presente en Termux por defecto vía `busybox` o `gawk`). - **Recomendada:** `od` (coreutils o busybox). Si falta, se usa el fallback bash. - **Instalación en Termux:**

### 2.11 [L7] score 4.2000 · RARO,NUM,ESTRUCT

> ## 1. Diagnóstico forense de `urlenc()` (estado actual)

### 2.12 [L9] score 4.2000 · RARO,NUM,ESTRUCT

> ### 1.1 Defectos detectados en el código vigente

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L158) score 5.8000 · RARO,PROC,COND — El instalador ya instala `coreutils` (para `od`) en el paso de dependencias; añadir `awk` a la lista `miss+=(awk)` si se quiere garantizar la rama rápida.
- (L150) score 4.3000 · RARO,COND — - **Obligatoria:** `awk` (POSIX, presente en Termux por defecto vía `busybox` o `gawk`)
- (L125) score 2.0000 · RARO — **Asserts nuevos a añadir en `auditoria_matriz.sh`:**
- (L167) score 0.0981 · RARO — Y prueba manual end-to-end:
- (L154) score 0.0021 · RARO — ``` pkg install -y coreutils awk ```

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L11] | # ↕▾ | Defecto ↕▾ | Severidad ↕▾ | Vector de fallo ↕▾ | |---|---|---|---| | −D1 | `printf -v o "\\$(printf '%03o' "$b")"` para bytes seguros: si `b` vale, p. ej., `48` (`0`), el octal `060` se reinterpreta correctamente, **pero** para bytes como `126` (`~`) se genera `176` octal = `~`, OK; el problema real es que esta rama **no es necesaria** y añade un `printf` anidado por byte (coste O(n) con fork de subshell por byte). | Media (rendimiento) | Bucle O(n²) por substracción de comando | | D2 | En la rama fallback, `case $c in [A-Za-z0-9._~-])` — el guion `-` al final del bracket es correcto en glob POSIX, pero **`~` dentro de `[...]` es literal**, no se expande; OK. Sin embargo `printf -v o '%%%02X' "'$c"` en Bash usa el **valor del carácter según el locale del shell**. Si el shell hereda `LC_ALL=es_MX.UTF-8` (no fijado a `C` en la función), `'ñ'` se convierte a un **code point Unicode** > 255 y `%02X` produce `F1` (truncado) en lugar de la secuencia UTF-8 `C3 B1`. | **Crítica** | Codificación incorrecta en fallback | | D3 | `LC_ALL=C` se asigna solo en la rama fallback (`local LC_ALL=C i c L=${#s}`). En la rama `od`, el `od` hereda el `LC_ALL` del shell padre (el script lo fija con `export LC_ALL` en el encabezado, pero **no lo fija la función**; si alguien la source en un shell con otro locale, `od -tu1` interpreta bytes como unidades de 1 byte
2. [L158] El instalador ya instala `coreutils` (para `od`) en el paso de dependencias; añadir `awk` a la lista `miss+=(awk)` si se quiere garantizar la rama rápida.

### 4.1 Precondiciones

- [L3] **Nota de cobertura:** El presupuesto de contexto se agotó antes de ejecutar los 10 pasos de investigación previstos (verificación RFC 3986, compatibilidad de `od` en Termux/busybox, comportamiento de `printf` fuera de rango, alternativas con `awk`/`xxd`, robustez del `trap ERR`). El presente reporte se basa en análisis estático directo del script `corregido.sh` y del fragmento `urlenc()` entregado, más conocimiento consolidado de Bash/POSIX.
- [L11] | # ↕▾ | Defecto ↕▾ | Severidad ↕▾ | Vector de fallo ↕▾ | |---|---|---|---| | −D1 | `printf -v o "\\$(printf '%03o' "$b")"` para bytes seguros: si `b` vale, p. ej., `48` (`0`), el octal `060` se reinterpreta correctamente, **pero** para bytes como `126` (`~`) se genera `176` octal = `~`, OK; el problema real es que esta rama **no es necesaria** y añade un `printf` anidado por byte (coste O(n) con fork de subshell por byte). | Media (rendimiento) | Bucle O(n²) por substracción de comando | | D2 | En la rama fallback, `case $c in [A-Za-z0-9._~-])` — el guion `-` al final del bracket es correcto en glob POSIX, pero **`~` dentro de `[...]` es literal**, no se expande; OK. Sin embargo `printf -v o '%%%02X' "'$c"` en Bash usa el **valor del carácter según el locale del shell**. Si el shell hereda `LC_ALL=es_MX.UTF-8` (no fijado a `C` en la función), `'ñ'` se convierte a un **code point Unicode** > 255 y `%02X` produce `F1` (truncado) en lugar de la secuencia UTF-8 `C3 B1`. | **Crítica** | Codificación incorrecta en fallback | | D3 | `LC_ALL=C` se asigna solo en la rama fallback (`local LC_ALL=C i c L=${#s}`). En la rama `od`, el `od` hereda el `LC_ALL` del shell padre (el script lo fija con `export LC_ALL` en el encabezado, pero **no lo fija la función**; si alguien la source en un shell con otro locale, `od -tu1` interpreta bytes como unidades de 1 byte
- [L34] 1. **Forzar `LC_ALL=C` a nivel de función** mediante `local` en el **primer** statement, y adicionalmente re-exportarlo en la subshell del `od` con `env LC_ALL=C od ...` para garantizar independencia del padre. 2. **Eliminar el `printf` anidado** para bytes seguros: usar una **tabla de lookup** construida una sola vez (array asociativo Bash 4+) o, para compatibilidad, una cadena `safes` y `case` con `out+=$c`. 3. **Convertir el bucle por byte en un bucle por lote** usando `od` + `awk` para generar toda la secuencia percent-encoded en **un solo proceso** `awk`, evitando el fork por byte. 4. **Fallback bash puro** solo si `od` **no** existe; en ese fallback, fijar `LC_ALL=C` y usar `printf '%d' "'$c"` para obtener el byte (funciona en `LC_ALL=C`). 5. **Validación de entrada**: `local s=${1-}` para tolerar `set -u`. 6. **Tope de longitud** interno (`(( ${#s} <= 4096 ))`) para prevenir DoS por cadenas gigantes en fallback.
- [L96] | Cambio ↕▾ | Motivo ↕▾ | |---|---| | −`od ... | awk` en un solo pipeline | Elimina el fork por byte; pasa de O(n) procesos a O(1) procesos. | | `LC_ALL=C od` y `LC_ALL=C awk` explícitos | Independencia total del locale heredado del shell padre. | | Tabla `safe[]` en `awk` | Reemplaza la cadena de `||` por lookup O(1); añade `~` y `-` correctamente. | | `local s=${1-}` | Tolerante a `set -u`; evita aborto si se llama sin args. | | Tope 4096 bytes | Previene DoS en fallback; `val_q` ya limita a 200, pero `urlenc` es genérica. | | Fallback con `LC_ALL=C` en `local` **y** en el bucle | Aunque `local LC_ALL=C` no afecta `${s:i:1}` en todos los Bash, sí afecta a `printf "'$c"` y al `case`. La limitación conocida se documenta. | | `printf ''` en lugar de `printf '%s' ''` | Idéntico, pero más limpio. | ⚙
- [L146] Sustituir el bloque `urlenc()` completo (líneas ~15–35 de `lib/matriz.sh`) por la versión v2. **No** requiere cambios en `core.sh` ni en `matriz.sh` principal: la firma `urlenc <string>` se mantiene.
- [L150] - **Obligatoria:** `awk` (POSIX, presente en Termux por defecto vía `busybox` o `gawk`). - **Recomendada:** `od` (coreutils o busybox). Si falta, se usa el fallback bash. - **Instalación en Termux:**
- [L158] El instalador ya instala `coreutils` (para `od`) en el paso de dependencias; añadir `awk` a la lista `miss+=(awk)` si se quiere garantizar la rama rápida.
- [L189] **Recomendación operativa:** ejecutar los 7 checks de la §4.3 en un dispositivo Termux real antes de promover a producción. Si `od` de busybox no emite bytes individuales, el fallback bash (con `LC_ALL=C`) cubre el caso, pero a coste O(n) forks — aceptable para `val_q` ≤ 200 bytes.

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

- [L11] | # ↕▾ | Defecto ↕▾ | Severidad ↕▾ | Vector de fallo ↕▾ | |---|---|---|---| | −D1 | `printf -v o "\\$(printf '%03o' "$b")"` para bytes seguros: si `b` vale, p. ej., `48` (`0`), el octal `060` se reinterpreta correctamente, **pero** para bytes como `126` (`~`) se genera `176` octal = `~`, OK; el problema real es que esta rama **no es necesaria** y añade un `printf` anidado por byte (coste O(n) con fork de subshell por byte). | Media (rendimiento) | Bucle O(n²) por substracción de comando | | D2 | En la rama fallback, `case $c in [A-Za-z0-9._~-])` — el guion `-` al final del bracket es correcto en glob POSIX, pero **`~` dentro de `[...]` es literal**, no se expande; OK. Sin embargo `printf -v o '%%%02X' "'$c"` en Bash usa el **valor del carácter según el locale del shell**. Si el shell hereda `LC_ALL=es_MX.UTF-8` (no fijado a `C` en la función), `'ñ'` se convierte a un **code point Unicode** > 255 y `%02X` produce `F1` (truncado) en lugar de la secuencia UTF-8 `C3 B1`. | **Crítica** | Codificación incorrecta en fallback | | D3 | `LC_ALL=C` se asigna solo en la rama fallback (`local LC_ALL=C i c L=${#s}`). En la rama `od`, el `od` hereda el `LC_ALL` del shell padre (el script lo fija con `export LC_ALL` en el encabezado, pero **no lo fija la función**; si alguien la source en un shell con otro locale, `od -tu1` interpreta bytes como unidades de 1 byte

## 5. Vacios declarados

- Sin criterios de medicion.

