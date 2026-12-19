# Informe de Auditoría — Operación Predator-SearXNG y artefactos asociados

**Operador:** Javier (Termux ARM64, Android)
**Fecha del informe:** 26 de octubre de 2026
**Alcance:** todos los artefactos de la conversación (ver §1).
**Clasificación:** Crítica · Alta · Media · Baja · Informativa

---

## 0. Cómo leer este informe

Cada hallazgo indica **dónde** está y **cómo se comprobó**:

- **[EJECUTADO-SANDBOX]**: reproducido en el sandbox de análisis con Node.js v22.23.4. Se incluye la salida.
- **[EJECUTADO-DISPOSITIVO]**: visto en la salida real de tu Termux (transcripción o log que pegaste).
- **[ESTÁTICO]**: leído en el código o el documento, sin ejecutarlo. Tiene menor peso probatorio.

**Limitación importante:** no pude instalar la librería `docx` en el sandbox. El registry npm devolvió **403 por política de seguridad** y no rodeé ese bloqueo. Por eso `generar_docx.mjs` solo tiene verificación de sintaxis en el sandbox. Su prueba funcional sí existe, pero es la de tu dispositivo (§3.6, K-04, y §4).

---

## 1. Alcance

| # | Artefacto | Qué es |
|---|---|---|
| A1 | `ai_studio_code (10).js` | Generador del "Compendio Supremo" (módulo ESM con `docx`) |
| A2 | `Operacion_Predator_SearXNG.docx` (texto extraído) | Documento de despliegue de SearXNG en Termux |
| A3 | `fix_compendio.sh` | Script que genera el `.docx` de Predator |
| A4 | Transcripción de terminal (`attachment.txt`) | Registro de ejecución real en el dispositivo |
| A5 | `settings.yml`, `start-searxng.sh`, `searxng.log` | Configuración y operación de SearXNG (salidas que pegaste) |
| A6 | `generar_docx.mjs`, `verificar_skill_docx.sh`, `spec_ejemplo.json` | Skill de generación de `.docx` que construí en esta conversación |

---

## 2. Resumen ejecutivo

**Estado general:** el despliegue de Tor y el proxy están bien configurados y verificados parcialmente. El **buscador no devuelve resultados** (falla funcional abierta). El documento de Predator sobre-afirma seguridad y anonimato que no están probados.

| Severidad | Cantidad | Principales |
|---|---|---|
| Crítica | 0 | — |
| Alta | 8 | Self-test que reporta éxito falso (C-01); bypass de contención de ruta (C-02); afirmaciones sin evidencia en el compendio (C-06); anonimato sin prueba de fuga (P-01); buscador sin resultados (P-02); verificación de `.docx` con falso positivo (F-01); buscador con `KeyError` de motor (S-01); scripts pegados a mano (F-06) |
| Media | 13 | ver tablas §3 |
| Baja | 9 | ver tablas §3 |
| Informativa | 4 | T-02, K-02, K-03, K-04 |

**Riesgo más importante para ti:** el documento afirma "anonimato" y "10/10". El enrutamiento por Tor es real para `curl`, pero **no está probado para SearXNG**. Mientras no se pruebe, el documento induce a una falsa sensación de seguridad.

---

## 3. Hallazgos

### 3.1 Compendio — `ai_studio_code (10).js` (A1)

