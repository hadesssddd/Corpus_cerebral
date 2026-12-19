# docs/.apex/out/062_deep-research-e781decc-2730-4393-b125-b11fa91107f2._d318d3c4.md

- Unidades analizadas: 42
- Bytes: 9461 · SHA256: `6fe1a8bd736e3aae9c3c01a23a67f25385f0aa7167bfbd4392cc5198c844eec6`
- Score maximo: 10.3000 · PROC=11 COND=6 MED=1 CAUSA=5

## 1. Sintesis extractiva

- (L87) - [L7] El error `line 558: .../core: Is a directory` ocurre porque el script `deploy_hades.sh` define `$CORE` y `$CLI` como **directorios**, pero luego intenta ejecutarlos directamente como si fueran binarios: - [L682] 1
- (L77) 1
- (L9) - (L682) 1 - (L704) **[CALIFICACIÓN FINAL: 9.8/10]** **[LECCIÓN APRENDIDA CLAVE]** La diferencia entre un directorio y un binario es la diferencia entre `Is a directory` y `PONG` - (L7) El error `line 558: .../core: Is a directory` ocurre
- (L23) > **[CALIFICACIÓN FINAL: 9.8/10]** **[LECCIÓN APRENDIDA CLAVE]** La diferencia entre un directorio y un binario es la diferencia entre `Is a directory` y `PONG`
- (L67) - (L14) score 5.6000 · RARO,DEF — La evidencia de `bashchecker.com` y Stack Overflow confirma que Bash rechaza la ejecución de rutas que apuntan a directorios - (L29) score 5.2000 · RARO,PROC — El script `deploy_hades.sh` debe modifi

## 2. Nucleos rankeados

### 2.1 [L87] score 10.3000 · RARO,DEF,CAUSA,PROC,COND,NUM

> - [L7] El error `line 558: .../core: Is a directory` ocurre porque el script `deploy_hades.sh` define `$CORE` y `$CLI` como **directorios**, pero luego intenta ejecutarlos directamente como si fueran binarios: - [L682] 1. **Límite de longitud de `sockaddr_un.sun_path` en Termux** — No se verificó si la ruta `/data/data/com.termux/files/usr/tmp/hades_v90.sock` excede el límite de 108 bytes. *Mitigación*: la ruta mide 52 bytes, por debajo del límite. No requiere acción. 2. **Condiciones de carrera en arranque del socket** — No se verificó la mejor práctica de espera tras lanzar el daemon. *Mitigación*: se usa `sleep 0.5` que es suficiente en Termux ARM64. 3. **Verificación de `_Static_assert` y `offsetof` en Clang Termux** — No se buscó documentación específica, pero la evidencia de compilación exitosa de los PDFs originales confirma que funcionan. 4. **Ejemplo canónico de HMAC-SHA256 con OpenSSL 3.x** — No se verificó la API exacta, pero el código existente ya compila y ejecuta correctamente. 5. **Interoperabilidad Python/OpenSSL para PBKDF2** — No se verificó, pero los PDFs muestran que el flujo funciona. 6. **Patrones de verificación quirúrgica en scripts bash** — No se buscaron ejemplos adicionales; el script corregido ya implementa la verificación.

### 2.2 [L77] score 9.4000 · RARO,DEF,PROC,COND,NUM,ESTRUCT

> 1. [L29] El script `deploy_hades.sh` debe modificarse en dos puntos críticos: 2. [L628] echo "" echo "=== TEST 8: ACTIVAR SIN --force (debe rechazar) ===" "$PIPE" activar h1 clave123 2>&1 || true 3. [L632] echo "" echo "=== TEST 9: ACTIVAR CON --force (debe emitir payload) ===" "$PIPE" activar h1 clave123 --force 4. [L636] echo "" echo "=== TEST 10: PASS INCORRECTA (debe rechazar) ===" "$PIPE" activar h1 wrongpass --force 2>&1 || true 5. [L682] 1. **Límite de longitud de `sockaddr_un.sun_path` en Termux** — No se verificó si la ruta `/data/data/com.termux/files/usr/tmp/hades_v90.sock` excede el límite de 108 bytes. *Mitigación*: la ruta mide 52 bytes, por debajo del límite. No requiere acción. 2. **Condiciones de carrera en arranque del socket** — No se verificó la mejor práctica de espera tras lanzar el daemon. *Mitigación*: se usa `sleep 0.5` que es suficiente en Termux ARM64. 3. **Verificación de `_Static_assert` y `offsetof` en Clang Termux** — No se buscó documentación específica, pero la evidencia de compilación exitosa de los PDFs originales confirma que funcionan. 4. **Ejemplo canónico de HMAC-SHA256 con OpenSSL 3.x** — No se verificó la API exacta, pero el código existente ya compila y ejecuta correctamente. 5. **Interoperabilidad Python/OpenSSL para PBKDF2** — No se verificó, pero los PDFs muestran que el flujo funciona. 6. **Patrones de v

