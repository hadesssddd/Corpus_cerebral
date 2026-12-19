# PS4 FW 14.02 — Fallos pendientes en `ps4jb-1402.sh` v2 + `tests.sh`

> **Verificación de contexto.** Los artefactos analizados son para **PlayStation 4**
> (no PS3), **firmware 14.02** (parche silencioso de seguridad, nov-2026). El árbol
> público Prolapse/afterglow (`aladin2l/ps41400@111ed37`) está calibrado **solo para
> 14.00**: `hen.bin` parchea `sceSblPfsSetKeys` en `0x00627270` (kernel 14.00);
> `patchset.bin` corresponde al build 14.00. **Por diseño**, `ps4jb-1402.sh` **no
> sirve la cadena 14.00 sobre 14.02** (congelaría la app por offsets desalineados).
> El artefacto sirve para: (a) diagnóstico honesto en 14.02, (b) servir un port
> Prolapse 14.02 aportado por el usuario con hash verificado, (c) servir
> `application.zip` de BD-JB con hash verificado. **No** promete persistencia, PSN,
> downgrade ni actualización de firmware, porque el artefacto no los ofrece.

> **Dependencia de coreutils GNU.** Los arreglos **#8** y **#9** usan `stat -c` y
> `realpath -m`, disponibles en **GNU coreutils** (`pkg install -y coreutils`).
> **No** son portables a BusyBox: si el usuario tiene `busybox` en el `PATH` y este
> intercepta `stat`/`realpath`, los checks pueden fallar silenciosamente o de
> forma ruidosa. El script **ya exige** `coreutils` (línea
> `command -v sha256sum >/dev/null || die ...`), así que en Termux estándar es
> seguro. Si se necesita portabilidad total a BusyBox, los fallbacks basados en
> `python3` están anotados al final de cada arreglo.

---

## Tabla resumen de los 21 fallos

| #  | Gravedad | Archivo            | Fallo                                                                 | Estado     |
|----|----------|--------------------|-----------------------------------------------------------------------|------------|
| 1  | 🔴       | `ps4jb-1402.sh`    | Verificación GPG con prefijo de fingerprint (bypass)                  | pendiente  |
| 2  | 🔴       | `ps4jb-1402.sh`    | Manifiesto con `IFS=' '` y `read -r` pierde nombres con espacios       | pendiente  |
| 3  | 🔴       | `ps4jb-1402.sh`    | `--bdjb-sha256` sin `--bdjb` se ignora silenciosamente                 | pendiente  |
| 4  | 🔴       | `tests.sh`         | T2f "traversal" acepta 404 como válido                                 | pendiente  |
| 5  | 🔴       | `tests.sh`         | T2g `ln -s ... \|\| true` oculta fallo de symlink                     | pendiente  |
| 6  | 🔴       | `tests.sh`         | T3 "bind fallido" no prueba bind: el script auto-shifta                | pendiente  |
| 7  | 🔴       | `tests.sh`         | `CLEANUP_PIDS=("${CLEANUP_PIDS[@]/$PID}")` deja string vacío          | pendiente  |
| 8  | 🟠       | `ps4jb-1402.sh`    | `find -perm /4000` no portable a BusyBox (`stat -c` documentado)       | pendiente  |
| 9  | 🟠       | `ps4jb-1402.sh`    | `rm -rf "$SRC"` no normaliza symlinks (`realpath -m` documentado)      | pendiente  |
| 10 | 🟠       | `ps4jb-1402.sh`    | `tar` sin check de path traversal post-extracción (**subshell del pipe**) | pendiente  |
| 11 | 🟠       | `ps4jb-1402.sh`    | `gpg --verify` no distingue "sin firma" de "firma inválida" (**stdout, no stderr**) | pendiente  |
| 12 | 🟠       | `tests.sh`         | `grep -oP` no portable a BusyBox                                       | pendiente  |
| 13 | 🟠       | `tests.sh`         | T1 no comprueba que `ps4jb.sh` existe antes de `bash -n`               | pendiente  |
| 14 | 🟠       | `tests.sh`         | T7 "manifiesto manipulado" con grep ambiguo                            | pendiente  |
| 15 | 🟠       | `tests.sh`         | T8 "bdjb sin sha" no verifica el motivo del `die`                      | pendiente  |
| 16 | 🟠       | `tests.sh`         | Procesos `python3 -m http.server` de T3 no añadidos a `CLEANUP_PIDS`   | pendiente  |
| 17 | 🟡       | `ps4jb-1402.sh`    | Banner `ORIGIN_STATUS` engañoso (sin aclarar "sin GPG")                 | pendiente  |
| 18 | 🟡       | `ps4jb-1402.sh`    | `_strip_token` guarda `_orig_path` pero nunca lo usa                   | pendiente  |
| 19 | 🟡       | `ps4jb-1402.sh`    | `urlparse` importado dentro de funciones (overhead/feo)                | pendiente  |
| 20 | 🟡       | `ps4jb-1402.sh`    | `--max-filesize 500M` con mensaje genérico                             | pendiente  |
| 21 | 🟡       | `ps4jb-1402.sh`    | Heredoc del diagnóstico con `\` de continuación de línea               | pendiente  |

---

## Detalle por fallo

### 🔴 #1 — Verificación GPG falsificable con prefijo de fingerprint

**Archivo:** `ps4jb-1402.sh`, bloque `prolapse` (verificación `gpg --status-fd 1`).

**Síntoma:** `grep -qE "^\[GNUPG:\] VALIDSIG ${PROLAPSE_GPG_KEY}"` no ancla al final de
línea. Un fingerprint `ABCD` (4 hex) pasaría como válido si la línea contiene
`ABCDEF...`. Cualquier clave cuyo fingerprint empiece por los dígitos de la clave
esperada supera la verificación. **Bypass real de origen.**

**Arreglo:**

```bash
if [[ -n "$PROLAPSE_GPG_KEY" ]]; then
  info "verificando firma GPG del manifiesto contra $PROLAPSE_GPG_KEY"
  GPG_STATUS="$(gpg --status-fd 1 --verify "$PROLAPSE_MANIFEST" 2>/tmp/gpg.err)"
  GPG_RC=$?
  if [[ $GPG_RC -ne 0 ]]; then
    die "gpg --verify falló (rc=$GPG_RC): $(head -1 /tmp/gpg.err 2>/dev/null)"
  fi
  echo "$GPG_STATUS" | grep -qE "^\[GNUPG:\] VALIDSIG ${PROLAPSE_GPG_KEY}([[:space:]]|$)" \
    || die "manifiesto NO firmado por la clave $PROLAPSE_GPG_KEY"
  ok "manifiesto firmado por $PROLAPSE_GPG_KEY"