| ID | Sev. | Ubicación | Hallazgo | Evidencia | Recomendación |
|---|---|---|---|---|---|
| C-01 | **Alta** | L428–450 (`runSelfDiagnostics`), L449 | El autodiagnóstico imprime `✅ Autodiagnóstico completado sin errores.` **sin revisar el resultado de los tests**. Además, el test de traversal (L444) espera una excepción que nunca ocurre, porque la regex de L49 convierte `../../../etc/passwd` en `etc/passwd` dentro de `cwd`. | [EJECUTADO-SANDBOX]: un test `node:test` fallido produce `exit=1` y **a la vez** imprime el mensaje de éxito. | Ver código de reparación R-1. |
| C-02 | **Alta** | L49–51 (`safeOutputPath`) | **Bypass de contención por prefijo de cadena.** `resolved.startsWith(process.cwd())` acepta directorios hermanos cuyo nombre empieza igual (`/work/app` vs `/work/app2`). La regex de L49 solo elimina `../` al inicio, no las rutas absolutas. | [EJECUTADO-SANDBOX]: `/work/app2/secreto.txt` → **ACEPTADA**. `/work/app/../app2/x` → **ACEPTADA**. | Ver código de reparación R-1. |
| C-03 | Media | L23–30 (`process.on`) | `process.exit(1)` dentro de handlers de un módulo que se puede importar. Además, L24 y L28 imprimen solo `err.message` o `${reason}`: se pierde el stack y un objeto se muestra como `[object Object]`. | [ESTÁTICO] | Loguear `err.stack`; llamar a `process.exit` solo desde el punto de entrada CLI, no al importar. |
| C-04 | Media | L453 | `import.meta.url === \`file://${process.argv[1]}\`` falla con rutas que contienen espacios, acentos o `\` (Windows). Debe ser `pathToFileURL`. | [ESTÁTICO] | `import.meta.url === pathToFileURL(process.argv[1]).href` |
| C-05 | Baja | L11–12, L418–419 | Imports sin uso (`BorderStyle`, `UnderlineType`, `PageBreak`). L418 es una línea muerta (`const buffer = await Document.prototype.constructor ? null : null;`). L419 importa `Packer` de forma dinámica sin necesidad. | [ESTÁTICO] | Eliminar. Añadir `eslint` con `no-unused-vars` y `no-dead-code` a CI. |
| C-06 | **Alta** (credibilidad) | L4, L8, L119, L407 | Afirmaciones sin evidencia: "O(n) memoria", "0 simulación declarada", "Cifras sin fuente marcadas" (y luego cifras sin marcar), y en L407 que el handler de `uncaughtException` "evita fugas de memoria". Un handler que llama a `exit` **no evita fugas**; termina el proceso. | [ESTÁTICO] | Retirar esas frases o respaldarlas con una prueba concreta. |
| C-07 | Media | L190–200, L348–350, L193–197 | Sección II y varias filas de la matriz (p. ej. "Refusal algorítmico → modelo open-weight", "Inyección de instrucciones vía fichero de sistema") describen cómo **eludir las negativas de modelos de IA**. | [ESTÁTICO] | **Fuera de alcance para reparación.** Recomiendo retirar ese contenido del entregable. No propongo reparaciones sobre él. |
| C-08 | Media | L222, L260, L292, L296, L299 | Cifras de benchmark marcadas como "[NO VERIFICABLE]" dentro de un documento que se presenta como "auditado y verificable". Contradicción interna. | [ESTÁTICO] | Citar la fuente primaria de cada cifra o eliminarla. |

### 3.2 Documento Predator — `Operacion_Predator_SearXNG.docx` (A2)

| ID | Sev. | Ubicación | Hallazgo | Evidencia | Recomendación |
|---|---|---|---|---|---|
| P-01 | **Alta** | §1.2 (viñeta "Anonimato"), §Conclusión | Afirma que "todo el tráfico saliente de SearXNG" pasa por Tor. **No está probado para SearXNG.** Lo verificado es: (a) `curl` por el SOCKS5h responde `IsTor: true` [EJECUTADO-DISPOSITIVO]; (b) `proxies` apunta a `socks5h://127.0.0.1:9050` en `settings.yml` L33–35 [EJECUTADO-DISPOSITIVO]. La prueba de fuga **no es válida** (ver P-02). | [EJECUTADO-DISPOSITIVO] parcial | Reescribir como "configurado y probado en curl; pendiente en SearXNG". Ejecutar la prueba de fuga con control válido (R-5). |
| P-02 | **Alta** | Tabla §IV, fila "Tor SOCKS5h = Operativo" y "UI Navegador = Verificado" | El buscador **no devuelve resultados**, con Tor encendido y apagado. El log tiene `KeyError: 'duckduckgo'` en `/autocompleter` (`searxng.log`, líneas 4–23 y 24–43). El documento marca el buscador como operativo. | [EJECUTADO-DISPOSITIVO] | Documentar el estado real. Ver §3.4 para diagnóstico abierto. |
| P-03 | Media | Tabla §IV, fila "UI Navegador" | La verificación cita "Captura de pantalla final", pero **la captura no está en el documento**. Es un placeholder presentado como evidencia. | [ESTÁTICO] | Incluir la captura con fecha, o retirar la fila. |
| P-04 | Baja | §1.2, viñeta "Compilación Cruzada" | Se llama "cruzada", pero la compilación fue **nativa** en el mismo teléfono (aarch64 → aarch64). | [ESTÁTICO] + [EJECUTADO-DISPOSITIVO] (`uname -m` = aarch64) | Cambiar a "compilación nativa en aarch64". |
| P-05 | Media | §VI, última línea | "Calificación: 10/10. Cero simulación. Cero placeholders." Es autocalificación y contradice P-03 y P-01. | [ESTÁTICO] | Retirar la calificación o emitirla después de las pruebas pendientes. |
| P-06 | Media | §3.2 (botdetection) | Se desactiva `botdetection` (`ip_limit: false`, `link_token: false`) sin documentar el riesgo. Hoy está mitigado porque `bind_address` es `127.0.0.1` (settings L5, [EJECUTADO-DISPOSITIVO]). Si algún día cambia el bind, cualquiera en la red puede usar la instancia sin límite. | [EJECUTADO-DISPOSITIVO] | Documentar la dependencia: "sin botdetection, solo seguro con bind 127.0.0.1". |
| P-07 | Media | §3.2 (`limiter.toml`) | El documento atribuye la solución a `limiter.toml` con `trusted_proxies`. Pero `settings.yml` tiene `server.limiter: false`, así que ese archivo no debería tener efecto. El log sigue mostrando `ERROR:searx.botdetection: X-Forwarded-For nor X-Real-IP header is set!` (`searxng.log` L3). | [EJECUTADO-DISPOSITIVO] (log) + [ESTÁTICO] | Corregir el documento: la solución real es el bloque `botdetection`. Eliminar `limiter.toml` si no se usa, o justificar su efecto. |
| P-08 | Baja | Tabla §IV, fila "HTTP 200 OK = Verificado" | Un HTTP 200 solo prueba que el servidor responde. No prueba enrutamiento ni anonimato. | [ESTÁTICO] | Mover a "servidor responde", fuera de la sección de anonimato. |

