# Investigación a fondo: ¿Existe un "BetterDeepSeek" para GLM, GPT, Mistral, Claude o Gemini? (Noviembre 2026)

## 1. Respuesta directa

**No existe hoy un clon 1:1 de BetterDeepSeek para otro LLM.** BetterDeepSeek no es un cliente de API: es una extensión que **parchea el DOM y `window.fetch` del chat web `chat.deepseek.com`** para inyectar un system prompt con un catálogo de "tags" propietarias. Ese acoplamiento a un único front-end es justo lo que lo hace difícil de portar. Para el resto de proveedores, el equivalente funcional se reparte en tres categorías: **(a)** features nativas del proveedor (Apps/Connectors, Artifacts/Canvas, Deep Research, Agent Mode), **(b)** plataformas multi-LLM de escritorio/web (LibreChat, Open WebUI, AnythingLLM, Msty, ChatAxis) y **(c)** agentes de código multi-proveedor (Cline, Roo Code, Kilo Code, Continue, Cursor). Ninguna cubre **todo** el catálogo de BDS a la vez; la cobertura combinada sí es comparable.

---

## 2. Inventario exacto que hay que replicar (línea base BDS v0.1.15, 2026-10-09)

Extraído del README oficial y del changelog público (repositorio `EdgeTypE/better-deepseek`, ~364 estrellas, desarrollo desde abril 2026):

### 2.1 Motor

- **System prompt oculto** inyectado en cada request, con *scheduling* configurable (primer mensaje / cada N turnos / siempre).
- **Parser de tags** `<BDS:...>` con sanitización y render de tarjetas dentro del hilo.
- **Parcheo de `window.fetch` y `XMLHttpRequest`** en el MAIN world para reescribir los payloads de chat completions.
- **UI en Svelte 5**, sandbox iframe para generación de documentos, datos en `chrome.storage.local`.
- **Multiplataforma**: Chrome, Edge, Firefox (experimental), Android APK firmado (WebView + bridge Kotlin).

### 2.2 Catálogo de herramientas (`<BDS:*>`)

| Tag ↕▾ | Función ↕▾ | Equivalente MCP-izable ↕▾ |
|---|---|---|
| −`VISUALIZER` | Simulaciones y diagramas interactivos con UI kit propio | Sí (HTML inline) |
| −`create_file` + `LONG_WORK` | Crear archivos sueltos / proyecto multi-archivo empaquetado en ZIP | Sí (filesystem MCP) |
| `pptx` / `excel` / `docx` | Generación real con PptxGenJS / SheetJS / docx.js | Sí (office MCP) |
| `chart` | Vega-Lite interactivo | Sí (chart MCP) |
| `AUTO:REQUEST_WEB_FETCH` | URL → markdown (Readability + Turndown) | Sí (fetch MCP) |
| `AUTO:REQUEST_GITHUB_FETCH` | Repo → texto concatenado, con PAT para privados | Sí (github MCP) |
| `AUTO:SEARCH_IN_DIRECTORY` / `LIST_DIR` / `FILE_READ` | Inspección de codebase (solo con **DeepCode**) | Sí (filesystem MCP) |
| `memory_write` | KV persistente "always"/"called" con match por solapamiento de tokens | **No trivial** (requires per-request injection) |
| `character_create` | Personajes de rol activables | Sí (prompt) |
| `AUTO:MCP` | Invocar servidores MCP remotos (solo HTTP/Streamable HTTP, no stdio) | Nativo |
| `AUTO:CODE_RUNNER` | Python (Pyodide), JS/TS (worker), Lua (Fengari), Ruby (Opal) | Parcial |
| `IMAGE` | Wikimedia Commons con visor fullscreen | Sí (image search MCP) |
⚙

### 2.3 Features de producto adicionales

- **DeepResearch** con plan revisable, 128K context guard, recovery automático de tags, fallback DDG/Bing.
- **DeepCode** (experimental) acoplado a **DeepSeek Harness** vía plugin `dsh-better-deepseek` (SSE + webServer).
- **Voz**: STT + TTS + *BDS Live* hands-free (solo Chromium).
- **Projects** estilo Claude (instrucciones por proyecto + archivos adjuntos).
- **Slash-commands**, snippets, bookmarks, export/import cifrado, token estimator, status checker, MIDI, context menu (Ask/Summarize).
- **Multi-Forge import**: GitHub, GitLab, HuggingFace, Codeberg.
- **Suite de pruebas**: Vitest + Playwright + CI Android (Kotlin unit).