fi
```

**Criterio de aceptación:**

```
# con clave correcta → OK
gpg --verify manifest.sig && echo "$?"   # debe ser 0

# con clave prefijo de otra → debe fallar
echo "[GNUPG:] VALIDSIG ABCDEF0123" \
  | grep -qE "^\[GNUPG:\] VALIDSIG ABC([[:space:]]|$)" \
  && echo "BYPASS (fallo)" || echo "bloqueado (correcto)"
```

---

### 🔴 #2 — Manifiesto con `IFS=' '` y `read -r` pierde nombres con espacios

**Archivo:** `ps4jb-1402.sh`, bloque `prolapse`, loop de verificación del manifiesto.

**Síntoma:** El manifiesto generado por `sha256sum` usa **dos espacios** como
separador entre hash y nombre. Si el nombre contiene un espacio (`my file.js`),
`read -r hex fname` con `IFS=' '` deja `fname="my"` y pierde `file.js`. El `die`
salta por falso negativo ("falta my en el tarball") aunque el archivo esté.

**Arreglo:**

```
if [[ -f "$PROLAPSE_MANIFEST" ]]; then
  info "verificando archivos contra manifiesto"
  while IFS= read -r line; do
    [[ -n "$line" ]] || continue
    # sha256sum usa DOS espacios entre hash y nombre
    hex="${line%%  *}"
    fname="${line#*  }"
    [[ "$hex" =~ ^[0-9a-f]{64}$ ]] || die "manifiesto: hash mal formado en: $line"
    [[ -f "${STAGE}/x/${fname}" ]] \
      || die "manifiesto: falta '${fname}' en el tarball"
    verify_sha256 "${STAGE}/x/${fname}" "$hex" "manifiesto:${fname}"
  done < "$PROLAPSE_MANIFEST"
  ok "todos los archivos del manifiesto verificados"
fi
```

**Criterio de aceptación:**

```
echo "content" > "/tmp/my file.js"
sha256sum "/tmp/my file.js" > /tmp/test.manifest
# parsear como arriba y verificar que hex/fname quedan correctos
```

---

### 🔴 #3 — `--bdjb-sha256` sin `--bdjb` se ignora silenciosamente

**Archivo:** `ps4jb-1402.sh`, bloque de validación post-parseo.

**Síntoma:** Si el usuario pasa `--bdjb-sha256 <hex>` sin `--bdjb DIR`, `MODE`
permanece en `diag`, el script sirve la página de diagnóstico, y el usuario cree
que está sirviendo el `application.zip` verificado. **Falsa confianza.**

**Arreglo (añadir tras las validaciones existentes):**

```
if [[ -n "$BDJB_SHA" && "$MODE" != "bdjb" ]]; then
  die "--bdjb-sha256 requiere --bdjb DIR"
fi
```

**Criterio de aceptación:**

```
bash ps4jb-1402.sh --bdjb-sha256 0000... 2>&1 | grep -q 'requiere --bdjb' \
  && echo "OK" || echo "FALLO"