### 3.3 Script de generación — `fix_compendio.sh` (A3)

| ID | Sev. | Ubicación | Hallazgo | Evidencia | Recomendación |
|---|---|---|---|---|---|
| F-01 | **Alta** | L190 y L192–194 | **Falso positivo en la verificación.** Comprueba que el archivo *existe*, no que se haya generado en esta ejecución. Un `.docx` viejo pasa la prueba. | [EJECUTADO-SANDBOX]: archivo de 2 días pasa `[[ -f ]]`. Con la corrección R-3, pasa solo el archivo nuevo. | Ver R-3. |
| F-02 | Media | L18–28 (`package.json`) | `"docx": "*"` sin versión fija ni lockfile. La build no es reproducible y hay riesgo de cadena de suministro. | [EJECUTADO-DISPOSITIVO]: se instaló `docx` 9.14.0 (`verificar_skill_docx.sh`). | Fijar `"docx": "9.14.0"` y versionar `package-lock.json`. |
| F-03 | Baja | L38, L56 | `mkdir` importado sin usar. El check `startsWith(dir)` de L56 tiene el mismo patrón de C-02, aunque `basename` (L51) lo mitiga. | [ESTÁTICO] | Eliminar `mkdir`. Usar la comparación de R-1 en vez de `startsWith`. |
| F-04 | Baja | L10–12 | `printf "${G}[✓] %s${X}\n"` mete variables en el formato. Un mensaje con `%` corrompe la salida. | [ESTÁTICO] | Usar `printf '%s%s%s\n' "$G" "$msg" "$X"`. |
| F-05 | Baja | L192–193 | El documento queda en almacenamiento compartido (`~/storage/downloads`), accesible por otras apps con permiso de medios. Contiene detalles del despliegue. | [EJECUTADO-DISPOSITIVO] (`-rw-rw---- media_rw`) | Decidir si el documento debe estar ahí. Si no, usar `$HOME`. |

### 3.4 Buscador SearXNG — funcionamiento (A5)

