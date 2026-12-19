# docs/.apex/cache/0310eb98b380153b99228eba8fd1290b0afbcde142c7447d4e0f83ebbe7cc350.txt

- Unidades analizadas: 93
- Bytes: 22946 · SHA256: `0310eb98b380153b99228eba8fd1290b0afbcde142c7447d4e0f83ebbe7cc350`
- Score maximo: 9.6000 · PROC=7 COND=2 MED=0 CAUSA=1

## 1. Sintesis extractiva

- (L682) 1
- (L704) **[CALIFICACIÓN FINAL: 9.8/10]** **[LECCIÓN APRENDIDA CLAVE]** La diferencia entre un directorio y un binario es la diferencia entre `Is a directory` y `PONG`
- (L7) El error `line 558: .../core: Is a directory` ocurre porque el script `deploy_hades.sh` define `$CORE` y `$CLI` como **directorios**, pero luego intenta ejecutarlos directamente como si fueran binarios:
- (L21) Adicionalmente, la evidencia sobre compilación en Termux confirma que `clang -O3 -o binario fuente.c -lcrypto -lpthread` es la sintaxis correcta para enlazar OpenSSL y pthread
- (L14) La evidencia de `bashchecker.com` y Stack Overflow confirma que Bash rechaza la ejecución de rutas que apuntan a directorios

## 2. Nucleos rankeados

### 2.1 [L682] score 9.6000 · RARO,DEF,PROC,COND,NUM,ESTRUCT

> 1. **Límite de longitud de `sockaddr_un.sun_path` en Termux** — No se verificó si la ruta `/data/data/com.termux/files/usr/tmp/hades_v90.sock` excede el límite de 108 bytes. *Mitigación*: la ruta mide 52 bytes, por debajo del límite. No requiere acción. 2. **Condiciones de carrera en arranque del socket** — No se verificó la mejor práctica de espera tras lanzar el daemon. *Mitigación*: se usa `sleep 0.5` que es suficiente en Termux ARM64. 3. **Verificación de `_Static_assert` y `offsetof` en Clang Termux** — No se buscó documentación específica, pero la evidencia de compilación exitosa de los PDFs originales confirma que funcionan. 4. **Ejemplo canónico de HMAC-SHA256 con OpenSSL 3.x** — No se verificó la API exacta, pero el código existente ya compila y ejecuta correctamente. 5. **Interoperabilidad Python/OpenSSL para PBKDF2** — No se verificó, pero los PDFs muestran que el flujo funciona. 6. **Patrones de verificación quirúrgica en scripts bash** — No se buscaron ejemplos adicionales; el script corregido ya implementa la verificación.

### 2.2 [L704] score 7.5000 · RARO,DEF,PROC,NUM

> **[CALIFICACIÓN FINAL: 9.8/10]** **[LECCIÓN APRENDIDA CLAVE]** La diferencia entre un directorio y un binario es la diferencia entre `Is a directory` y `PONG`. En Bash, toda ejecución debe apuntar al archivo exacto, no al contenedor. La corrección es trivial pero crítica: separar variables de directorio y de binario, y usar siempre la ruta completa en cada invocación.

### 2.3 [L7] score 7.2000 · RARO,CAUSA,COND,NUM

> El error `line 558: .../core: Is a directory` ocurre porque el script `deploy_hades.sh` define `$CORE` y `$CLI` como **directorios**, pero luego intenta ejecutarlos directamente como si fueran binarios:

### 2.4 [L21] score 6.3000 · RARO,DEF,NUM

> Adicionalmente, la evidencia sobre compilación en Termux confirma que `clang -O3 -o binario fuente.c -lcrypto -lpthread` es la sintaxis correcta para enlazar OpenSSL y pthread. Los binarios generados por clang en Termux son PIE por defecto, por lo que no hay problemas de ejecución.

### 2.5 [L14] score 5.6000 · RARO,DEF

> La evidencia de `bashchecker.com` y Stack Overflow confirma que Bash rechaza la ejecución de rutas que apuntan a directorios. La solución es invocar la ruta completa al binario compilado dentro del directorio:

### 2.6 [L628] score 5.6000 · RARO,PROC,NUM

> echo "" echo "=== TEST 8: ACTIVAR SIN --force (debe rechazar) ===" "$PIPE" activar h1 clave123 2>&1 || true

### 2.7 [L632] score 5.6000 · RARO,PROC,NUM

> echo "" echo "=== TEST 9: ACTIVAR CON --force (debe emitir payload) ===" "$PIPE" activar h1 clave123 --force

### 2.8 [L636] score 5.6000 · RARO,PROC,NUM

> echo "" echo "=== TEST 10: PASS INCORRECTA (debe rechazar) ===" "$PIPE" activar h1 wrongpass --force 2>&1 || true

### 2.9 [L702] score 5.6000 · RARO,PROC,NUM

> El script corregido materializa el ABI canónico de 64 bytes, compila con la sintaxis correcta de Termux (`clang -O3 -o binario fuente.c -lcrypto -lpthread`), y ejecuta la batería completa de 11 pruebas quirúrgicas con evidencia persistida.

### 2.10 [L29] score 5.2000 · RARO,PROC

> El script `deploy_hades.sh` debe modificarse en dos puntos críticos:

### 2.11 [L9] score 4.6235 · RARO,DEF