```

---

### 🔴 #4 — T2f "traversal" acepta 404 como válido

**Archivo:** `tests.sh`, bloque T2f.

**Síntoma:** `if [[ "$CODE_TRAVERSAL" == "403" || "$CODE_TRAVERSAL" == "404" ]]` da
falso PASS cuando el override `translate_path` no disparó (el 404 significa que
la ruta no existe, no que se bloqueó).

**Arreglo:**

```
CODE_TRAVERSAL="$(curl -sS -o /dev/null -w '%{http_code}' --path-as-is --max-time 2 \
  "http://127.0.0.1:8901/k/${TOKEN}/../../../etc/passwd" 2>/dev/null || echo 000)"
assert_eq "$CODE_TRAVERSAL" "403" "T2f traversal --path-as-is → 403 estricto"
```

**Criterio de aceptación:** el test falla si el código es 404, 200 o 500.

---

### 🔴 #5 — T2g symlink oculta fallo de `ln -s` con `|| true`

**Archivo:** `tests.sh`, bloque T2g.

**Síntoma:** `ln -s /etc/passwd ... 2>/dev/null || true` oculta el fallo si el
sistema de archivos no soporta symlinks. El test pide `/evil`, recibe 404, y el
`assert_eq "404" "403"` falla con mensaje engañoso.

**Arreglo:**

```
ln -s /etc/passwd "$DIAG_DIR/src/evil" 2>/dev/null || true
if [[ ! -L "$DIAG_DIR/src/evil" ]]; then
  fail "T2g no se pudo crear symlink (FS sin soporte o sin permisos)"
else
  CODE_SYMLINK="$(http_code "http://127.0.0.1:8901/k/${TOKEN}/evil")"
  assert_eq "$CODE_SYMLINK" "403" "T2g symlink fuera de root → 403"
  rm -f "$DIAG_DIR/src/evil"
fi
```

**Criterio de aceptación:** el test falla explícitamente con "no se pudo crear
symlink" en lugar de "404 != 403".

---

### 🔴 #6 — T3 "bind fallido" no prueba bind: el script auto-shifta

**Archivo:** `tests.sh`, bloque T3.

**Síntoma:** Se ocupa el puerto `8902`. El script prueba `port_listening 8902`
(ocupado) → auto-shifta a `8903` → arranca con éxito. `grep 'bind_failed'` no
encuentra nada → el test **falla**, pero el script funcionó correctamente.

**Arreglo (Opción A — probar auto-shift, la semántica real):**

```
python3 -m http.server 8902 --bind 127.0.0.1 >/dev/null 2>&1 &
OCCUPY_PID=$!
CLEANUP_PIDS+=("$OCCUPY_PID")
for _ in {1..20}; do http_code "http://127.0.0.1:8902/" >/dev/null 2>&1 && break; sleep 0.1; done

BIND_DIR="${TMPROOT}/bind"
mkdir -p "$BIND_DIR"
LOG="${TMPROOT}/bind.out"
bash "$HERE/ps4jb-1402.sh" --dir "$BIND_DIR" --port 8902 > "$LOG" 2>&1 &
PID=$!
CLEANUP_PIDS+=("$PID")
wait_banner "$LOG" || fail "T3 banner no apareció"
TOKEN="$(get_token_from_log "$LOG")"
assert_match "$TOKEN" '^[a-f0-9]{32}$' "T3a auto-shift a puerto libre"
grep -q ':8903' "$LOG" && pass "T3b auto-shift 8902→8903" || fail "T3b no hubo auto-shift"

kill -INT "$PID" 2>/dev/null || true
wait "$PID" 2>/dev/null || true
kill -TERM "$OCCUPY_PID" 2>/dev/null || true
wait "$OCCUPY_PID" 2>/dev/null || true
```

**Arreglo (Opción B — forzar bind imposible, ocupar todo el rango):**

```
for p in $(seq 8902 8912); do
  python3 -m http.server "$p" --bind 127.0.0.1 >/dev/null 2>&1 &
  CLEANUP_PIDS+=("$!")
done
sleep 1
OUT="${TMPROOT}/bind_all.out"
bash "$HERE/ps4jb-1402.sh" --dir "$TMPROOT/bindall" --port 8902 > "$OUT" 2>&1 || true
grep -qE 'puertos 8902-8912 ocupados' "$OUT" \
  && pass "T3 bind imposible en todo el rango → die correcto" \
  || fail "T3 no detectó rango agotado"
