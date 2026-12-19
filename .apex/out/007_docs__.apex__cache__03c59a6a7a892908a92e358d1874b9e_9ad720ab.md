# docs/.apex/cache/03c59a6a7a892908a92e358d1874b9e2cbe298c4a44f55b6c1639c36e38f484b.txt

- Unidades analizadas: 45
- Bytes: 14160 · SHA256: `03c59a6a7a892908a92e358d1874b9e2cbe298c4a44f55b6c1639c36e38f484b`
- Score maximo: 8.4000 · PROC=5 COND=9 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L60) > ⚠️ Solo los datos sobre DeepSeek se han verificado contra documentación primaria en esta investigación
- (L114) **Conclusión operativa**: si el objetivo es "tener BDS en GLM / Mistral / Kimi / Qwen", la vía más realista en 2026 es **montar Open WebUI o LibreChat + servidores MCP** que reproduzcan cada tool de la tabla §2.2
- (L90) - **Sí tiene**: **Projects**, **Artifacts** (HTML/React/SVG/Mermaid → cubre VISUALIZER/chart/create_file), **Skills** (v
- (L5) **No existe hoy un clon 1:1 de BetterDeepSeek para otro LLM.** BetterDeepSeek no es un cliente de API: es una extensión que **parchea el DOM y `window.fetch` del chat web `chat.deepseek.com`** para inyectar un system prompt con un catálog
- (L72) - **Canvas / Artifacts** ↔ `create_file`, `VISUALIZER`, `chart`

## 2. Nucleos rankeados

### 2.1 [L60] score 8.4000 · RARO,DEF,PROC,COND,NUM

> > ⚠️ Solo los datos sobre DeepSeek se han verificado contra documentación primaria en esta investigación. Las siguientes secciones son **síntesis de conocimiento general a noviembre de 2026** y el usuario debe verificar versiones, disponibilidad y precios antes de decidir. Se marcan como pendientes de fetch los puntos donde el dato es sensible al tiempo.

### 2.2 [L114] score 8.4000 · RARO,DEF,PROC,COND,NUM

> **Conclusión operativa**: si el objetivo es "tener BDS en GLM / Mistral / Kimi / Qwen", la vía más realista en 2026 es **montar Open WebUI o LibreChat + servidores MCP** que reproduzcan cada tool de la tabla §2.2. No hay que reescribir la extensión: hay que convertirla en MCP.

### 2.3 [L90] score 7.7000 · RARO,DEF,PROC,COND

> - **Sí tiene**: **Projects**, **Artifacts** (HTML/React/SVG/Mermaid → cubre VISUALIZER/chart/create_file), **Skills** (v. recientes), **MCP** (protocolo inventado por Anthropic), **Claude for Chrome** (extensión oficial con browsing controlado), **Deep Research** nativo, **Computer Use**. - **Equivalente más cercano** al patrón BDS: **Claude for Chrome** + **MCP connectors** + **Artifacts**. La cobertura es alta; lo único que no hay es un `memory_write` KV persistente con match por tokens (los Projects hacen de memoria). - **Conclusión**: Claude es probablemente el LLM que **más cerca está de "BDS out-of-the-box"** sin extensión de terceros.

### 2.4 [L5] score 7.4000 · RARO,DEF,COND,NUM

> **No existe hoy un clon 1:1 de BetterDeepSeek para otro LLM.** BetterDeepSeek no es un cliente de API: es una extensión que **parchea el DOM y `window.fetch` del chat web `chat.deepseek.com`** para inyectar un system prompt con un catálogo de "tags" propietarias. Ese acoplamiento a un único front-end es justo lo que lo hace difícil de portar. Para el resto de proveedores, el equivalente funcional se reparte en tres categorías: **(a)** features nativas del proveedor (Apps/Connectors, Artifacts/Canvas, Deep Research, Agent Mode), **(b)** plataformas multi-LLM de escritorio/web (LibreChat, Open WebUI, AnythingLLM, Msty, ChatAxis) y **(c)** agentes de código multi-proveedor (Cline, Roo Code, Kilo Code, Continue, Cursor). Ninguna cubre **todo** el catálogo de BDS a la vez; la cobertura combinada sí es comparable.

### 2.5 [L72] score 7.3000 · RARO,DEF,PROC,NUM

> - **Canvas / Artifacts** ↔ `create_file`, `VISUALIZER`, `chart`. - **Deep Research** ↔ `BDS:DEEP_RESEARCH`. - **Agent Mode / Operator** ↔ `LONG_WORK` + `CODE_RUNNER`. - **Apps SDK + Connectors (MCP)** ↔ `AUTO:MCP`, fetch, GitHub, filesystem, office. - **Codex / GPT-5.3-Codex** ↔ DeepCode + Harness. - **Memory** ↔ `memory_write`. - **Custom GPTs / Projects** ↔ characters + projects. - **Lo que no tiene**: descarga ZIP multi-archivo en el chat (hay que pedir scripts o usar Codex), `chart` con Vega-Lite inline (Canvas usa su propio motor), y `IMAGE` Wikimedia (usa DALL·E/imágenes web). - **Conclusión**: **no necesitas un "BetterGPT"**, ya es casi lo mismo de serie. Lo que falta se puede añadir con **MCP**.

### 2.6 [L139] score 6.8000 · RARO,DEF,NUM,ESTRUCT

> 1. **Quiero BDS con otro modelo sin reescribir la extensión** → **Open WebUI** o **LibreChat** con servidores MCP (filesystem, fetch, github, office, memory). Convierte el patrón BDS en infraestructura agnóstica. Es el camino con más futuro. 2. **Quiero el máximo "out-of-the-box"** → **Claude** (Artifacts + MCP + Skills + Projects). Cobertura ~90% sin extensión. 3. **Quiero investigación profunda y actualidad** → **Gemini Deep Research** + **NotebookLM**. 4. **Quiero programar con un LLM de bajo coste tipo DeepSeek** → **GLM Coding Plan** o **Kimi K2** apuntando a **Claude Code / Cline / Roo Code**. Es el sustituto directo de DeepCode. 5. **Quiero código abierto y self-host** → **Qwen3 / Kimi K2 / GLM open weights** en Ollama + **Open WebUI**. 6. **Quiero comparar en tiempo real** → **ChatAxis** (macOS) o **Chatbox** / **Msty**.

### 2.7 [L9] score 6.3258 · RARO,PROC,NUM,ESTRUCT

> ## 2. Inventario exacto que hay que replicar (línea base BDS v0.1.15, 2026-10-09)

### 2.8 [L103] score 6.2000 · RARO,DEF,COND

> Esta es la categoría que el usuario debería explorar **si quiere el superpoder BDS con cualquier modelo**. No las hemos fetcheado en esta investigación (budget), pero son las candidatas de referencia:

### 2.9 [L176] score 6.0000 · RARO,DEF,NUM

> > **Mejor clon conceptual de BetterDeepSeek en otro LLM hoy = "Claude for Chrome + Artifacts + MCP" (out-of-the-box) o "Open WebUI + servidores MCP" (self-host, agnóstico de modelo).** > **Mejor clon para DeepCode en otro modelo = "GLM Coding Plan / Kimi K2 apuntando a Cline o Claude Code".** > **Ningún proyecto público replica el set completo de tool-tags `<BDS:*>` fuera de DeepSeek**, y la razón es técnica, no comercial: el truco depende de parchear un front-end concreto. La forma de portarlo es **externalizarlo como servidores MCP** y usar un cliente multi-LLM.

### 2.10 [L64] score 5.8000 · RARO,DEF,NUM

> - **Estado de versiones**: la numeración citada por el usuario ("GLM 5.3") **no es la oficial**; la línea pública ha ido por **GLM-4.5 / GLM-4.6** (con **GLM Coding Plan** tipo suscripción para usar el modelo como backend de Claude Code) y hay referencias a **GLM-5** en roadmap. Verificar versión vigente. - **Equivalente BDS**: no existe extensión; el patrón "coding plan + Claude Code / Cline / Roo Code apuntando a `api.z.ai`" es hoy el sustituto funcional más cercano para la parte DeepCode. Para el resto (Visualizer, Office, Research) habría que usar una plataforma multi-LLM (§4). - **Ventaja vs DeepSeek**: precios agresivos, excelente rendimiento en tareas agénticas, y modelo open-weight con opción self-host.

### 2.11 [L150] score 5.8000 · RARO,DEF,NUM

> - **"GLM 5.3"** no es una versión pública verificable; preguntar por **GLM-4.6 / GLM-5** y el *Coding Plan* de Z.ai. - **"gpt"** genérico: a nov-2026 hablar de **GPT-5.4** y **GPT-5.3-Codex**. - **"Mistral"** genérico: aclarar **Le Chat** (producto) vs **Mistral Large / Medium** (modelos) vs **Codestral** (código). - **"BetterDeepSeek como estándar"**: no lo es; es un proyecto de nicho con ~364 estrellas y 40 forks, muy dependiente del DOM de `chat.deepseek.com`.

### 2.12 [L1] score 5.4000 · RARO,NUM,ESTRUCT

> # Investigación a fondo: ¿Existe un "BetterDeepSeek" para GLM, GPT, Mistral, Claude o Gemini? (Noviembre 2026)

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L90) score 7.7000 · RARO,DEF,PROC,COND — - **Sí tiene**: **Projects**, **Artifacts** (HTML/React/SVG/Mermaid → cubre VISUALIZER/chart/create_file), **Skills** (v
- (L103) score 6.2000 · RARO,DEF,COND — Esta es la categoría que el usuario debería explorar **si quiere el superpoder BDS con cualquier modelo**
- (L188) score 4.5000 · RARO,COND — *Fuentes de conocimiento general (no fetcheadas en esta corrida, marcar como "verificar antes de actuar"):* documentación de OpenAI Apps SDK, Anthropic Artifacts/MCP, Mistral Le Chat connectors, Google Gemini Deep Research, Zhipu Z.ai Codi
- (L23) score 4.3000 · RARO,COND — | Tag ↕▾ | Función ↕▾ | Equivalente MCP-izable ↕▾ | |---|---|---| | −`VISUALIZER` | Simulaciones y diagramas interactivos con UI kit propio | Sí (HTML inline) | | −`create_file` + `LONG_WORK` | Crear archivos sueltos / pro
- (L159) score 3.2000 · RARO — No se pudieron ejecutar los siguientes pasos del plan original (marcados como *skipped* por el motor DeepResearch)

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L9] ## 2. Inventario exacto que hay que replicar (línea base BDS v0.1.15, 2026-10-09)
2. [L60] > ⚠️ Solo los datos sobre DeepSeek se han verificado contra documentación primaria en esta investigación. Las siguientes secciones son **síntesis de conocimiento general a noviembre de 2026** y el usuario debe verificar versiones, disponibilidad y precios antes de decidir. Se marcan como pendientes de fetch los puntos donde el dato es sensible al tiempo.
3. [L72] - **Canvas / Artifacts** ↔ `create_file`, `VISUALIZER`, `chart`. - **Deep Research** ↔ `BDS:DEEP_RESEARCH`. - **Agent Mode / Operator** ↔ `LONG_WORK` + `CODE_RUNNER`. - **Apps SDK + Connectors (MCP)** ↔ `AUTO:MCP`, fetch, GitHub, filesystem, office. - **Codex / GPT-5.3-Codex** ↔ DeepCode + Harness. - **Memory** ↔ `memory_write`. - **Custom GPTs / Projects** ↔ characters + projects. - **Lo que no tiene**: descarga ZIP multi-archivo en el chat (hay que pedir scripts o usar Codex), `chart` con Vega-Lite inline (Canvas usa su propio motor), y `IMAGE` Wikimedia (usa DALL·E/imágenes web). - **Conclusión**: **no necesitas un "BetterGPT"**, ya es casi lo mismo de serie. Lo que falta se puede añadir con **MCP**.
4. [L90] - **Sí tiene**: **Projects**, **Artifacts** (HTML/React/SVG/Mermaid → cubre VISUALIZER/chart/create_file), **Skills** (v. recientes), **MCP** (protocolo inventado por Anthropic), **Claude for Chrome** (extensión oficial con browsing controlado), **Deep Research** nativo, **Computer Use**. - **Equivalente más cercano** al patrón BDS: **Claude for Chrome** + **MCP connectors** + **Artifacts**. La cobertura es alta; lo único que no hay es un `memory_write` KV persistente con match por tokens (los Projects hacen de memoria). - **Conclusión**: Claude es probablemente el LLM que **más cerca está de "BDS out-of-the-box"** sin extensión de terceros.
5. [L114] **Conclusión operativa**: si el objetivo es "tener BDS en GLM / Mistral / Kimi / Qwen", la vía más realista en 2026 es **montar Open WebUI o LibreChat + servidores MCP** que reproduzcan cada tool de la tabla §2.2. No hay que reescribir la extensión: hay que convertirla en MCP.