| ID | Sev. | Ubicación | Hallazgo | Evidencia | Recomendación |
|---|---|---|---|---|---|
| S-01 | **Alta** | `searxng.log` L4–23, L24–43 | `KeyError: 'duckduckgo'` en `autocomplete.py:112` (`engines['duckduckgo']`). El motor DuckDuckGo no está en el diccionario de motores cargados. Causa raíz **no confirmada**. | [EJECUTADO-DISPOSITIVO] | Diagnóstico pendiente (§5, paso D-1 y D-2). |
| S-02 | Media | `start-searxng.sh` L29 | `> "$HOME/.config/searxng/searxng.log"` **trunca el log en cada arranque**. Se pierde la evidencia de errores anteriores. (Por eso la primera revisión no encontró nada.) | [ESTÁTICO] + [EJECUTADO-DISPOSITIVO] | Usar `>>` y rotar el log por tamaño o por fecha. |
| S-03 | Media | `settings.yml` L5–7 (`limiter: false`, `public_instance: false`) | Sin limitador de tasa. Mitigado por bind local. | [EJECUTADO-DISPOSITIVO] | Igual que P-06. |
| S-04 | Media | `settings.yml` (`server.secret_key`) | Existe una `secret_key`, pero no se verificó que sea aleatoria ni que no sea la de ejemplo. | [ESTÁTICO] | Comprobar sin imprimirla: `grep -c "ultrasecretkey" ~/.config/searxng/settings.yml` (debe dar `0`). Si no es `0`, regenerar con `openssl rand -hex 32`. |
| S-05 | Baja | `settings.yml` `search.formats` (json, csv, rss) y `image_proxy: true` | Expone endpoints de API y un proxy de imágenes. Aceptable en localhost; amplía la superficie si el bind cambia. | [ESTÁTICO] | Dejar solo `html` si no se usan los otros formatos. |
| S-06 | Baja | `start-searxng.sh` (uso de `pkill -f`) | `pkill -f searx/webapp.py` coincide por patrón y puede matar otros procesos con esa cadena. | [ESTÁTICO] | Usar un patrón anclado: `pkill -f "^python searx/webapp.py"`. |

### 3.5 Procedimiento y transcripción (A4)

| ID | Sev. | Ubicación | Hallazgo | Evidencia | Recomendación |
|---|---|---|---|---|---|
| F-06 | **Alta** (proceso) | Transcripción, líneas 56–62 y 105–118 | Los scripts se armaron **pegando heredocs en `nano` y en el shell interactivo**. Hubo errores (`chdmod`, `fix_compendio.sh` inexistente, `generar.js` sin `type: module`, líneas mezcladas en la salida). Un paste corrupto puede dejar código a medio escribir. | [EJECUTADO-DISPOSITIVO] | Crear archivos con la herramienta de archivos, validar con `bash -n` o `node --check` y recién después ejecutar. |
| T-01 | Media | Transcripción, línea 121 | `cp -v "$DOC" "$ANDROID_DL" 2>/dev/null \|\| echo "[!] Copia directa no disponible"`. Oculta el error de `cp`. **Resuelto después:** `cmp` confirmó que los archivos son idénticos. | [EJECUTADO-DISPOSITIVO] | No silenciar `stderr` en verificaciones. Usar `cmp` como prueba de copia. |
| T-02 | Informativa | Transcripción, línea 14 | Se confirmó `termux-setup-storage`, que reconstruye `~/storage` ("wiping dangling files"). Sin pérdida de contenido según el mensaje. | [EJECUTADO-DISPOSITIVO] | Leer el mensaje antes de confirmar. |

### 3.6 Skill de generación DOCX (A6)

| ID | Sev. | Ubicación | Hallazgo | Evidencia | Recomendación |
|---|---|---|---|---|---|
| K-01 | Baja | `verificar_skill_docx.sh`, paso `npm install docx` | Sin versión fija ni lockfile. | [ESTÁTICO] | Igual que F-02. |
| K-02 | Informativa | `verificar_skill_docx.sh`, bloque de pruebas XML | La prueba confirma que el texto está en el XML y que el zip es válido. **No prueba que Microsoft Word abra el archivo sin error.** | [EJECUTADO-DISPOSITIVO] (0 fallos) | Para compatibilidad real, abrir el `.docx` en Word o LibreOffice (`libreoffice --headless --convert-to pdf`). |
| K-03 | Informativa | Salida de ejecución | `ExperimentalWarning: localStorage` de Node 26. No afecta el resultado. | [EJECUTADO-DISPOSITIVO] | Ignorar. |
| K-04 | Informativa | `generar_docx.mjs` | **No se ejecutó en el sandbox** (403 del registry). Solo se verificó la sintaxis. La ejecución real está en el dispositivo (0 fallos). | [EJECUTADO-SANDBOX] (`node --check`) | Ninguna acción; se documenta la limitación. |

---

## 4. Lo que sí funciona (verificado)