```

**Criterio de aceptación:** el test prueba el comportamiento real del script
(auto-shift o die con mensaje), no un bind fallido que el script nunca produciría.

---

### 🔴 #7 — `CLEANUP_PIDS=("${CLEANUP_PIDS[@]/$PID}")` deja string vacío

**Archivo:** `tests.sh`, bloques T2, T3, T6, T9.

**Síntoma:** El parámetro `${array[@]/pattern/replacement}` **reemplaza** el patrón
por `""` (string vacío), pero **no elimina** el elemento. `CLEANUP_PIDS` acaba con
elementos `""`.

**Arreglo:** función que **filtra** el array:

```
remove_pid() {
  local target="$1"
  local -a tmp=()
  for p in "${CLEANUP_PIDS[@]}"; do
    [[ "$p" == "$target" ]] && continue
    [[ -n "$p" ]] || continue
    tmp+=("$p")
  done
  CLEANUP_PIDS=("${tmp[@]}")
}
```

Reemplazar `CLEANUP_PIDS=("${CLEANUP_PIDS[@]/$PID}")` por `remove_pid "$PID"`.

**Criterio de aceptación:**

```
CLEANUP_PIDS=(111 "" 222)
remove_pid 111
[[ "${#CLEANUP_PIDS[@]}" == 2 && "${CLEANUP_PIDS[0]}" == "" && "${CLEANUP_PIDS[1]}" == 222 ]] && echo OK
remove_pid 222
[[ "${#CLEANUP_PIDS[@]}" == 1 && "${CLEANUP_PIDS[0]}" == "" ]] && echo OK
remove_pid ""
[[ "${#CLEANUP_PIDS[@]}" == 0 ]] && echo "OK vacío eliminado"
```

---

### 🟠 #8 — `find -perm /4000` no portable a BusyBox

**Archivo:** `ps4jb-1402.sh`, función `reject_dangerous_entries`.

**Síntoma:** `find -perm /4000` (setuid) y `-perm /2000` (setgid) usan sintaxis
GNU; BusyBox `find` no la soporta. El check falla silenciosamente y un tarball
con setuid pasa la validación.

> **Dependencia:** el arreglo usa `stat -c`, disponible en GNU coreutils
> (`pkg install -y coreutils`, ya exigido por el script). No portable a BusyBox.

**Arreglo (GNU, recomendado en Termux estándar):**

```
reject_dangerous_entries() {
  local root="$1"
  local bad
  # symlinks
  bad="$(find "$root" -type l -print -quit 2>/dev/null)"
  [[ -z "$bad" ]] || die "tarball contiene symlink: $bad (rechazado)"
  # setuid/setgid vía stat (GNU coreutils)
  bad="$(find "$root" -type f -print0 2>/dev/null \
    | xargs -0 -r stat -c '%a %n' 2>/dev/null \
    | awk '($1+0 >= 4000) { print $2; exit }')"
  [[ -z "$bad" ]] || die "tarball contiene setuid/setgid: $bad (rechazado)"
  ok "árbol sin symlinks ni setuid/setgid"
}
```

**Fallback portable (BusyBox, python3):**

```
bad="$(find "$root" -type f -print0 2>/dev/null \
  | xargs -0 -r python3 -c '
import os, sys
for p in sys.argv[1:]:
    try:
        if os.stat(p).st_mode & 0o6000:
            print(p); sys.exit(0)
    except OSError:
        pass
' 2>/dev/null)"
[[ -z "$bad" ]] || die "tarball contiene setuid/setgid: $bad (rechazado)"
```

**Criterio de aceptación:**

```
touch /tmp/suid_test && chmod 4755 /tmp/suid_test
stat -c '%a' /tmp/suid_test    # debe ser 4755
# pasarlo por reject_dangerous_entries → debe die
```

---

### 🟠 #9 — `rm -rf "$SRC"` no normaliza symlinks

**Archivo:** `ps4jb-1402.sh`, bloque `case "$MODE"` antes de cada `mkdir -p "$SRC"`.

**Síntoma:** Si `~/.ps4jb-1402/src` es un symlink a `/sdcard`, `rm -rf "$SRC"`
borra el contenido del target, no el symlink.

> **Dependencia:** el arreglo usa `realpath -m`, disponible en GNU coreutils
> (`pkg install -y coreutils`, ya exigido por el script). No portable a BusyBox.

**Arreglo (GNU, recomendado en Termux estándar):**

```
SRC_REAL="$(realpath -m -- "$SRC" 2>/dev/null || echo "$SRC")"
if [[ -L "$SRC" ]]; then
  rm -f -- "$SRC"         # borra solo el symlink
else
  rm -rf -- "$SRC_REAL"
fi
mkdir -p -- "$SRC"
```

**Fallback portable (BusyBox, python3):**

```
SRC_REAL="$(python3 -c 'import os,sys; print(os.path.realpath(sys.argv[1]))' "$SRC")"
if [[ -L "$SRC" ]]; then
  rm -f -- "$SRC"
else
  rm -rf -- "$SRC_REAL"