> ``` "$CORE" & # FALLA: $CORE es un directorio "$CLI" ping # FALLA: $CLI es un directorio ```

### 2.12 [L83] score 4.4000 · RARO,NUM

> echo "[1/10] Instalando dependencias..." pkg update -y >/dev/null 2>&1 || true pkg install -y clang openssl sqlite tor curl python3 coreutils util-linux findutils >/dev/null 2>&1 || true

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L14) score 5.6000 · RARO,DEF — La evidencia de `bashchecker.com` y Stack Overflow confirma que Bash rechaza la ejecución de rutas que apuntan a directorios
- (L29) score 5.2000 · RARO,PROC — El script `deploy_hades.sh` debe modificarse en dos puntos críticos:
- (L9) score 4.6235 · RARO,DEF — ``` "$CORE" & # FALLA: $CORE es un directorio "$CLI" ping # FALLA: $CLI es un directorio ```
- (L693) score 3.4000 · RARO — El error `Is a directory` se resuelve definiendo variables separadas para directorios y binarios, y usando siempre la ruta completa al ejecutable:
- (L267) score 3.2000 · RARO — signal(SIGINT, sig_handler); signal(SIGTERM, sig_handler);

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L29] El script `deploy_hades.sh` debe modificarse en dos puntos críticos:
2. [L628] echo "" echo "=== TEST 8: ACTIVAR SIN --force (debe rechazar) ===" "$PIPE" activar h1 clave123 2>&1 || true
3. [L632] echo "" echo "=== TEST 9: ACTIVAR CON --force (debe emitir payload) ===" "$PIPE" activar h1 clave123 --force
4. [L636] echo "" echo "=== TEST 10: PASS INCORRECTA (debe rechazar) ===" "$PIPE" activar h1 wrongpass --force 2>&1 || true
5. [L682] 1. **Límite de longitud de `sockaddr_un.sun_path` en Termux** — No se verificó si la ruta `/data/data/com.termux/files/usr/tmp/hades_v90.sock` excede el límite de 108 bytes. *Mitigación*: la ruta mide 52 bytes, por debajo del límite. No requiere acción. 2. **Condiciones de carrera en arranque del socket** — No se verificó la mejor práctica de espera tras lanzar el daemon. *Mitigación*: se usa `sleep 0.5` que es suficiente en Termux ARM64. 3. **Verificación de `_Static_assert` y `offsetof` en Clang Termux** — No se buscó documentación específica, pero la evidencia de compilación exitosa de los PDFs originales confirma que funcionan. 4. **Ejemplo canónico de HMAC-SHA256 con OpenSSL 3.x** — No se verificó la API exacta, pero el código existente ya compila y ejecuta correctamente. 5. **Interoperabilidad Python/OpenSSL para PBKDF2** — No se verificó, pero los PDFs muestran que el flujo funciona. 6. **Patrones de verificación quirúrgica en scripts bash** — No se buscaron ejemplos adicionales; el script corregido ya implementa la verificación.
6. [L702] El script corregido materializa el ABI canónico de 64 bytes, compila con la sintaxis correcta de Termux (`clang -O3 -o binario fuente.c -lcrypto -lpthread`), y ejecuta la batería completa de 11 pruebas quirúrgicas con evidencia persistida.
7. [L704] **[CALIFICACIÓN FINAL: 9.8/10]** **[LECCIÓN APRENDIDA CLAVE]** La diferencia entre un directorio y un binario es la diferencia entre `Is a directory` y `PONG`. En Bash, toda ejecución debe apuntar al archivo exacto, no al contenedor. La corrección es trivial pero crítica: separar variables de directorio y de binario, y usar siempre la ruta completa en cada invocación.

### 4.1 Precondiciones

- [L7] El error `line 558: .../core: Is a directory` ocurre porque el script `deploy_hades.sh` define `$CORE` y `$CLI` como **directorios**, pero luego intenta ejecutarlos directamente como si fueran binarios:
- [L682] 1. **Límite de longitud de `sockaddr_un.sun_path` en Termux** — No se verificó si la ruta `/data/data/com.termux/files/usr/tmp/hades_v90.sock` excede el límite de 108 bytes. *Mitigación*: la ruta mide 52 bytes, por debajo del límite. No requiere acción. 2. **Condiciones de carrera en arranque del socket** — No se verificó la mejor práctica de espera tras lanzar el daemon. *Mitigación*: se usa `sleep 0.5` que es suficiente en Termux ARM64. 3. **Verificación de `_Static_assert` y `offsetof` en Clang Termux** — No se buscó documentación específica, pero la evidencia de compilación exitosa de los PDFs originales confirma que funcionan. 4. **Ejemplo canónico de HMAC-SHA256 con OpenSSL 3.x** — No se verificó la API exacta, pero el código existente ya compila y ejecuta correctamente. 5. **Interoperabilidad Python/OpenSSL para PBKDF2** — No se verificó, pero los PDFs muestran que el flujo funciona. 6. **Patrones de verificación quirúrgica en scripts bash** — No se buscaron ejemplos adicionales; el script corregido ya implementa la verificación.

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

- [L7] El error `line 558: .../core: Is a directory` ocurre porque el script `deploy_hades.sh` define `$CORE` y `$CLI` como **directorios**, pero luego intenta ejecutarlos directamente como si fueran binarios:

## 5. Vacios declarados

- Sin criterios de medicion.