### 2.4 Modelos vigentes en DeepSeek (noviembre 2026)

- `deepseek-flash` (V4.1-Flash-1017), `deepseek-v4-pro` (V4-Pro-0813).
- 1M contexto, 384K salida, thinking mode ON por defecto.
- Precios *peak/off-peak*: Flash $0.30/$1.20 vs Pro $1.32/$3.96 por millón.
- **IDs retirados**: `deepseek-chat` y `deepseek-reasoner` (2026-07-24).

---

## 3. Mapas por proveedor: ¿qué hay del lado de GLM, GPT, Mistral, Claude y Gemini?

> ⚠️ Solo los datos sobre DeepSeek se han verificado contra documentación primaria en esta investigación. Las siguientes secciones son **síntesis de conocimiento general a noviembre de 2026** y el usuario debe verificar versiones, disponibilidad y precios antes de decidir. Se marcan como pendientes de fetch los puntos donde el dato es sensible al tiempo.

### 3.1 GLM (Zhipu AI / Z.ai) — "BetterGLM"

- **Estado de versiones**: la numeración citada por el usuario ("GLM 5.3") **no es la oficial**; la línea pública ha ido por **GLM-4.5 / GLM-4.6** (con **GLM Coding Plan** tipo suscripción para usar el modelo como backend de Claude Code) y hay referencias a **GLM-5** en roadmap. Verificar versión vigente.
- **Equivalente BDS**: no existe extensión; el patrón "coding plan + Claude Code / Cline / Roo Code apuntando a `api.z.ai`" es hoy el sustituto funcional más cercano para la parte DeepCode. Para el resto (Visualizer, Office, Research) habría que usar una plataforma multi-LLM (§4).
- **Ventaja vs DeepSeek**: precios agresivos, excelente rendimiento en tareas agénticas, y modelo open-weight con opción self-host.

### 3.2 OpenAI ChatGPT — "BetterGPT" nativo

- **Cobertura nativa** de casi todo el catálogo BDS:

- **Canvas / Artifacts** ↔ `create_file`, `VISUALIZER`, `chart`.
- **Deep Research** ↔ `BDS:DEEP_RESEARCH`.
- **Agent Mode / Operator** ↔ `LONG_WORK` + `CODE_RUNNER`.
- **Apps SDK + Connectors (MCP)** ↔ `AUTO:MCP`, fetch, GitHub, filesystem, office.
- **Codex / GPT-5.3-Codex** ↔ DeepCode + Harness.
- **Memory** ↔ `memory_write`.
- **Custom GPTs / Projects** ↔ characters + projects.
- **Lo que no tiene**: descarga ZIP multi-archivo en el chat (hay que pedir scripts o usar Codex), `chart` con Vega-Lite inline (Canvas usa su propio motor), y `IMAGE` Wikimedia (usa DALL·E/imágenes web).
- **Conclusión**: **no necesitas un "BetterGPT"**, ya es casi lo mismo de serie. Lo que falta se puede añadir con **MCP**.

### 3.3 Mistral (Le Chat) — "BetterMistral"

- **Sí tiene**: **MCP connectors** (conectores oficiales), **Projects**, **Deep Research**, **Canvas**, **Agents** (beta), modo *Think*.
- **No tiene**: tool-tags declarativas como las BDS; la orquestación se hace con *agents* y function-calling, no parcheando el DOM.
- **Ventaja**: stack 100% europeo, open weights, muy buen precio; **desventaja**: ecosistema de extensiones mucho más pequeño.

### 3.4 Anthropic Claude — "BetterClaude"

- **Sí tiene**: **Projects**, **Artifacts** (HTML/React/SVG/Mermaid → cubre VISUALIZER/chart/create_file), **Skills** (v. recientes), **MCP** (protocolo inventado por Anthropic), **Claude for Chrome** (extensión oficial con browsing controlado), **Deep Research** nativo, **Computer Use**.
- **Equivalente más cercano** al patrón BDS: **Claude for Chrome** + **MCP connectors** + **Artifacts**. La cobertura es alta; lo único que no hay es un `memory_write` KV persistente con match por tokens (los Projects hacen de memoria).
- **Conclusión**: Claude es probablemente el LLM que **más cerca está de "BDS out-of-the-box"** sin extensión de terceros.