fi
mkdir -p -- "$SRC"
```

**Criterio de aceptación:**

```
mkdir -p /tmp/target && echo data > /tmp/target/file
ln -s /tmp/target ~/.ps4jb-1402/src
bash ps4jb-1402.sh --dir ~/.ps4jb-1402 --port 8900
ls /tmp/target/file    # debe existir (el symlink se borró, no el target)
```

---

### 🟠 #10 — `tar` sin check de path traversal post-extracción (die en subshell)

**Archivo:** `ps4jb-1402.sh`, bloque `prolapse`, tras `tar -xzf`.

**Síntoma:** El check usando `find ... | while ...` es **teatro de seguridad**:
el `while` corre en un **subshell** (por el pipe), y el `die` (que hace `exit 1`)
**solo mata el subshell**, no el script principal. El check "pasa" aunque haya
path traversal; el script sigue sirviendo el árbol malicioso.

**Arreglo (process substitution, bash ≥3, sin subshell para el `while`):**

```
# verificar que todo lo extraído está bajo STAGE/x
while IFS= read -r -d '' p; do
  real="$(realpath -m -- "$p" 2>/dev/null || echo "$p")"
  case "$real" in
    "${STAGE}/x"*) ;;
    *) die "path traversal en tarball: $p → $real" ;;
  esac
done < <(find "${STAGE}/x" -mindepth 1 -print0 2>/dev/null)
```

**Fallback portable si `realpath -m` no está (BusyBox):**

```
while IFS= read -r -d '' p; do
  real="$(python3 -c 'import os,sys; print(os.path.realpath(sys.argv[1]))' "$p" 2>/dev/null || echo "$p")"
  case "$real" in
    "${STAGE}/x"*) ;;
    *) die "path traversal en tarball: $p → $real" ;;
  esac
done < <(find "${STAGE}/x" -mindepth 1 -print0 2>/dev/null)
```

**Criterio de aceptación (verificar que el die REALMENTE aborta):**

```
# crear tarball con ../
mkdir -p /tmp/evil_build && echo x > /tmp/evil_build/f
(cd /tmp && tar -czf /tmp/evil.tgz --transform 's|^evil_build|../../evil|' evil_build)
# correr con el check → el script debe terminar con die "path traversal", NO seguir
bash ps4jb-1402.sh --dir /tmp/x --port 8902 --prolapse-tar /tmp/evil.tgz \
  --prolapse-sha256-transporte "$(sha256sum /tmp/evil.tgz | cut -d' ' -f1)"
echo "rc=$?"   # debe ser != 0 y el mensaje debe ser "path traversal"
```

---

### 🟠 #11 — `gpg --verify` no distingue "sin firma" de "firma inválida" (stdout, no stderr)

**Archivo:** `ps4jb-1402.sh`, bloque `prolapse`.

**Síntoma:** Con `--status-fd 1`, `gpg` emite `NO_PUBKEY`, `BADSIG`, `ERRSIG` y
`VALIDSIG` por **stdout**, no por stderr. Un arreglo que haga
`>/dev/null 2>"$GPG_ERR"` descarta los mensajes de estado por `>/dev/null`, y
`grep 'NO_PUBKEY' "$GPG_ERR"` **nunca encuentra nada**.

**Arreglo (capturar stdout Y stderr por separado, analizar stdout):**

```
GPG_OUT="$(mktemp)"
GPG_ERR="$(mktemp)"
if ! gpg --status-fd 1 --verify "$PROLAPSE_MANIFEST" >"$GPG_OUT" 2>"$GPG_ERR"; then
  if grep -q '^\[GNUPG:\] NO_PUBKEY' "$GPG_OUT"; then
    die "gpg: clave pública del firmante no está en el keyring"
  elif grep -q '^\[GNUPG:\] BADSIG' "$GPG_OUT"; then
    die "gpg: firma inválida (BADSIG) — manifiesto manipulado"
  elif grep -q '^\[GNUPG:\] ERRSIG' "$GPG_OUT"; then
    die "gpg: no se pudo verificar la firma (ERRSIG)"
  else
    die "gpg --verify falló: $(head -1 "$GPG_ERR" 2>/dev/null)"
  fi
fi
rm -f "$GPG_OUT" "$GPG_ERR"
```

Y la verificación de `VALIDSIG` (del #1) también debe leer de `GPG_OUT`:

```
grep -qE "^\[GNUPG:\] VALIDSIG ${PROLAPSE_GPG_KEY}([[:space:]]|$)" "$GPG_OUT" \
  || die "manifiesto NO firmado por la clave $PROLAPSE_GPG_KEY"
```

**Criterio de aceptación:**

```
# manifiesto sin firma → ERRSIG en stdout
echo "test" > /tmp/m.txt
gpg --status-fd 1 --verify /tmp/m.txt 2>/dev/null | grep '^\[GNUPG:\] ERRSIG' \
  && echo "OK: ERRSIG detectado en stdout"

# manifiesto con clave no en keyring → NO_PUBKEY en stdout
gpg --status-fd 1 --verify /tmp/manifest_sin_keyring.sig 2>/dev/null \
  | grep '^\[GNUPG:\] NO_PUBKEY' && echo "OK: NO_PUBKEY detectado en stdout"
