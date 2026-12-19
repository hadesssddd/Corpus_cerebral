# docs/.apex/cache/c3945aa9b65ba76f3c1780fd9eff9fa6407910182fbe121beca04189b5dec708.txt

- Unidades analizadas: 183
- Bytes: 30072 · SHA256: `c3945aa9b65ba76f3c1780fd9eff9fa6407910182fbe121beca04189b5dec708`
- Score maximo: 8.8000 · PROC=15 COND=24 MED=0 CAUSA=2

## 1. Sintesis extractiva

- (L717) | # ↕▾ | Punto ↕▾ | Por qué es correcto ↕▾ | |---|---|---| | −A | Token en path `/k/<token>/` | Recursos relativos heredan prefijo
- (L3) > **Verificación de contexto.** Los artefactos analizados son para **PlayStation 4** > (no PS3), **firmware 14.02** (parche silencioso de seguridad, nov-2026)
- (L14) > **Dependencia de coreutils GNU.** Los arreglos **#8** y **#9** usan `stat -c` y > `realpath -m`, disponibles en **GNU coreutils** (`pkg install -y coreutils`)
- (L27) | # | Gravedad | Archivo | Fallo | Estado | |----|----------|--------------------|-----------------------------------------------------------------------|------------| | 1 | 🔴 | `ps4jb-1402.sh` | Verificación GPG con prefijo de fingerpr
- (L86) # con clave prefijo de otra → debe fallar echo "[GNUPG:] VALIDSIG ABCDEF0123" \ | grep -qE "^\[GNUPG:\] VALIDSIG ABC([[:space:]]|$)" \ && echo "BYPASS (fallo)" || echo "bloqueado (correcto)" ```

## 2. Nucleos rankeados

### 2.1 [L717] score 8.8000 · RARO,DEF,CAUSA,COND,NUM

> | # ↕▾ | Punto ↕▾ | Por qué es correcto ↕▾ | |---|---|---| | −A | Token en path `/k/<token>/` | Recursos relativos heredan prefijo. Sin cookie, sin SameSite. | | −B | Sin `Set-Cookie` en 401/403 | El token no se filtra en peticiones no autenticadas. | | −C | `translate_path` lanza `PermissionError` → 403 | No crashea la stdlib, devuelve 403 real. | | −D | `BrokenPipeError` / `ConnectionResetError` capturados | Log limpio cuando el PS4 corta la conexión. | | −E | `ERRLOG` captura stderr del hijo | El `die` muestra el error real (`bind_failed: ...`). | | −F | Lockfile con `stat -c %u` | No sobrescribe locks de otro UID. | | −G | `--prolapse-sha256-transporte` obligatorio con `--prolapse-tar` | Evita servir tarball sin verificar transporte. | | −H | `case "$MODE"` con rama `*)` | Detecta `MODE` inválido. | | −I | `reject_dangerous_entries` con symlinks y setuid | Correcto en intención (fallo #8 es solo portabilidad). | | −J | `--no-same-owner --no-same-permissions` en `tar` | Rechaza ownership y permisos peligrosos del tarball. | | −K | `set +e; wait; rc=$?; set -e; exit $rc` | Propaga el código real (Ctrl-C → 130, TERM → 143). | ⚙

### 2.2 [L3] score 8.0000 · RARO,DEF,CAUSA,NUM

> > **Verificación de contexto.** Los artefactos analizados son para **PlayStation 4** > (no PS3), **firmware 14.02** (parche silencioso de seguridad, nov-2026). El árbol > público Prolapse/afterglow (`aladin2l/ps41400@111ed37`) está calibrado **solo para > 14.00**: `hen.bin` parchea `sceSblPfsSetKeys` en `0x00627270` (kernel 14.00); > `patchset.bin` corresponde al build 14.00. **Por diseño**, `ps4jb-1402.sh` **no > sirve la cadena 14.00 sobre 14.02** (congelaría la app por offsets desalineados). > El artefacto sirve para: (a) diagnóstico honesto en 14.02, (b) servir un port > Prolapse 14.02 aportado por el usuario con hash verificado, (c) servir > `application.zip` de BD-JB con hash verificado. **No** promete persistencia, PSN, > downgrade ni actualización de firmware, porque el artefacto no los ofrece.

### 2.3 [L14] score 7.4000 · RARO,DEF,COND,NUM