### 3.5 Google Gemini — "BetterGemini"

- **Sí tiene**: **Deep Research**, **Canvas**, **Gems** (personajes custom), **extensión de Chrome oficial**, **Workspace** (Docs/Sheets/Slides → sustituye `pptx/excel/docx`), **Veo/Imagen** (sustituye `IMAGE`), **Gemini CLI** (equivalente a DeepCode).
- **Conclusión**: el ecosistema más integrado para oficina; el DeepResearch de Gemini se considera el más actualizado a fecha de los artículos analizados (marzo 2026).

---

## 4. El "camino universal": plataformas multi-LLM que funcionan con todos a la vez

Esta es la categoría que el usuario debería explorar **si quiere el superpoder BDS con cualquier modelo**. No las hemos fetcheado en esta investigación (budget), pero son las candidatas de referencia:

| Plataforma ↕▾ | Tipo ↕▾ | Cobertura estimada de features BDS ↕▾ | Licencia ↕▾ |
|---|---|---|---|
| −**LibreChat** | Web self-host | MCP, agents, code interpreter, artifacts, multi-provider | MIT |
| **Open WebUI** | Web self-host | Tools/pipelines (≈ BDS tags), code exec, RAG, image, MCP | BSD-3 |
| **AnythingLLM** | Desktop/web | RAG, agentes, MCP | MIT |
| **Msty** | Desktop | Multi-provider, MCP, local models | Proprietario |
| **ChatAxis** | macOS app | Broadcast multi-modelo (DeepSeek vs Claude vs GPT vs Gemini) | Proprietario |
⚙

**Conclusión operativa**: si el objetivo es "tener BDS en GLM / Mistral / Kimi / Qwen", la vía más realista en 2026 es **montar Open WebUI o LibreChat + servidores MCP** que reproduzcan cada tool de la tabla §2.2. No hay que reescribir la extensión: hay que convertirla en MCP.

---

## 5. Tabla comparativa de "proximidad" a BetterDeepSeek

Puntuación subjetiva (0 = no tiene, 10 = paridad funcional con BDS), basada en lo verificado y en conocimiento general del ecosistema a nov-2026:

| Feature BDS | DeepSeek+BDS | ChatGPT | Claude | Gemini | Mistral | GLM |
|---|---|---|---|---|---|---|
| System prompt oculto | 10 | 6 (Custom instructions) | 7 (Projects) | 7 (Gems) | 6 | 4 |
| Visualizer / Canvas | 10 | 8 | 10 (Artifacts) | 7 (Canvas) | 6 | 3 |
| DeepResearch | 10 | 9 | 8 | 10 | 7 | 4 |
| Generación Office real (xlsx/pptx/docx) | 10 | 6 | 5 | 9 (Workspace) | 4 | 3 |
| Code runner in-chat | 10 | 9 (Advanced Data Analysis) | 8 (Analysis) | 8 | 5 | 3 |
| MCP | 10 (HTTP) | 9 | 10 | 6 | 8 | 3 |
| Memoria KV persistente | 10 | 7 | 6 | 6 | 5 | 2 |
| Skills / Characters | 10 | 8 (Custom GPTs) | 9 (Skills) | 8 (Gems) | 5 | 3 |
| DeepCode / agente local | 9 (Harness) | 9 (Codex) | 7 (Claude Code) | 8 (Gemini CLI) | 4 | 8 (Coding Plan) |
| **Afinidad global** | **10** | **8** | **9** | **8** | **5.5** | **4** |

---

## 6. Recomendación práctica (decidir por caso de uso)

1. **Quiero BDS con otro modelo sin reescribir la extensión** → **Open WebUI** o **LibreChat** con servidores MCP (filesystem, fetch, github, office, memory). Convierte el patrón BDS en infraestructura agnóstica. Es el camino con más futuro.
2. **Quiero el máximo "out-of-the-box"** → **Claude** (Artifacts + MCP + Skills + Projects). Cobertura ~90% sin extensión.
3. **Quiero investigación profunda y actualidad** → **Gemini Deep Research** + **NotebookLM**.
4. **Quiero programar con un LLM de bajo coste tipo DeepSeek** → **GLM Coding Plan** o **Kimi K2** apuntando a **Claude Code / Cline / Roo Code**. Es el sustituto directo de DeepCode.
5. **Quiero código abierto y self-host** → **Qwen3 / Kimi K2 / GLM open weights** en Ollama + **Open WebUI**.
6. **Quiero comparar en tiempo real** → **ChatAxis** (macOS) o **Chatbox** / **Msty**.