- **Tor responde a `curl`:** `IsTor: true` [EJECUTADO-DISPOSITIVO].
- **Enrutamiento de Wikipedia por Tor:** HTTP 200 vía Tor en 1.3 s y HTTP 200 directo [EJECUTADO-DISPOSITIVO].
- **DuckDuckGo bloquea salidas de Tor:** HTTP 403 vía Tor [EJECUTADO-DISPOSITIVO]. Es un límite externo del que depende el buscador.
- **Bind local:** `bind_address: "127.0.0.1"` [EJECUTADO-DISPOSITIVO].
- **Proxy configurado:** `socks5h://127.0.0.1:9050` en `all://` [EJECUTADO-DISPOSITIVO]. `socks5h` es la elección correcta porque el DNS también sale por Tor.
- **Skill DOCX:** 0 fallos; `docx` 9.14.0; archivo de 10 611 bytes; zip íntegro; texto y metadatos presentes [EJECUTADO-DISPOSITIVO].
- **Documento Predator:** versión de SearXNG `2026.10.25+54ca1d9cf` coincide con la captura y con el documento [EJECUTADO-DISPOSITIVO].
- **Reparaciones del esquema YAML (`extra_proxy_timeout`), del `botdetection` y del `doi_resolvers`:** diagnósticos basados en errores reales del log, bien documentados.

---

## 5. Diagnóstico abierto del buscador (S-01 / P-02)

**Hipótesis descartadas durante la sesión (con evidencia):**

- *"Falta `use_default_settings`"*: **descartada.** `settings.yml` sí lo tiene (`true`).
- *"Timeout de 10 s"*: **no sostenida.** El problema es un `KeyError`, no un timeout.
- *"Tor bloqueado en general"*: **descartada.** Wikipedia responde por Tor.
- *"Fuga directa"*: **no evaluable todavía.** Sin motores cargados, la prueba no tiene control válido.

**Hipótesis vigente:** `outgoing.using_tor_proxy: true` podría estar haciendo que SearXNG **no cargue** motores que no soportan Tor. Esto explicaría el `KeyError`. **No está confirmado.**

**Pasos pendientes para cerrarlo** (ninguno modifica la configuración):

| Paso | Comando | Qué confirma |
|---|---|---|
| D-1 | `curl -s http://127.0.0.1:8888/config \| python -c "import sys,json; d=json.load(sys.stdin); print(len(d.get('engines',[])))"` | Cuántos motores hay cargados. `0` = ninguno. |
| D-2 | `grep -rn "tor_disabled\|using_tor_proxy" ~/searxng-src/searx/ --include=*.py \| head -n 20` | Si `using_tor_proxy` excluye motores del arranque. |

**Prueba de fuga válida (R-5)**, solo después de que haya motores cargados y Wikipedia responda por la instancia:

1. Con Tor encendido, buscar "test" → debe haber resultados (control).
2. Apagar Tor (`pkill -f "tor -f .*torrc"`) y buscar de nuevo.
   - Resultados sin Tor → **fuga directa** → fallo.
   - Sin resultados y errores de conexión a `127.0.0.1:9050` en el log → **falla cerrada** → pasa.
3. Reencender con `~/.shortcuts/start-searxng.sh`.

---

## 6. Recomendaciones de reparación (código probado)

### R-1 — Contención de ruta (corrige C-02, F-03)

**Probado en sandbox** (`node --test`, 3/3 pasan):

```js
import { resolve, normalize, basename, dirname } from "node:path";

const cwd = process.cwd();
export const safeOutputPath = (filename) => {
  const name = basename(normalize(String(filename)));
  if (!name || name === "." || name === "..") throw new Error("nombre inválido");
  const resolved = resolve(cwd, name);
  if (dirname(resolved) !== cwd) throw new Error("ruta fuera de cwd: bloqueada");
  return resolved;
};
```

Resultado probado: `../../../etc/passwd` → `cwd/passwd` (contenido). `/work/app2/secreto.txt` → `cwd/secreto.txt` (contenido). `""` → rechazado.

### R-2 — Autodiagnóstico que reporta bien (corrige C-01)

**Probado en sandbox:** el mensaje de éxito solo se imprime si todos los tests pasan, y el exit code refleja el resultado.

```js
// Usa safeOutputPath de R-1 (mismo archivo o importado).
import test from "node:test";
import assert from "node:assert/strict";

test("traversal queda contenido dentro de cwd", () => {
  assert.equal(safeOutputPath("../../../etc/passwd"), resolve(process.cwd(), "passwd"));
});
test("ruta absoluta hermana queda contenida", () => {
  assert.equal(safeOutputPath("/work/app2/secreto.txt"), resolve(process.cwd(), "secreto.txt"));
});
test("nombre vacío rechazado", () => {
  assert.throws(() => safeOutputPath(""), Error);
});
```