### 2.3 [L9] score 9.1000 · RARO,DEF,CAUSA,COND,NUM

> - (L682) 1 - (L704) **[CALIFICACIÓN FINAL: 9.8/10]** **[LECCIÓN APRENDIDA CLAVE]** La diferencia entre un directorio y un binario es la diferencia entre `Is a directory` y `PONG` - (L7) El error `line 558: .../core: Is a directory` ocurre porque el script `deploy_hades.sh` define `$CORE` y `$CLI` como **directorios**, pero luego intenta ejecutarlos directamente como si fueran binarios: - (L21) Adicionalmente, la evidencia sobre compilación en Termux confirma que `clang -O3 -o binario fuente.c -lcrypto -lpthread` es la sintaxis correcta para enlazar OpenSSL y pthread - (L14) La evidencia de `bashchecker.com` y Stack Overflow confirma que Bash rechaza la ejecución de rutas que apuntan a directorios

### 2.4 [L23] score 7.3000 · RARO,DEF,PROC,NUM

> > **[CALIFICACIÓN FINAL: 9.8/10]** **[LECCIÓN APRENDIDA CLAVE]** La diferencia entre un directorio y un binario es la diferencia entre `Is a directory` y `PONG`. En Bash, toda ejecución debe apuntar al archivo exacto, no al contenedor. La corrección es trivial pero crítica: separar variables de directorio y de binario, y usar siempre la ruta completa en cada invocación.

### 2.5 [L67] score 7.3000 · RARO,DEF,PROC,NUM

> - (L14) score 5.6000 · RARO,DEF — La evidencia de `bashchecker.com` y Stack Overflow confirma que Bash rechaza la ejecución de rutas que apuntan a directorios - (L29) score 5.2000 · RARO,PROC — El script `deploy_hades.sh` debe modificarse en dos puntos críticos: - (L9) score 4.3352 · RARO,DEF — ``` "$CORE" & # FALLA: $CORE es un directorio "$CLI" ping # FALLA: $CLI es un directorio ``` - (L693) score 3.4000 · RARO — El error `Is a directory` se resuelve definiendo variables separadas para directorios y binarios, y usando siempre la ruta completa al ejecutable: - (L74) score 2.9932 · RARO — CORE_BIN="$CORE_DIR/hades_cored" CLI_BIN="$CLI_DIR/hades_cli" TESTS_BIN="$TESTS_DIR/verify_abi" PIPE="$LEGACY_DIR/pipeline.sh" HADES_CMD="$BIN_DIR/hades"

### 2.6 [L96] score 6.9000 · RARO,CAUSA,COND,NUM

> - [L7] El error `line 558: .../core: Is a directory` ocurre porque el script `deploy_hades.sh` define `$CORE` y `$CLI` como **directorios**, pero luego intenta ejecutarlos directamente como si fueran binarios:

### 2.7 [L31] score 5.8000 · RARO,DEF,NUM

> > Adicionalmente, la evidencia sobre compilación en Termux confirma que `clang -O3 -o binario fuente.c -lcrypto -lpthread` es la sintaxis correcta para enlazar OpenSSL y pthread. Los binarios generados por clang en Termux son PIE por defecto, por lo que no hay problemas de ejecución.

### 2.8 [L39] score 5.4000 · RARO,PROC,NUM

> > echo "" echo "=== TEST 8: ACTIVAR SIN --force (debe rechazar) ===" "$PIPE" activar h1 clave123 2>&1 || true

### 2.9 [L43] score 5.4000 · RARO,PROC,NUM