### 4.1 Precondiciones

- [L5] **No existe hoy un clon 1:1 de BetterDeepSeek para otro LLM.** BetterDeepSeek no es un cliente de API: es una extensión que **parchea el DOM y `window.fetch` del chat web `chat.deepseek.com`** para inyectar un system prompt con un catálogo de "tags" propietarias. Ese acoplamiento a un único front-end es justo lo que lo hace difícil de portar. Para el resto de proveedores, el equivalente funcional se reparte en tres categorías: **(a)** features nativas del proveedor (Apps/Connectors, Artifacts/Canvas, Deep Research, Agent Mode), **(b)** plataformas multi-LLM de escritorio/web (LibreChat, Open WebUI, AnythingLLM, Msty, ChatAxis) y **(c)** agentes de código multi-proveedor (Cline, Roo Code, Kilo Code, Continue, Cursor). Ninguna cubre **todo** el catálogo de BDS a la vez; la cobertura combinada sí es comparable.
- [L23] | Tag ↕▾ | Función ↕▾ | Equivalente MCP-izable ↕▾ | |---|---|---| | −`VISUALIZER` | Simulaciones y diagramas interactivos con UI kit propio | Sí (HTML inline) | | −`create_file` + `LONG_WORK` | Crear archivos sueltos / proyecto multi-archivo empaquetado en ZIP | Sí (filesystem MCP) | | `pptx` / `excel` / `docx` | Generación real con PptxGenJS / SheetJS / docx.js | Sí (office MCP) | | `chart` | Vega-Lite interactivo | Sí (chart MCP) | | `AUTO:REQUEST_WEB_FETCH` | URL → markdown (Readability + Turndown) | Sí (fetch MCP) | | `AUTO:REQUEST_GITHUB_FETCH` | Repo → texto concatenado, con PAT para privados | Sí (github MCP) | | `AUTO:SEARCH_IN_DIRECTORY` / `LIST_DIR` / `FILE_READ` | Inspección de codebase (solo con **DeepCode**) | Sí (filesystem MCP) | | `memory_write` | KV persistente "always"/"called" con match por solapamiento de tokens | **No trivial** (requires per-request injection) | | `character_create` | Personajes de rol activables | Sí (prompt) | | `AUTO:MCP` | Invocar servidores MCP remotos (solo HTTP/Streamable HTTP, no stdio) | Nativo | | `AUTO:CODE_RUNNER` | Python (Pyodide), JS/TS (worker), Lua (Fengari), Ruby (Opal) | Parcial | | `IMAGE` | Wikimedia Commons con visor fullscreen | Sí (image search MCP) | ⚙
- [L60] > ⚠️ Solo los datos sobre DeepSeek se han verificado contra documentación primaria en esta investigación. Las siguientes secciones son **síntesis de conocimiento general a noviembre de 2026** y el usuario debe verificar versiones, disponibilidad y precios antes de decidir. Se marcan como pendientes de fetch los puntos donde el dato es sensible al tiempo.
- [L84] - **Sí tiene**: **MCP connectors** (conectores oficiales), **Projects**, **Deep Research**, **Canvas**, **Agents** (beta), modo *Think*. - **No tiene**: tool-tags declarativas como las BDS; la orquestación se hace con *agents* y function-calling, no parcheando el DOM. - **Ventaja**: stack 100% europeo, open weights, muy buen precio; **desventaja**: ecosistema de extensiones mucho más pequeño.
- [L90] - **Sí tiene**: **Projects**, **Artifacts** (HTML/React/SVG/Mermaid → cubre VISUALIZER/chart/create_file), **Skills** (v. recientes), **MCP** (protocolo inventado por Anthropic), **Claude for Chrome** (extensión oficial con browsing controlado), **Deep Research** nativo, **Computer Use**. - **Equivalente más cercano** al patrón BDS: **Claude for Chrome** + **MCP connectors** + **Artifacts**. La cobertura es alta; lo único que no hay es un `memory_write` KV persistente con match por tokens (los Projects hacen de memoria). - **Conclusión**: Claude es probablemente el LLM que **más cerca está de "BDS out-of-the-box"** sin extensión de terceros.
- [L96] - **Sí tiene**: **Deep Research**, **Canvas**, **Gems** (personajes custom), **extensión de Chrome oficial**, **Workspace** (Docs/Sheets/Slides → sustituye `pptx/excel/docx`), **Veo/Imagen** (sustituye `IMAGE`), **Gemini CLI** (equivalente a DeepCode). - **Conclusión**: el ecosistema más integrado para oficina; el DeepResearch de Gemini se considera el más actualizado a fecha de los artículos analizados (marzo 2026).
- [L103] Esta es la categoría que el usuario debería explorar **si quiere el superpoder BDS con cualquier modelo**. No las hemos fetcheado en esta investigación (budget), pero son las candidatas de referencia:
- [L114] **Conclusión operativa**: si el objetivo es "tener BDS en GLM / Mistral / Kimi / Qwen", la vía más realista en 2026 es **montar Open WebUI o LibreChat + servidores MCP** que reproduzcan cada tool de la tabla §2.2. No hay que reescribir la extensión: hay que convertirla en MCP.

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

El texto no expone relaciones causales explicitas.

## 5. Vacios declarados

- Sin mecanismo causal declarado.
- Sin criterios de medicion.