> > **Dependencia de coreutils GNU.** Los arreglos **#8** y **#9** usan `stat -c` y > `realpath -m`, disponibles en **GNU coreutils** (`pkg install -y coreutils`). > **No** son portables a BusyBox: si el usuario tiene `busybox` en el `PATH` y este > intercepta `stat`/`realpath`, los checks pueden fallar silenciosamente o de > forma ruidosa. El script **ya exige** `coreutils` (línea > `command -v sha256sum >/dev/null || die ...`), así que en Termux estándar es > seguro. Si se necesita portabilidad total a BusyBox, los fallbacks basados en > `python3` están anotados al final de cada arreglo.

### 2.4 [L27] score 7.0000 · RARO,PROC,COND,NUM

> | # | Gravedad | Archivo | Fallo | Estado | |----|----------|--------------------|-----------------------------------------------------------------------|------------| | 1 | 🔴 | `ps4jb-1402.sh` | Verificación GPG con prefijo de fingerprint (bypass) | pendiente | | 2 | 🔴 | `ps4jb-1402.sh` | Manifiesto con `IFS=' '` y `read -r` pierde nombres con espacios | pendiente | | 3 | 🔴 | `ps4jb-1402.sh` | `--bdjb-sha256` sin `--bdjb` se ignora silenciosamente | pendiente | | 4 | 🔴 | `tests.sh` | T2f "traversal" acepta 404 como válido | pendiente | | 5 | 🔴 | `tests.sh` | T2g `ln -s ... \|\| true` oculta fallo de symlink | pendiente | | 6 | 🔴 | `tests.sh` | T3 "bind fallido" no prueba bind: el script auto-shifta | pendiente | | 7 | 🔴 | `tests.sh` | `CLEANUP_PIDS=("${CLEANUP_PIDS[@]/$PID}")` deja string vacío | pendiente | | 8 | 🟠 | `ps4jb-1402.sh` | `find -perm /4000` no portable a BusyBox (`stat -c` documentado) | pendiente | | 9 | 🟠 | `ps4jb-1402.sh` | `rm -rf "$SRC"` no normaliza symlinks (`realpath -m` documentado) | pendiente | | 10 | 🟠 | `ps4jb-1402.sh` | `tar` sin check de path traversal post-extracción (**subshell del pipe**) | pendiente | | 11 | 🟠 | `ps4jb-1402.sh` | `gpg --verify` no distingue "sin firma" de "firma inválida" (**stdout, no stderr**) | pendiente | | 12 | 🟠 | `tests.sh` | `grep -oP` no portable a BusyBox | pendiente | | 13 | �

### 2.5 [L86] score 6.9000 · RARO,PROC,NUM,ESTRUCT

> # con clave prefijo de otra → debe fallar echo "[GNUPG:] VALIDSIG ABCDEF0123" \ | grep -qE "^\[GNUPG:\] VALIDSIG ABC([[:space:]]|$)" \ && echo "BYPASS (fallo)" || echo "bloqueado (correcto)" ```

### 2.6 [L161] score 6.9000 · RARO,DEF,COND,NUM

> **Síntoma:** `if [[ "$CODE_TRAVERSAL" == "403" || "$CODE_TRAVERSAL" == "404" ]]` da falso PASS cuando el override `translate_path` no disparó (el 404 significa que la ruta no existe, no que se bloqueó).

### 2.7 [L354] score 6.9000 · RARO,DEF,COND,NUM

> **Síntoma:** Si `~/.ps4jb-1402/src` es un symlink a `/sdcard`, `rm -rf "$SRC"` borra el contenido del target, no el symlink.

### 2.8 [L674] score 6.9000 · RARO,DEF,COND,NUM

> **Síntoma:** `--max-filesize 524288000` (500 MB) es arbitrario. Si se excede, `sha256sum` falla con "corrupto" sin decir "tamaño excedido".

### 2.9 [L790] score 6.6000 · RARO,PROC,NUM,ESTRUCT

> # #6 T3 auto-shift bash tests.sh 2>&1 | grep 'T3' # debe decir PASS en T3a/T3b

### 2.10 [L797] score 6.6000 · RARO,PROC,NUM,ESTRUCT

> # #10 path traversal (verificar que die REALMENTE aborta) mkdir -p /tmp/evil_build && echo x > /tmp/evil_build/f (cd /tmp && tar -czf /tmp/evil.tgz --transform 's|^evil_build|../../evil|' evil_build) bash ps4jb-1402.sh --dir /tmp/x --port 8902 --prolapse-tar /tmp/evil.tgz \ --prolapse-sha256-transporte "$(sha256sum /tmp/evil.tgz | cut -d' ' -f1)" # debe terminar con die "path traversal", NO seguir echo "rc=$?" # != 0

### 2.11 [L787] score 6.2000 · RARO,COND,NUM,ESTRUCT