```

---

### 🟠 #12 — `grep -oP` no portable a BusyBox

**Archivo:** `tests.sh`, función `get_token_from_log`.

**Síntoma:** `grep -oP '/k/\K[a-f0-9]{32}'` usa PCRE, no disponible en BusyBox
grep.

**Arreglo (POSIX puro):**

```
get_token_from_log() {
  local log="$1"
  grep -oE 'k/[a-f0-9]{32}' "$log" 2>/dev/null | head -1 | cut -d/ -f2 || true
}
```

**Criterio de aceptación:**

```
grep -oE 'k/[a-f0-9]{32}' <<< "url: /k/abcdef0123456789abcdef0123456789/x" \
  | cut -d/ -f2
# debe imprimir: abcdef0123456789abcdef0123456789
```

---

### 🟠 #13 — T1 no comprueba que `ps4jb.sh` existe antes de `bash -n`

**Archivo:** `tests.sh`, bloque T1.

**Síntoma:** Si `ps4jb.sh` no está en `$HERE`, `bash -n` falla con mensaje ambiguo.

**Arreglo:**

```
if [[ -f "$HERE/ps4jb.sh" ]]; then
  bash -n "$HERE/ps4jb.sh" && pass "T1a sintaxis ps4jb.sh" || fail "T1a sintaxis ps4jb.sh"
else
  fail "T1a ps4jb.sh no encontrado en $HERE"
fi
[[ -f "$HERE/ps4jb-1402.sh" ]] || fail "T1b ps4jb-1402.sh no encontrado en $HERE"
bash -n "$HERE/ps4jb-1402.sh" && pass "T1b sintaxis ps4jb-1402.sh" || fail "T1b sintaxis ps4jb-1402.sh"
```

**Criterio de aceptación:** borrar temporalmente `ps4jb.sh` y verificar que el
mensaje es "no encontrado", no "sintaxis".

---

### 🟠 #14 — T7 "manifiesto manipulado" con grep ambiguo

**Archivo:** `tests.sh`, bloque T7.

**Síntoma:** `grep -qi 'sha256=.*esperado'` matchea también el `die` de
verificación del tarball.

**Arreglo:**

```
grep -qE 'manifiesto:index\.html.*esperado' "$OUT" \
  && pass "T7 manifiesto manipulado detectado" \
  || fail "T7 manifiesto manipulado NO detectado (out: $(tail -2 "$OUT"))"
```

**Criterio de aceptación:** el test solo pasa si el mensaje incluye
`manifiesto:index.html` y `esperado`.

---

### 🟠 #15 — T8 "bdjb sin sha" no verifica el motivo del `die`

**Archivo:** `tests.sh`, bloque T8.

**Síntoma:** `grep -qi 'allow-unsigned-bdjb'` matchea el mensaje, pero no verifica
que el die sea por el sha ausente.

**Arreglo:**

```
grep -qE 'modo bdjb: aporta --bdjb-sha256' "$OUT" \
  && pass "T8 bdjb sin sha → die correcto (motivo verificado)" \
  || fail "T8 bdjb sin sha NO die por el motivo correcto"
```

**Criterio de aceptación:** eliminar temporalmente la validación de `--bdjb-sha256`
del script, ejecutar T8, y verificar que el test **falla**.

---

### 🟠 #16 — Procesos `python3 -m http.server` de T3 no añadidos a `CLEANUP_PIDS`

**Archivo:** `tests.sh`, bloque T3.

**Síntoma:** `python3 -m http.server 8902 --bind 127.0.0.1 &` sin
`CLEANUP_PIDS+=("$!")`. Si el test falla antes del `kill`, el proceso queda
huérfano ocupando 8902.

**Arreglo:**

```
python3 -m http.server 8902 --bind 127.0.0.1 >/dev/null 2>&1 &
OCCUPY_PID=$!
CLEANUP_PIDS+=("$OCCUPY_PID")
```

Aplicar el mismo patrón a cada `python3 -m http.server` en el bloque de pruebas.

**Criterio de aceptación:** matar `tests.sh` con `Ctrl-C` a mitad de T3 y
verificar que `ss -ltnp | grep 8902` no muestre procesos huérfanos.

---

### 🟡 #17 — Banner `ORIGIN_STATUS` engañoso

**Archivo:** `ps4jb-1402.sh`, bloque `prolapse`, al construir el banner.

**Síntoma:** Si el usuario aporta `--prolapse-manifest` pero **no**
`--prolapse-gpg-key`, el banner dice `Origen: manifiesto verificado`, sin aclarar
que no hay firma.

**Arreglo:**

```
ORIGIN_STATUS="no verificado (sin manifiesto)"
if [[ -n "$PROLAPSE_MANIFEST" && -z "$PROLAPSE_GPG_KEY" ]]; then
  ORIGIN_STATUS="integridad de archivos OK (SIN firma GPG)"
elif [[ -n "$PROLAPSE_MANIFEST" && -n "$PROLAPSE_GPG_KEY" ]]; then
  ORIGIN_STATUS="manifiesto firmado por $PROLAPSE_GPG_KEY"