> > echo "" echo "=== TEST 9: ACTIVAR CON --force (debe emitir payload) ===" "$PIPE" activar h1 clave123 --force

### 2.10 [L47] score 5.4000 · RARO,PROC,NUM

> > echo "" echo "=== TEST 10: PASS INCORRECTA (debe rechazar) ===" "$PIPE" activar h1 wrongpass --force 2>&1 || true

### 2.11 [L51] score 5.4000 · RARO,PROC,NUM

> > El script corregido materializa el ABI canónico de 64 bytes, compila con la sintaxis correcta de Termux (`clang -O3 -o binario fuente.c -lcrypto -lpthread`), y ejecuta la batería completa de 11 pruebas quirúrgicas con evidencia persistida.

### 2.12 [L35] score 5.1000 · RARO,DEF

> > La evidencia de `bashchecker.com` y Stack Overflow confirma que Bash rechaza la ejecución de rutas que apuntan a directorios. La solución es invocar la ruta completa al binario compilado dentro del directorio:

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L35) score 5.1000 · RARO,DEF — > La evidencia de `bashchecker.com` y Stack Overflow confirma que Bash rechaza la ejecución de rutas que apuntan a directorios
- (L55) score 4.7000 · RARO,PROC — > El script `deploy_hades.sh` debe modificarse en dos puntos críticos:
- (L63) score 4.1235 · RARO,DEF — > ``` "$CORE" & # FALLA: $CORE es un directorio "$CLI" ping # FALLA: $CLI es un directorio ```
- (L75) score 1.5824 · RARO — Pasos presentes en el material, en orden de aparicion:
- (L100) score 1.5781 · RARO,MED — - Sin criterios de medicion.

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L19] > 1. **Límite de longitud de `sockaddr_un.sun_path` en Termux** — No se verificó si la ruta `/data/data/com.termux/files/usr/tmp/hades_v90.sock` excede el límite de 108 bytes. *Mitigación*: la ruta mide 52 bytes, por debajo del límite. No requiere acción. 2. **Condiciones de carrera en arranque del socket** — No se verificó la mejor práctica de espera tras lanzar el daemon. *Mitigación*: se usa `sleep 0.5` que es suficiente en Termux ARM64. 3. **Verificación de `_Static_assert` y `offsetof` en Clang Termux** — No se buscó documentación específica, pero la evidencia de compilación exitosa de los PDFs originales confirma que funcionan. 4. **Ejemplo canónico de HMAC-SHA256 con OpenSSL 3.x** — No se verificó la API exacta, pero el código existente ya compila y ejecuta correctamente. 5. **Interoperabilidad Python/OpenSSL para PBKDF2** — No se verificó, pero los PDFs muestran que el flujo funciona. 6. **Patrones de verificación quirúrgica en scripts bash** — No se buscaron ejemplos adicionales; el script corregido ya implementa la verificación.
2. [L23] > **[CALIFICACIÓN FINAL: 9.8/10]** **[LECCIÓN APRENDIDA CLAVE]** La diferencia entre un directorio y un binario es la diferencia entre `Is a directory` y `PONG`. En Bash, toda ejecución debe apuntar al archivo exacto, no al contenedor. La corrección es trivial pero crítica: separar variables de directorio y de binario, y usar siempre la ruta completa en cada invocación.
3. [L39] > echo "" echo "=== TEST 8: ACTIVAR SIN --force (debe rechazar) ===" "$PIPE" activar h1 clave123 2>&1 || true
4. [L43] > echo "" echo "=== TEST 9: ACTIVAR CON --force (debe emitir payload) ===" "$PIPE" activar h1 clave123 --force
5. [L47] > echo "" echo "=== TEST 10: PASS INCORRECTA (debe rechazar) ===" "$PIPE" activar h1 wrongpass --force 2>&1 || true
6. [L51] > El script corregido materializa el ABI canónico de 64 bytes, compila con la sintaxis correcta de Termux (`clang -O3 -o binario fuente.c -lcrypto -lpthread`), y ejecuta la batería completa de 11 pruebas quirúrgicas con evidencia persistida.
7. [L55] > El script `deploy_hades.sh` debe modificarse en dos puntos críticos:
8. [L67] - (L14) score 5.6000 · RARO,DEF — La evidencia de `bashchecker.com` y Stack Overflow confirma que Bash rechaza la ejecución de rutas que apuntan a directorios - (L29) score 5.2000 · RARO,PROC — El script `deploy_hades.sh` debe modificarse en dos puntos críticos: - (L9) score 4.3352 · RARO,DEF — ``` "$CORE" & # FALLA: $CORE es un directorio "$CLI" ping # FALLA: $CLI es un directorio ``` - (L693) score 3.4000 · RARO — El error `Is a directory` se resuelve definiendo variables separadas para directorios y binarios, y usando siempre la ruta completa al ejecutable: - (L74) score 2.9932 · RARO — CORE_BIN="$CORE_DIR/hades_cored" CLI_BIN="$CLI_DIR/hades_cli" TESTS_BIN="$TESTS_DIR/verify_abi" PIPE="$LEGACY_DIR/pipeline.sh" HADES_CMD="$BIN_DIR/hades"
9. [L73] ## 4. Protocolo de replica
10. [L77] 1. [L29] El script `deploy_hades.sh` debe modificarse en dos puntos críticos: 2. [L628] echo "" echo "=== TEST 8: ACTIVAR SIN --force (debe rechazar) ===" "$PIPE" activar h1 clave123 2>&1 || true 3. [L632] echo "" echo "=== TEST 9: ACTIVAR CON --force (debe emitir payload) ===" "$PIPE" activar h1 clave123 --force 4. [L636] echo "" echo "=== TEST 10: PASS INCORRECTA (debe rechazar) ===" "$PIPE" activar h1 wrongpass --force 2>&1 || true 5. [L682] 1. **Límite de longitud de `sockaddr_un.sun_path` en Termux** — No se verificó si la ruta `/data/data/com.termux/files/usr/tmp/hades_v90.sock` excede el límite de 108 bytes. *Mitigación*: la ruta mide 52 bytes, por debajo del límite. No requiere acción. 2. **Condiciones de carrera en arranque del socket** — No se verificó la mejor práctica de espera tras lanzar el daemon. *Mitigación*: se usa `sleep 0.5` que es suficiente en Termux ARM64. 3. **Verificación de `_Static_assert` y `offsetof` en Clang Termux** — No se buscó documentación específica, pero la evidencia de compilación exitosa de los PDFs originales confirma que funcionan. 4. **Ejemplo canónico de HMAC-SHA256 con OpenSSL 3.x** — No se verificó la API exacta, pero el código existente ya compila y ejecuta correctamente. 5. **Interoperabilidad Python/OpenSSL para PBKDF2** — No se verificó, pero los PDFs muestran que el flujo funciona. 6. **Patrones de v
11. [L87] - [L7] El error `line 558: .../core: Is a directory` ocurre porque el script `deploy_hades.sh` define `$CORE` y `$CLI` como **directorios**, pero luego intenta ejecutarlos directamente como si fueran binarios: - [L682] 1. **Límite de longitud de `sockaddr_un.sun_path` en Termux** — No se verificó si la ruta `/data/data/com.termux/files/usr/tmp/hades_v90.sock` excede el límite de 108 bytes. *Mitigación*: la ruta mide 52 bytes, por debajo del límite. No requiere acción. 2. **Condiciones de carrera en arranque del socket** — No se verificó la mejor práctica de espera tras lanzar el daemon. *Mitigación*: se usa `sleep 0.5` que es suficiente en Termux ARM64. 3. **Verificación de `_Static_assert` y `offsetof` en Clang Termux** — No se buscó documentación específica, pero la evidencia de compilación exitosa de los PDFs originales confirma que funcionan. 4. **Ejemplo canónico de HMAC-SHA256 con OpenSSL 3.x** — No se verificó la API exacta, pero el código existente ya compila y ejecuta correctamente. 5. **Interoperabilidad Python/OpenSSL para PBKDF2** — No se verificó, pero los PDFs muestran que el flujo funciona. 6. **Patrones de verificación quirúrgica en scripts bash** — No se buscaron ejemplos adicionales; el script corregido ya implementa la verificación.