> # #3 bdjb huérfano bash ps4jb-1402.sh --bdjb-sha256 0000... 2>&1 | grep -q 'requiere --bdjb' && echo OK

### 2.12 [L824] score 6.2000 · RARO,COND,NUM,ESTRUCT

> 1. `bash tests.sh` devuelve `FAIL: 0`. 2. Cada uno de los **7 arreglos prioritarios** (#1, #3, #4, #6, #7, #10, #11) tiene su test que **falla si el arreglo se revierte**. 3. La sección "lo que ya está bien" no ha sido tocada. 4. El documento no promete persistencia, PSN, downgrade ni actualización de firmware. 5. El flujo en 14.02 con `--prolapse-tar` de un port real (con manifiesto firmado) entrega `200` en `index.html` y `401` sin token. 6. Los checks #10 (path traversal) y #11 (gpg) **abortan el script principal**, no solo un subshell o un grep sobre el stream equivocado.

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L770) score 5.3000 · RARO,DEF — Cada arreglo del documento es verificable con un comando concreto:
- (L566) score 4.7000 · RARO,PROC — **Síntoma:** `grep -qi 'allow-unsigned-bdjb'` matchea el mensaje, pero no verifica que el die sea por el sha ausente.
- (L557) score 4.3000 · RARO,COND — **Criterio de aceptación:** el test solo pasa si el mensaje incluye `manifiesto:index.html` y `esperado`.
- (L609) score 4.3000 · RARO,COND — **Síntoma:** Si el usuario aporta `--prolapse-manifest` pero **no** `--prolapse-gpg-key`, el banner dice `Origen: manifiesto verificado`, sin aclarar que no hay firma.
- (L822) score 3.3000 · RARO,COND — El artefacto se considera **cerrado** cuando:

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L27] | # | Gravedad | Archivo | Fallo | Estado | |----|----------|--------------------|-----------------------------------------------------------------------|------------| | 1 | 🔴 | `ps4jb-1402.sh` | Verificación GPG con prefijo de fingerprint (bypass) | pendiente | | 2 | 🔴 | `ps4jb-1402.sh` | Manifiesto con `IFS=' '` y `read -r` pierde nombres con espacios | pendiente | | 3 | 🔴 | `ps4jb-1402.sh` | `--bdjb-sha256` sin `--bdjb` se ignora silenciosamente | pendiente | | 4 | 🔴 | `tests.sh` | T2f "traversal" acepta 404 como válido | pendiente | | 5 | 🔴 | `tests.sh` | T2g `ln -s ... \|\| true` oculta fallo de symlink | pendiente | | 6 | 🔴 | `tests.sh` | T3 "bind fallido" no prueba bind: el script auto-shifta | pendiente | | 7 | 🔴 | `tests.sh` | `CLEANUP_PIDS=("${CLEANUP_PIDS[@]/$PID}")` deja string vacío | pendiente | | 8 | 🟠 | `ps4jb-1402.sh` | `find -perm /4000` no portable a BusyBox (`stat -c` documentado) | pendiente | | 9 | 🟠 | `ps4jb-1402.sh` | `rm -rf "$SRC"` no normaliza symlinks (`realpath -m` documentado) | pendiente | | 10 | 🟠 | `ps4jb-1402.sh` | `tar` sin check de path traversal post-extracción (**subshell del pipe**) | pendiente | | 11 | 🟠 | `ps4jb-1402.sh` | `gpg --verify` no distingue "sin firma" de "firma inválida" (**stdout, no stderr**) | pendiente | | 12 | 🟠 | `tests.sh` | `grep -oP` no portable a BusyBox | pendiente | | 13 | �
2. [L82] ``` # con clave correcta → OK gpg --verify manifest.sig && echo "$?" # debe ser 0
3. [L86] # con clave prefijo de otra → debe fallar echo "[GNUPG:] VALIDSIG ABCDEF0123" \ | grep -qE "^\[GNUPG:\] VALIDSIG ABC([[:space:]]|$)" \ && echo "BYPASS (fallo)" || echo "bloqueado (correcto)" ```
4. [L342] ``` touch /tmp/suid_test && chmod 4755 /tmp/suid_test stat -c '%a' /tmp/suid_test # debe ser 4755 # pasarlo por reject_dangerous_entries → debe die ```
5. [L386] ``` mkdir -p /tmp/target && echo data > /tmp/target/file ln -s /tmp/target ~/.ps4jb-1402/src bash ps4jb-1402.sh --dir ~/.ps4jb-1402 --port 8900 ls /tmp/target/file # debe existir (el symlink se borró, no el target) ```
6. [L431] ``` # crear tarball con ../ mkdir -p /tmp/evil_build && echo x > /tmp/evil_build/f (cd /tmp && tar -czf /tmp/evil.tgz --transform 's|^evil_build|../../evil|' evil_build) # correr con el check → el script debe terminar con die "path traversal", NO seguir bash ps4jb-1402.sh --dir /tmp/x --port 8902 --prolapse-tar /tmp/evil.tgz \ --prolapse-sha256-transporte "$(sha256sum /tmp/evil.tgz | cut -d' ' -f1)" echo "rc=$?" # debe ser != 0 y el mensaje debe ser "path traversal" ```
7. [L471] Y la verificación de `VALIDSIG` (del #1) también debe leer de `GPG_OUT`:
8. [L511] ``` grep -oE 'k/[a-f0-9]{32}' <<< "url: /k/abcdef0123456789abcdef0123456789/x" \ | cut -d/ -f2 # debe imprimir: abcdef0123456789abcdef0123456789 ```
9. [L562] ### 🟠 #15 — T8 "bdjb sin sha" no verifica el motivo del `die`
10. [L566] **Síntoma:** `grep -qi 'allow-unsigned-bdjb'` matchea el mensaje, pero no verifica que el die sea por el sha ausente.
11. [L692] **Criterio de aceptación:** servir un archivo >50MB y probar `curl --max-filesize 52428800` debe devolver rc=63 con el die correcto.
12. [L710] **Criterio de aceptación:** copiar el `<pre>` desde el navegador del PS4 y pegarlo en una terminal debe producir un comando válido sin edición manual.
13. [L715] ## Lo que ya está bien y NO debe tocarse
14. [L790] # #6 T3 auto-shift bash tests.sh 2>&1 | grep 'T3' # debe decir PASS en T3a/T3b
15. [L797] # #10 path traversal (verificar que die REALMENTE aborta) mkdir -p /tmp/evil_build && echo x > /tmp/evil_build/f (cd /tmp && tar -czf /tmp/evil.tgz --transform 's|^evil_build|../../evil|' evil_build) bash ps4jb-1402.sh --dir /tmp/x --port 8902 --prolapse-tar /tmp/evil.tgz \ --prolapse-sha256-transporte "$(sha256sum /tmp/evil.tgz | cut -d' ' -f1)" # debe terminar con die "path traversal", NO seguir echo "rc=$?" # != 0

### 4.1 Precondiciones

- [L14] > **Dependencia de coreutils GNU.** Los arreglos **#8** y **#9** usan `stat -c` y > `realpath -m`, disponibles en **GNU coreutils** (`pkg install -y coreutils`). > **No** son portables a BusyBox: si el usuario tiene `busybox` en el `PATH` y este > intercepta `stat`/`realpath`, los checks pueden fallar silenciosamente o de > forma ruidosa. El script **ya exige** `coreutils` (línea > `command -v sha256sum >/dev/null || die ...`), así que en Termux estándar es > seguro. Si se necesita portabilidad total a BusyBox, los fallbacks basados en > `python3` están anotados al final de cada arreglo.
- [L27] | # | Gravedad | Archivo | Fallo | Estado | |----|----------|--------------------|-----------------------------------------------------------------------|------------| | 1 | 🔴 | `ps4jb-1402.sh` | Verificación GPG con prefijo de fingerprint (bypass) | pendiente | | 2 | 🔴 | `ps4jb-1402.sh` | Manifiesto con `IFS=' '` y `read -r` pierde nombres con espacios | pendiente | | 3 | 🔴 | `ps4jb-1402.sh` | `--bdjb-sha256` sin `--bdjb` se ignora silenciosamente | pendiente | | 4 | 🔴 | `tests.sh` | T2f "traversal" acepta 404 como válido | pendiente | | 5 | 🔴 | `tests.sh` | T2g `ln -s ... \|\| true` oculta fallo de symlink | pendiente | | 6 | 🔴 | `tests.sh` | T3 "bind fallido" no prueba bind: el script auto-shifta | pendiente | | 7 | 🔴 | `tests.sh` | `CLEANUP_PIDS=("${CLEANUP_PIDS[@]/$PID}")` deja string vacío | pendiente | | 8 | 🟠 | `ps4jb-1402.sh` | `find -perm /4000` no portable a BusyBox (`stat -c` documentado) | pendiente | | 9 | 🟠 | `ps4jb-1402.sh` | `rm -rf "$SRC"` no normaliza symlinks (`realpath -m` documentado) | pendiente | | 10 | 🟠 | `ps4jb-1402.sh` | `tar` sin check de path traversal post-extracción (**subshell del pipe**) | pendiente | | 11 | 🟠 | `ps4jb-1402.sh` | `gpg --verify` no distingue "sin firma" de "firma inválida" (**stdout, no stderr**) | pendiente | | 12 | 🟠 | `tests.sh` | `grep -oP` no portable a BusyBox | pendiente | | 13 | �
- [L59] **Síntoma:** `grep -qE "^\[GNUPG:\] VALIDSIG ${PROLAPSE_GPG_KEY}"` no ancla al final de línea. Un fingerprint `ABCD` (4 hex) pasaría como válido si la línea contiene `ABCDEF...`. Cualquier clave cuyo fingerprint empiece por los dígitos de la clave esperada supera la verificación. **Bypass real de origen.**
- [L98] **Síntoma:** El manifiesto generado por `sha256sum` usa **dos espacios** como separador entre hash y nombre. Si el nombre contiene un espacio (`my file.js`), `read -r hex fname` con `IFS=' '` deja `fname="my"` y pierde `file.js`. El `die` salta por falso negativo ("falta my en el tarball") aunque el archivo esté.
- [L136] **Síntoma:** Si el usuario pasa `--bdjb-sha256 <hex>` sin `--bdjb DIR`, `MODE` permanece en `diag`, el script sirve la página de diagnóstico, y el usuario cree que está sirviendo el `application.zip` verificado. **Falsa confianza.**
- [L142] ``` if [[ -n "$BDJB_SHA" && "$MODE" != "bdjb" ]]; then die "--bdjb-sha256 requiere --bdjb DIR" fi ```
- [L150] ``` bash ps4jb-1402.sh --bdjb-sha256 0000... 2>&1 | grep -q 'requiere --bdjb' \ && echo "OK" || echo "FALLO" ```
- [L161] **Síntoma:** `if [[ "$CODE_TRAVERSAL" == "403" || "$CODE_TRAVERSAL" == "404" ]]` da falso PASS cuando el override `translate_path` no disparó (el 404 significa que la ruta no existe, no que se bloqueó).

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

- [L717] | # ↕▾ | Punto ↕▾ | Por qué es correcto ↕▾ | |---|---|---| | −A | Token en path `/k/<token>/` | Recursos relativos heredan prefijo. Sin cookie, sin SameSite. | | −B | Sin `Set-Cookie` en 401/403 | El token no se filtra en peticiones no autenticadas. | | −C | `translate_path` lanza `PermissionError` → 403 | No crashea la stdlib, devuelve 403 real. | | −D | `BrokenPipeError` / `ConnectionResetError` capturados | Log limpio cuando el PS4 corta la conexión. | | −E | `ERRLOG` captura stderr del hijo | El `die` muestra el error real (`bind_failed: ...`). | | −F | Lockfile con `stat -c %u` | No sobrescribe locks de otro UID. | | −G | `--prolapse-sha256-transporte` obligatorio con `--prolapse-tar` | Evita servir tarball sin verificar transporte. | | −H | `case "$MODE"` con rama `*)` | Detecta `MODE` inválido. | | −I | `reject_dangerous_entries` con symlinks y setuid | Correcto en intención (fallo #8 es solo portabilidad). | | −J | `--no-same-owner --no-same-permissions` en `tar` | Rechaza ownership y permisos peligrosos del tarball. | | −K | `set +e; wait; rc=$?; set -e; exit $rc` | Propaga el código real (Ctrl-C → 130, TERM → 143). | ⚙
- [L3] > **Verificación de contexto.** Los artefactos analizados son para **PlayStation 4** > (no PS3), **firmware 14.02** (parche silencioso de seguridad, nov-2026). El árbol > público Prolapse/afterglow (`aladin2l/ps41400@111ed37`) está calibrado **solo para > 14.00**: `hen.bin` parchea `sceSblPfsSetKeys` en `0x00627270` (kernel 14.00); > `patchset.bin` corresponde al build 14.00. **Por diseño**, `ps4jb-1402.sh` **no > sirve la cadena 14.00 sobre 14.02** (congelaría la app por offsets desalineados). > El artefacto sirve para: (a) diagnóstico honesto en 14.02, (b) servir un port > Prolapse 14.02 aportado por el usuario con hash verificado, (c) servir > `application.zip` de BD-JB con hash verificado. **No** promete persistencia, PSN, > downgrade ni actualización de firmware, porque el artefacto no los ofrece.

## 5. Vacios declarados

- Sin criterios de medicion.