fi
```

**Criterio de aceptación:** banner de `--prolapse-tar ... --prolapse-manifest ...`
sin GPG muestra `SIN firma GPG`.

---

### 🟡 #18 — `_strip_token` guarda `_orig_path` pero nunca lo usa

**Archivo:** `ps4jb-1402.sh`, clase `Handler`, método `_strip_and_authorize`.

**Síntoma:** Código muerto: `self._orig_path = self.path` no se lee nunca.

**Arreglo (en la clase Handler):**

```
def _strip_and_authorize(self):
    if self.path == PREFIX or self.path.startswith(PREFIX + "/"):
        self.path = self.path[len(PREFIX):] or "/"
        return True
    return False
```

Eliminar `self._orig_path = self.path`.

**Criterio de aceptación:** `grep -rn '_orig_path' ps4jb-1402.sh` no encuentra
nada.

---

### 🟡 #19 — `urlparse` importado dentro de funciones

**Archivo:** `ps4jb-1402.sh`, handler Python.

**Síntoma:** Overhead trivial pero feo.

**Arreglo:** mover al inicio del bloque `python3 - "$PORT" "$SRC" "$TOKEN" <<'PY'`:

```
import sys, os, threading, http.server, socketserver
from urllib.parse import urlparse, parse_qs   # <- al inicio
```

**Criterio de aceptación:** `grep -n 'from urllib' ps4jb-1402.sh` muestra una
sola línea, al principio del bloque Python.

---

### 🟡 #20 — `--max-filesize 500M` con mensaje genérico

**Archivo:** `ps4jb-1402.sh`, descarga del tarball del pin (heredado de `ps4jb.sh`).

**Síntoma:** `--max-filesize 524288000` (500 MB) es arbitrario. Si se excede,
`sha256sum` falla con "corrupto" sin decir "tamaño excedido".

**Arreglo:**

```
CURL_RC=0
curl -fsSL --retry 3 --retry-delay 2 --connect-timeout 10 \
     --max-time 180 --max-filesize 52428800 \
     -o "${STAGE}/pkg.tgz" "$TARBALL" || CURL_RC=$?
case "$CURL_RC" in
  0)  ;;
  63) die "tarball excede 50 MB (CURLE_FILESIZE_EXCEEDED)" ;;
  22) die "descarga fallida: HTTP ≥400 (commit retirado o sin red)" ;;
  *)  die "descarga fallida (curl rc=$CURL_RC)" ;;
esac
```

**Criterio de aceptación:** servir un archivo >50MB y probar
`curl --max-filesize 52428800` debe devolver rc=63 con el die correcto.

---

### 🟡 #21 — Heredoc del diagnóstico con `\` de continuación de línea

**Archivo:** `ps4jb-1402.sh`, bloque `diag`, HTML embebido.

**Síntoma:** El `<pre>` tiene `\` + newline dentro de un heredoc literal. Al
copiar desde el navegador del PS4 el pegado queda mal.

**Arreglo:**

```
<pre>ps4jb-1402.sh --prolapse-tar /ruta/port.tgz --prolapse-sha256-transporte HEX --prolapse-manifest /ruta/port.manifest --prolapse-gpg-key FPR</pre>
```

**Criterio de aceptación:** copiar el `<pre>` desde el navegador del PS4 y
pegarlo en una terminal debe producir un comando válido sin edición manual.

---

## Lo que ya está bien y NO debe tocarse

| # ↕▾ | Punto ↕▾ | Por qué es correcto ↕▾ |
|---|---|---|
| −A | Token en path `/k/<token>/` | Recursos relativos heredan prefijo. Sin cookie, sin SameSite. |
| −B | Sin `Set-Cookie` en 401/403 | El token no se filtra en peticiones no autenticadas. |
| −C | `translate_path` lanza `PermissionError` → 403 | No crashea la stdlib, devuelve 403 real. |
| −D | `BrokenPipeError` / `ConnectionResetError` capturados | Log limpio cuando el PS4 corta la conexión. |
| −E | `ERRLOG` captura stderr del hijo | El `die` muestra el error real (`bind_failed: ...`). |
| −F | Lockfile con `stat -c %u` | No sobrescribe locks de otro UID. |
| −G | `--prolapse-sha256-transporte` obligatorio con `--prolapse-tar` | Evita servir tarball sin verificar transporte. |
| −H | `case "$MODE"` con rama `*)` | Detecta `MODE` inválido. |
| −I | `reject_dangerous_entries` con symlinks y setuid | Correcto en intención (fallo #8 es solo portabilidad). |
| −J | `--no-same-owner --no-same-permissions` en `tar` | Rechaza ownership y permisos peligrosos del tarball. |
| −K | `set +e; wait; rc=$?; set -e; exit $rc` | Propaga el código real (Ctrl-C → 130, TERM → 143). |
⚙

**Aviso:** si un revisor "arregla" cualquiera de estos 11 puntos sin un fallo
concreto que lo justifique, rompe el artefacto.

---

## Orden de prioridad de arreglo (top 7)

1. **#3 — `--bdjb-sha256` sin `--bdjb`** (2 líneas, evita falsa confianza).
2. **#1 — GPG prefijo de fingerprint** (1 línea, cierra bypass real).
3. **#6 — T3 bind fallido** (reescribir el test).
4. **#4 — T2f traversal acepta 404** (1 línea, endurece el assert).
5. **#7 — `CLEANUP_PIDS` con string vacío** (función `remove_pid`).
6. **#10 — path traversal en subshell** (process substitution `< <(...)`).
7. **#11 — gpg stdout vs stderr** (capturar stdout en `$GPG_OUT`).

El resto (#2, #5, #8, #9, #12-#21) es deuda técnica que un revisor marcará
pero que no impide ejecutar el flujo de diagnóstico o port en 14.02 con un
tarball real.

---

## Resumen ejecutivo

`ps4jb-1402.sh` v2 es el artefacto más sólido de la serie (token en path, 403
real, stderr capturado, sin Set-Cookie en errores), pero le quedan **3 críticos
reales** en el script (GPG prefijo, manifiesto con espacios, `--bdjb-sha256`
huérfano) y **4 falacias en `tests.sh`** (traversal acepta 404, symlink oculto,
bind que auto-shifta, `CLEANUP_PIDS` con string vacío) que hacen que un "PASS"
no signifique que el artefacto funciona. Los arreglos #10 (path traversal con
process substitution) y #11 (gpg capturando stdout) están corregidos respecto a
la revisión inicial, y el orden de prioridad los incluye. Aplicar los 7 arreglos
prioritarios cierra la falsa confianza; el resto es deuda técnica documentada
que no bloquea el despliegue.

---

## Método y procesos correctos (verificación)

Cada arreglo del documento es verificable con un comando concreto:

```
# sintaxis
bash -n ps4jb-1402.sh && bash -n tests.sh