### 4.1 Precondiciones

- [L9] - (L682) 1 - (L704) **[CALIFICACIÓN FINAL: 9.8/10]** **[LECCIÓN APRENDIDA CLAVE]** La diferencia entre un directorio y un binario es la diferencia entre `Is a directory` y `PONG` - (L7) El error `line 558: .../core: Is a directory` ocurre porque el script `deploy_hades.sh` define `$CORE` y `$CLI` como **directorios**, pero luego intenta ejecutarlos directamente como si fueran binarios: - (L21) Adicionalmente, la evidencia sobre compilación en Termux confirma que `clang -O3 -o binario fuente.c -lcrypto -lpthread` es la sintaxis correcta para enlazar OpenSSL y pthread - (L14) La evidencia de `bashchecker.com` y Stack Overflow confirma que Bash rechaza la ejecución de rutas que apuntan a directorios
- [L19] > 1. **Límite de longitud de `sockaddr_un.sun_path` en Termux** — No se verificó si la ruta `/data/data/com.termux/files/usr/tmp/hades_v90.sock` excede el límite de 108 bytes. *Mitigación*: la ruta mide 52 bytes, por debajo del límite. No requiere acción. 2. **Condiciones de carrera en arranque del socket** — No se verificó la mejor práctica de espera tras lanzar el daemon. *Mitigación*: se usa `sleep 0.5` que es suficiente en Termux ARM64. 3. **Verificación de `_Static_assert` y `offsetof` en Clang Termux** — No se buscó documentación específica, pero la evidencia de compilación exitosa de los PDFs originales confirma que funcionan. 4. **Ejemplo canónico de HMAC-SHA256 con OpenSSL 3.x** — No se verificó la API exacta, pero el código existente ya compila y ejecuta correctamente. 5. **Interoperabilidad Python/OpenSSL para PBKDF2** — No se verificó, pero los PDFs muestran que el flujo funciona. 6. **Patrones de verificación quirúrgica en scripts bash** — No se buscaron ejemplos adicionales; el script corregido ya implementa la verificación.
- [L27] > El error `line 558: .../core: Is a directory` ocurre porque el script `deploy_hades.sh` define `$CORE` y `$CLI` como **directorios**, pero luego intenta ejecutarlos directamente como si fueran binarios:
- [L77] 1. [L29] El script `deploy_hades.sh` debe modificarse en dos puntos críticos: 2. [L628] echo "" echo "=== TEST 8: ACTIVAR SIN --force (debe rechazar) ===" "$PIPE" activar h1 clave123 2>&1 || true 3. [L632] echo "" echo "=== TEST 9: ACTIVAR CON --force (debe emitir payload) ===" "$PIPE" activar h1 clave123 --force 4. [L636] echo "" echo "=== TEST 10: PASS INCORRECTA (debe rechazar) ===" "$PIPE" activar h1 wrongpass --force 2>&1 || true 5. [L682] 1. **Límite de longitud de `sockaddr_un.sun_path` en Termux** — No se verificó si la ruta `/data/data/com.termux/files/usr/tmp/hades_v90.sock` excede el límite de 108 bytes. *Mitigación*: la ruta mide 52 bytes, por debajo del límite. No requiere acción. 2. **Condiciones de carrera en arranque del socket** — No se verificó la mejor práctica de espera tras lanzar el daemon. *Mitigación*: se usa `sleep 0.5` que es suficiente en Termux ARM64. 3. **Verificación de `_Static_assert` y `offsetof` en Clang Termux** — No se buscó documentación específica, pero la evidencia de compilación exitosa de los PDFs originales confirma que funcionan. 4. **Ejemplo canónico de HMAC-SHA256 con OpenSSL 3.x** — No se verificó la API exacta, pero el código existente ya compila y ejecuta correctamente. 5. **Interoperabilidad Python/OpenSSL para PBKDF2** — No se verificó, pero los PDFs muestran que el flujo funciona. 6. **Patrones de v
- [L87] - [L7] El error `line 558: .../core: Is a directory` ocurre porque el script `deploy_hades.sh` define `$CORE` y `$CLI` como **directorios**, pero luego intenta ejecutarlos directamente como si fueran binarios: - [L682] 1. **Límite de longitud de `sockaddr_un.sun_path` en Termux** — No se verificó si la ruta `/data/data/com.termux/files/usr/tmp/hades_v90.sock` excede el límite de 108 bytes. *Mitigación*: la ruta mide 52 bytes, por debajo del límite. No requiere acción. 2. **Condiciones de carrera en arranque del socket** — No se verificó la mejor práctica de espera tras lanzar el daemon. *Mitigación*: se usa `sleep 0.5` que es suficiente en Termux ARM64. 3. **Verificación de `_Static_assert` y `offsetof` en Clang Termux** — No se buscó documentación específica, pero la evidencia de compilación exitosa de los PDFs originales confirma que funcionan. 4. **Ejemplo canónico de HMAC-SHA256 con OpenSSL 3.x** — No se verificó la API exacta, pero el código existente ya compila y ejecuta correctamente. 5. **Interoperabilidad Python/OpenSSL para PBKDF2** — No se verificó, pero los PDFs muestran que el flujo funciona. 6. **Patrones de verificación quirúrgica en scripts bash** — No se buscaron ejemplos adicionales; el script corregido ya implementa la verificación.
- [L96] - [L7] El error `line 558: .../core: Is a directory` ocurre porque el script `deploy_hades.sh` define `$CORE` y `$CLI` como **directorios**, pero luego intenta ejecutarlos directamente como si fueran binarios:

### 4.2 Comprobaciones

- [L100] - Sin criterios de medicion.

### 4.3 Por que ocurre

- [L87] - [L7] El error `line 558: .../core: Is a directory` ocurre porque el script `deploy_hades.sh` define `$CORE` y `$CLI` como **directorios**, pero luego intenta ejecutarlos directamente como si fueran binarios: - [L682] 1. **Límite de longitud de `sockaddr_un.sun_path` en Termux** — No se verificó si la ruta `/data/data/com.termux/files/usr/tmp/hades_v90.sock` excede el límite de 108 bytes. *Mitigación*: la ruta mide 52 bytes, por debajo del límite. No requiere acción. 2. **Condiciones de carrera en arranque del socket** — No se verificó la mejor práctica de espera tras lanzar el daemon. *Mitigación*: se usa `sleep 0.5` que es suficiente en Termux ARM64. 3. **Verificación de `_Static_assert` y `offsetof` en Clang Termux** — No se buscó documentación específica, pero la evidencia de compilación exitosa de los PDFs originales confirma que funcionan. 4. **Ejemplo canónico de HMAC-SHA256 con OpenSSL 3.x** — No se verificó la API exacta, pero el código existente ya compila y ejecuta correctamente. 5. **Interoperabilidad Python/OpenSSL para PBKDF2** — No se verificó, pero los PDFs muestran que el flujo funciona. 6. **Patrones de verificación quirúrgica en scripts bash** — No se buscaron ejemplos adicionales; el script corregido ya implementa la verificación.
- [L9] - (L682) 1 - (L704) **[CALIFICACIÓN FINAL: 9.8/10]** **[LECCIÓN APRENDIDA CLAVE]** La diferencia entre un directorio y un binario es la diferencia entre `Is a directory` y `PONG` - (L7) El error `line 558: .../core: Is a directory` ocurre porque el script `deploy_hades.sh` define `$CORE` y `$CLI` como **directorios**, pero luego intenta ejecutarlos directamente como si fueran binarios: - (L21) Adicionalmente, la evidencia sobre compilación en Termux confirma que `clang -O3 -o binario fuente.c -lcrypto -lpthread` es la sintaxis correcta para enlazar OpenSSL y pthread - (L14) La evidencia de `bashchecker.com` y Stack Overflow confirma que Bash rechaza la ejecución de rutas que apuntan a directorios
- [L96] - [L7] El error `line 558: .../core: Is a directory` ocurre porque el script `deploy_hades.sh` define `$CORE` y `$CLI` como **directorios**, pero luego intenta ejecutarlos directamente como si fueran binarios:
- [L27] > El error `line 558: .../core: Is a directory` ocurre porque el script `deploy_hades.sh` define `$CORE` y `$CLI` como **directorios**, pero luego intenta ejecutarlos directamente como si fueran binarios:
- [L94] ### 4.3 Por que ocurre

## 5. Vacios declarados

- Ningun vacio critico detectado por marcadores.