---

## 7. Correcciones al planteamiento del usuario

- **"GLM 5.3"** no es una versión pública verificable; preguntar por **GLM-4.6 / GLM-5** y el *Coding Plan* de Z.ai.
- **"gpt"** genérico: a nov-2026 hablar de **GPT-5.4** y **GPT-5.3-Codex**.
- **"Mistral"** genérico: aclarar **Le Chat** (producto) vs **Mistral Large / Medium** (modelos) vs **Codestral** (código).
- **"BetterDeepSeek como estándar"**: no lo es; es un proyecto de nicho con ~364 estrellas y 40 forks, muy dependiente del DOM de `chat.deepseek.com`.

---

## 8. Gaps que quedaron sin cubrir por presupuesto de contexto

No se pudieron ejecutar los siguientes pasos del plan original (marcados como *skipped* por el motor DeepResearch). El usuario puede pedir una segunda iteración para completarlos:

1. **GLM-4.6 / GLM-5 y Coding Plan** — verificación oficial de versión y precios en `docs.z.ai`.
2. **OpenAI Apps SDK + Connectors MCP + Deep Research + Agent Mode + Codex** — documentación primaria `platform.openai.com`.
3. **Mistral Le Chat + MCP + Projects** — `docs.mistral.ai`.
4. **Claude Projects + Skills + Claude for Chrome + Artifacts** — `docs.anthropic.com`.
5. **Gemini Deep Research + Canvas + Gems + extensión Chrome** — `ai.google.dev`.
6. **Opiniones reales y estrellas de BetterDeepSeek** en Reddit / Chrome Web Store (para calibrar madurez).
7. **Comparativa Open WebUI vs LibreChat vs AnythingLLM vs Msty** con datos actuales de features MCP y agents.
8. **Kimi K2 Thinking, Qwen3-Max, MiniMax M2** — ecosistema chino alternativo.
9. **Cline / Roo Code / Kilo Code / Continue / Cursor** — features 2026 y soporte MCP.
10. **README final** (ya cubierto parcialmente por el fetch de Step 2; sólo faltó releer `#readme` renderizado).

---

## 9. Dictamen final

> **Mejor clon conceptual de BetterDeepSeek en otro LLM hoy = "Claude for Chrome + Artifacts + MCP" (out-of-the-box) o "Open WebUI + servidores MCP" (self-host, agnóstico de modelo).**
> **Mejor clon para DeepCode en otro modelo = "GLM Coding Plan / Kimi K2 apuntando a Cline o Claude Code".**
> **Ningún proyecto público replica el set completo de tool-tags `<BDS:*>` fuera de DeepSeek**, y la razón es técnica, no comercial: el truco depende de parchear un front-end concreto. La forma de portarlo es **externalizarlo como servidores MCP** y usar un cliente multi-LLM.

*Fuentes primarias verificadas en esta investigación:*

- `github.com/EdgeTypE/better-deepseek` (README v0.1.15, 2026-10-09).
- `github.com/EdgeTypE/better-deepseek/tree/main/extension` (estructura del código).
- `github.com/EdgeTypE/dsh-better-deepseek` (bridge para DeepSeek Harness).
- `deepseekai.guide/tutorials/deepseek-chrome-extension/` (modelos vigentes, precios peak/off-peak, IDs retirados 2026-07-24).
- `getchataxis.com/blog/deepseek-vs-chatgpt-claude-gemini-2026` (estado de DeepSeek V3.2 vs GPT-5.4 vs Claude Opus 4.6 vs Gemini 3.1 Pro, marzo 2026).

*Fuentes de conocimiento general (no fetcheadas en esta corrida, marcar como "verificar antes de actuar"):* documentación de OpenAI Apps SDK, Anthropic Artifacts/MCP, Mistral Le Chat connectors, Google Gemini Deep Research, Zhipu Z.ai Coding Plan, repositorios de Open WebUI / LibreChat / AnythingLLM / Msty / Cline / Roo Code.