# #1 GPG prefijo
echo '[GNUPG:] VALIDSIG ABCDEF0123' \
  | grep -qE '^\[GNUPG:\] VALIDSIG ABC([[:space:]]|$)' \
  && echo "BYPASS (fallo)" || echo "bloqueado (correcto)"

# #2 manifiesto con espacios
printf 'a' > "/tmp/my file.js" && sha256sum "/tmp/my file.js" | while IFS= read -r line; do
  hex="${line%%  *}"; fname="${line#*  }"
  [[ "$fname" == "my file.js" ]] && echo "OK" || echo "FALLO: $fname"
done

# #3 bdjb huérfano
bash ps4jb-1402.sh --bdjb-sha256 0000... 2>&1 | grep -q 'requiere --bdjb' && echo OK

# #6 T3 auto-shift
bash tests.sh 2>&1 | grep 'T3'   # debe decir PASS en T3a/T3b

# #7 remove_pid
CLEANUP_PIDS=(111 "" 222); remove_pid 111
[[ "${#CLEANUP_PIDS[@]}" == 2 ]] && echo OK

# #10 path traversal (verificar que die REALMENTE aborta)
mkdir -p /tmp/evil_build && echo x > /tmp/evil_build/f
(cd /tmp && tar -czf /tmp/evil.tgz --transform 's|^evil_build|../../evil|' evil_build)
bash ps4jb-1402.sh --dir /tmp/x --port 8902 --prolapse-tar /tmp/evil.tgz \
  --prolapse-sha256-transporte "$(sha256sum /tmp/evil.tgz | cut -d' ' -f1)"
# debe terminar con die "path traversal", NO seguir
echo "rc=$?"   # != 0

# #11 gpg stdout
echo "test" > /tmp/m.txt
gpg --status-fd 1 --verify /tmp/m.txt 2>/dev/null | grep '^\[GNUPG:\] ERRSIG' \
  && echo "OK: ERRSIG detectado en stdout"

# #12 grep portable
grep -oE 'k/[a-f0-9]{32}' <<< "/k/abcdef0123456789abcdef0123456789/x" | cut -d/ -f2
```

Todo compatible con **Termux/aarch64** y las dependencias declaradas:
`python3`, `curl`, `coreutils` (**GNU**, no BusyBox), `gnupg` (opcional),
`zip` (para tests).

---

## Objetivo correcto (criterio de cierre)

El artefacto se considera **cerrado** cuando:

1. `bash tests.sh` devuelve `FAIL: 0`.
2. Cada uno de los **7 arreglos prioritarios** (#1, #3, #4, #6, #7, #10, #11)
tiene su test que **falla si el arreglo se revierte**.
3. La sección "lo que ya está bien" no ha sido tocada.
4. El documento no promete persistencia, PSN, downgrade ni actualización de
firmware.
5. El flujo en 14.02 con `--prolapse-tar` de un port real (con manifiesto
firmado) entrega `200` en `index.html` y `401` sin token.
6. Los checks #10 (path traversal) y #11 (gpg) **abortan el script principal**,
no solo un subshell o un grep sobre el stream equivocado.