Ejecutar con `node --test archivo.mjs; echo "exit=$?"`. El mensaje de éxito debe mostrarse solo si `exit=0`.

### R-3 — Verificación de frescura del `.docx` (corrige F-01)

**Probado en sandbox:** la verificación ahora exige un archivo creado después del inicio de la ejecución.

```bash
# OUT, LOG y die vienen de fix_compendio.sh
MARK="$(mktemp)"                       # marca de tiempo de inicio
rm -f "$OUT"                           # eliminar el resultado anterior
node generar.mjs >> "$LOG" 2>&1 || die "Ejecución node falló."
[[ -f "$OUT" && "$OUT" -nt "$MARK" ]] || die "El .docx no se generó en esta ejecución."
rm -f "$MARK"
```

### R-4 — Pin de dependencias (corrige F-02, K-01)

```bash
npm install docx@9.14.0 --save-exact
# versionar package.json y package-lock.json
```

### R-5 — Arranque sin pérdida de logs (corrige S-02)

**No ejecutado en el sandbox** (el script es específico de tu Termux). Cambio mínimo en `start-searxng.sh` L29:

```bash
python searx/webapp.py >> "$HOME/.config/searxng/searxng.log" 2>&1 &
```

Agregar rotación: si el log supera 5 MB, moverlo a `searxng.log.1` antes de arrancar.

### R-6 — Verificar la clave del servidor (corrige S-04)

```bash
grep -c "ultrasecretkey" ~/.config/searxng/settings.yml   # debe dar 0
```

Si no da 0, regenerar: `openssl rand -hex 32` y reemplazar el valor en `settings.yml`. No imprimir la clave en el chat.

---

## 7. Dolores de cabeza futuros

| Riesgo | Por qué | Mitigación |
|---|---|---|
| Degradación del buscador por bloqueo de Tor | DuckDuckGo ya responde 403 a Tor; otros motores harán lo mismo. | Usar motores que acepten Tor, y documentar cuáles. |
| Actualizaciones que rompen el arranque | Dependencias sin congelar (`msgspec`, `typing_extensions`) y SearXNG por commit. | Congelar `requirements` y actualizar en una rama de prueba. |
| Cambio de UID de Termux | El UID fue `u0_a374`, `u0_a273` y después `10374`. Un UID fijo en un documento queda falso. | Medir siempre con `id -u` en tiempo de ejecución. |
| Logs que se pierden | S-02. | R-5. |
| Documento desfasado | Ya hay contradicciones entre el documento y la configuración (P-01, P-07). | Revisión del documento después de cada cambio de configuración. |
| Scripts pegados en el teléfono | F-06. | Crear archivos con la herramienta de archivos y validarlos antes de ejecutar. |

---

## 8. Correcciones a mis respuestas anteriores

Para que el informe sea honesto, corrijo tres cosas que dije durante la sesión:

1. Dije que faltaba `use_default_settings`. **Estaba mal:** el archivo sí lo tiene.
2. Dije que la prueba de fuga "no mostraba fuga". **No era válida** porque no había motores cargados, y así lo corregí después.
3. Dije que el problema podía ser un timeout de 10 s. **Esa hipótesis no se sostuvo** frente al `KeyError`.

---

## 9. Calificación

| Componente | Calificación | Justificación |
|---|---|---|
| Skill DOCX (`generar_docx.mjs` + verificador) | **8/10** | Funciona en el dispositivo con 0 fallos. Le faltan pin de versión y prueba de compatibilidad con Word (K-01, K-02). |
| Compendio (`ai_studio_code (10).js`) | **3/10** | Self-test engañoso (C-01), bypass de ruta (C-02) y contenido fuera de alcance (C-07). |
| Documento Predator | **5/10** | Buena narrativa técnica con diagnósticos reales, pero afirma anonimato y verificación que no están probados (P-01, P-03, P-05). |
| Despliegue SearXNG | **4/10** | Tor y proxy bien configurados, pero el buscador no devuelve resultados (S-01). |

**[CALIFICACIÓN FINAL: 5/10]** — El trabajo de diagnóstico es sólido y la skill funciona. El buscador no funciona y el documento de despliegue afirma más de lo probado.

**[LECCIÓN CLAVE: un componente que "arranca" y responde HTTP 200 no está operativo; hay que probar la función que se afirma, con un control que pueda fallar.]**
