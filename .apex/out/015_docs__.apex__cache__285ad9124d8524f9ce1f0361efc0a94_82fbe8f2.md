# docs/.apex/cache/285ad9124d8524f9ce1f0361efc0a947be8815c19ab646a38ef513e5fde9d809.txt

- Unidades analizadas: 57
- Bytes: 19095 · SHA256: `285ad9124d8524f9ce1f0361efc0a947be8815c19ab646a38ef513e5fde9d809`
- Score maximo: 6.9000 · PROC=2 COND=8 MED=1 CAUSA=0

## 1. Sintesis extractiva

- (L38) - **M1 — Contexto 1M de `glm-5.3:free` no confirmado literalmente.** El modelo base `glm-5.3` declara 1,048,576 tokens; el endpoint `:free` no muestra el dato en la extracción
- (L50) | Afirmación §4.1 ↕▾ | Veredicto ↕▾ | Evidencia ↕▾ | |---|---|---| | −`thinkingmachines/inkling-small:free` existe, 80.2% SWE-bench | **CONFIRMADO con corrección**: existe; SWE-bench es **82.2%** | [openrouter.ai/thinkingma
- (L130) - **Condición de retorno al primario:** cooldown del primario expirado + `Retry-After` cumplido + siguiente request con éxito
- (L104) | # ↕▾ | Brecha ↕▾ | Estado ↕▾ | Diseño preliminar ↕▾ | Fuera del núcleo ↕▾ | |---|---|---|---|---| | −1 | Cerebro código | **Parcial** | Cadena candidata: `z-ai/glm-5.3:free` → `thinkingmachines/inkling-small:fre
- (L32) - **A1 — `recursive/flint-v1.1:free` sin verificar.** Búsqueda falló por anti-bot (DuckDuckGo) y sin resultados (Bing)

## 2. Nucleos rankeados

### 2.1 [L38] score 6.9000 · RARO,DEF,COND,NUM

> - **M1 — Contexto 1M de `glm-5.3:free` no confirmado literalmente.** El modelo base `glm-5.3` declara 1,048,576 tokens; el endpoint `:free` no muestra el dato en la extracción. - **M2 — Tool calling de `glm-5.3:free` no verificado.** - **M3 — Nueva entidad no contemplada en §4.1: `z-ai/glm-5.4`** (Z.ai tiene 28 modelos en OpenRouter). Puede desplazar a glm-5.3 como primario si es gratuito. - **M4 — Nuevas entidades relevantes para voz: `Qwen-Audio-3.1-ASR Flash`** (ASR de un solo request) y `qwen3.8-flash`.

### 2.2 [L50] score 6.9000 · RARO,DEF,COND,NUM

> | Afirmación §4.1 ↕▾ | Veredicto ↕▾ | Evidencia ↕▾ | |---|---|---| | −`thinkingmachines/inkling-small:free` existe, 80.2% SWE-bench | **CONFIRMADO con corrección**: existe; SWE-bench es **82.2%** | [openrouter.ai/thinkingmachines/inkling-small](https://openrouter.ai/thinkingmachines/inkling-small) (Vals AI) | | −`z-ai/glm-5.3:free` 1M contexto, tool calling | **PARCIAL**: gratuito confirmado ("Este modelo es de uso gratuito"); 1M confirmado solo para el base; tool calling no verificado | [openrouter.ai/z-ai/glm-5.3:free](https://openrouter.ai/z-ai/glm-5.3:free) y /z-ai/glm-5.3 | | −`qwen/qwen3.8-27b:free` gratis con visión, 262K | **REFUTADO**: es de pago ($0.035/M in, $1.50/M out); visión confirmada; 262K no verificado | [openrouter.ai/qwen/qwen3.8-27b](https://openrouter.ai/qwen/qwen3.8-27b) | | −`recursive/flint-v1.1:free` 262K, 99.49% uptime | **`[NO VERIFICABLE]`** (búsqueda falló) | — | | −`openrouter/free` router interno | **`[REQUIERE BÚSQUEDA]`** | — | | −`:online` deprecado; migrar a `openrouter:web_search`; $4/1000 | **`[REQUIERE BÚSQUEDA]`** (búsqueda falló) | — | | −UnleashedAPI / Oathbreaker / UncensoredLabs / Abliterator | **`[REQUIERE BÚSQUEDA]`** (no ejecutado) | — | | −AI Horde clave anónima `0000000000` | **`[REQUIERE BÚSQUEDA]`** (no ejecutado) | — | | −Groq Whisper 100 RPD / 2h desde 14 dic 2026 | **`[RE

### 2.3 [L130] score 6.9000 · RARO,DEF,COND,NUM

> - **Condición de retorno al primario:** cooldown del primario expirado + `Retry-After` cumplido + siguiente request con éxito. - **Backoff:** exponencial 1s→2s→4s→8s→16s con jitter ±25%, tope 60s. - **Fast-fail:** 400/401/403/404 → salto inmediato sin reintento. - **Nota de integridad:** los 4 nodos son **del mismo proveedor (OpenRouter)**. §6 exige "≥3 proveedores independientes". **Esta cadena NO cumple §6** hasta verificar proveedores alternativos (brecha saltada step 22).

### 2.4 [L104] score 6.5000 · RARO,PROC,COND,NUM

> | # ↕▾ | Brecha ↕▾ | Estado ↕▾ | Diseño preliminar ↕▾ | Fuera del núcleo ↕▾ | |---|---|---|---|---| | −1 | Cerebro código | **Parcial** | Cadena candidata: `z-ai/glm-5.3:free` → `thinkingmachines/inkling-small:free` → `thinkingmachines/inkling-2-small:free` → `openrouter/free` (no verificado) | No | | −2 | Búsqueda web | **Bloqueado** | Sin alternativa verificada; `openrouter:web_search` con precio [REQUIERE BÚSQUEDA] | — | | −3 | Sin censura | **Bloqueado** | Todos los proveedores [REQUIERE BÚSQUEDA]; **declarar: no existe capa gratuita verificable en este informe** | — | | −4 | Voz | **Bloqueado** | Candidato Qwen-Audio-3.1-ASR Flash (no verificado); TTS sin verificar | Python/Node si aplica | | −5 | Acciones MCP | **Bloqueado** | DroidMCP/termux-phone-mcp/nano-mcp-termux [REQUIERE BÚSQUEDA]; allowlist obligatoria por §6 | Go/Python | | −6 | Hooks Telegram/Gmail/Calendar | **Bloqueado** | Sin verificar | curl puro posible | | −7 | UI ligera | **Bloqueado** | whiptail/dialog [REQUIERE BÚSQUEDA] | No | ⚙

### 2.5 [L32] score 6.3000 · RARO,DEF,NUM

> - **A1 — `recursive/flint-v1.1:free` sin verificar.** Búsqueda falló por anti-bot (DuckDuckGo) y sin resultados (Bing). No es evidencia de inexistencia, pero queda `[NO VERIFICABLE]`. - **A2 — Precio de `openrouter:web_search` sin confirmar.** El dato "$4/1000 resultados" de §4.2 no está ni confirmado ni refutado. La alternativa gratuita (brecha 2) no se exploró. - **A3 — Cifra SWE-bench de Inkling Small incorrecta en §4.1.** La página oficial reporta **82.2%** (Vals AI), no 80.2%.

### 2.6 [L75] score 5.8000 · RARO,DEF,NUM

> > **Advertencia de integridad:** esta sección es **diseño preliminar basado solo en los 3 modelos verificados**. No cumple §6 (verificabilidad) ni §9 (definición de terminado). Se marca cada componente.

### 2.7 [L161] score 5.8000 · RARO,DEF,NUM

> | Control ↕▾ | Evidencia ↕▾ | Estado ↕▾ | |---|---|---| | −Existencia `glm-5.3:free` | [openrouter.ai/z-ai/glm-5.3:free](https://openrouter.ai/z-ai/glm-5.3:free) — "Este modelo es de uso gratuito" | `EJECUTADO` | | −Existencia `inkling-small:free` | [openrouter.ai/thinkingmachines/inkling-small](https://openrouter.ai/thinkingmachines/inkling-small) — benchmarks Vals AI | `EJECUTADO` | | −Existencia `inkling-2-small:free` / `inkling:free` | URLs oficiales listadas en resultados | `EJECUTADO` | | −Refutación `qwen3.8-27b:free` | [openrouter.ai/qwen/qwen3.8-27b](https://openrouter.ai/qwen/qwen3.8-27b) — precio $0.035/$1.50 | `EJECUTADO` | | Contexto 1M `glm-5.3:free` | Solo base declara 1,048,576; :free no | `ESTÁTICO` (parcial) | | Tool calling `glm-5.3:free` | No extraído | `NO EJECUTADO` | | `flint-v1.1:free` | Búsqueda anti-bot | `BLOQUEADO` | | Precio `openrouter:web_search` | Búsqueda falló | `BLOQUEADO` | | Cuota Groq Whisper | Step 7 saltado | `BLOQUEADO` | | Cuota Groq Orpheus | Step 8 saltado | `BLOQUEADO` | | Reducción Groq 14 dic 2026 | Step 9 saltado | `BLOQUEADO` | | UnleashedAPI / Oathbreaker / UncensoredLabs / Abliterator | Steps 10-13 saltados | `BLOQUEADO` | | AI Horde | Step 14 saltado | `BLOQUEADO` | | DroidMCP / termux-phone-mcp / nano-mcp-termux | Steps 15-17 saltados | `BLOQUEADO` | | Piper TTS / edge-tts | Steps 18-19 saltad

### 2.8 [L14] score 5.5000 · RARO,COND,NUM

> | Etiqueta ↕▾ | Cantidad ↕▾ | Detalle ↕▾ | |---|---|---| | −`[HECHO-VERIFICADO-EN-VIVO]` | 9 | Catálogo OpenRouter para Inkling, GLM-5.3, Qwen3.8-27B | | −`[HECHO-INTERNO]` | 1 | Sección [1] del prompt (ficha técnica Ultron) | | −`[REFUTADO]` | 2 | qwen3.8-27b gratuito; SWE-bench Inkling 80.2% | | −`[NO VERIFICABLE]` | 2 | flint-v1.1:free; precio openrouter:web_search | | −`[REQUIERE BÚSQUEDA]` | ~20 | Todo lo demás (voz, sin censura, acciones, búsqueda, hooks, UI) | ⚙

### 2.9 [L1] score 5.4000 · RARO,NUM,ESTRUCT

> # Arquitectura 100% gratis y verificable para Ultron — Informe final (parcial por presupuesto)

### 2.10 [L155] score 5.4000 · RARO,PROC,NUM

> **Veredicto: NO SUPERIOR — INCONCLUSO.** La solución propuesta solo puede confirmar 3 modelos gratuitos existentes en OpenRouter (glm-5.3:free, inkling-small:free, inkling-2-small:free). No propone proveedores independientes, no resuelve búsqueda web gratuita, no verifica voz, sin censura, acciones, hooks ni UI. **No cumple §6 ni §9.** La sección [4] queda parcialmente refutada (qwen de pago, SWE-bench 82.2% no 80.2%) pero no superada.

### 2.11 [L90] score 5.0000 · RARO,COND,NUM

> | Proveedor/Herramienta ↕▾ | Endpoint/Instalación ↕▾ | Límite gratis ↕▾ | Tarjeta ↕▾ | OpenAI API ↕▾ | RSS estimado ↕▾ | Fuente oficial ↕▾ | Fecha ↕▾ | Riesgos ↕▾ | |---|---|---|---|---|---|---|---|---| | −**GLM-5.3 (free)** | `https://openrouter.ai/z-ai/glm-5.3:free` | "de uso gratuito" (cuota no publicada en página) | No verificado | Sí (OpenRouter) | ~0 (nube) | [openrouter.ai/z-ai/glm-5.3:free](https://openrouter.ai/z-ai/glm-5.3:free) | 2026-12-17 | Cuota [NO VERIFICABLE]; tool calling no confirmado | | −**Inkling Small (free)** | `https://openrouter.ai/thinkingmachines/inkling-small:free` | No publicada en página | No verificado | Sí (OpenRouter) | ~0 (nube) | [openrouter.ai/thinkingmachines/inkling-small](https://openrouter.ai/thinkingmachines/inkling-small) | 2026-12-17 | Contexto 1M no confirmado; cuota [NO VERIFICABLE] | | −**Inkling 2 Small (free)** | `https://openrouter.ai/thinkingmachines/inkling-2-small:free` | No publicada | No verificado | Sí | ~0 | [openrouter.ai/thinkingmachines/inkling-2-small:free](https://openrouter.ai/thinkingmachines/inkling-2-small:free) | 2026-12-17 | 17B activos/594B total; cuota [NO VERIFICABLE] | | −**Inkling (free)** | `https://openrouter.ai/thinkingmachines/inkling:free` | No publicada | No verificado | Sí | ~0 | [openrouter.ai/thinkingmachines/inkling:free](https://openrouter.ai/t

### 2.12 [L117] score 5.0000 · RARO,COND,NUM

> ``` [1] z-ai/glm-5.3:free (más fuerte: SWE-bench 95.4%, MMLU Pro 86.8%) │ salto: 4xx≠429 → siguiente; 429/5xx/000 → backoff+jitter, respetar Retry-After ▼ [2] thinkingmachines/inkling-small:free (SWE-bench 82.2%, LiveCodeBench 85.9%) │ salto: ídem; cooldown 60s tras 429 ▼ [3] thinkingmachines/inkling-2-small:free (17B activos) │ salto: ídem ▼ [4] openrouter/free (router) ← [REQUIERE BÚSQUEDA] verificar ```

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L67) score 4.2000 · RARO,MED — - **BLOQUEADO:** verificación de cuotas de Groq, precio de web_search, capa sin censura, MCPs de acciones, TTS/STT en Termux, hooks Telegram/Gmail/Calendar, UI ligera
- (L86) score 3.2000 · RARO — Ninguna dependencia nueva se añade al núcleo; todo lo verificado usa `curl` + `jq`.
- (L228) score 2.2000 · RARO — `$HOME/.local/state/ultron/providers.json`:
- (L246) score 2.2000 · RARO — **Siguiente comando recomendado (prioridad máxima):**
- (L137) score 1.5700 · RARO — ``` # RSS del núcleo grep VmRSS /proc/$$/status

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L104] | # ↕▾ | Brecha ↕▾ | Estado ↕▾ | Diseño preliminar ↕▾ | Fuera del núcleo ↕▾ | |---|---|---|---|---| | −1 | Cerebro código | **Parcial** | Cadena candidata: `z-ai/glm-5.3:free` → `thinkingmachines/inkling-small:free` → `thinkingmachines/inkling-2-small:free` → `openrouter/free` (no verificado) | No | | −2 | Búsqueda web | **Bloqueado** | Sin alternativa verificada; `openrouter:web_search` con precio [REQUIERE BÚSQUEDA] | — | | −3 | Sin censura | **Bloqueado** | Todos los proveedores [REQUIERE BÚSQUEDA]; **declarar: no existe capa gratuita verificable en este informe** | — | | −4 | Voz | **Bloqueado** | Candidato Qwen-Audio-3.1-ASR Flash (no verificado); TTS sin verificar | Python/Node si aplica | | −5 | Acciones MCP | **Bloqueado** | DroidMCP/termux-phone-mcp/nano-mcp-termux [REQUIERE BÚSQUEDA]; allowlist obligatoria por §6 | Go/Python | | −6 | Hooks Telegram/Gmail/Calendar | **Bloqueado** | Sin verificar | curl puro posible | | −7 | UI ligera | **Bloqueado** | whiptail/dialog [REQUIERE BÚSQUEDA] | No | ⚙
2. [L155] **Veredicto: NO SUPERIOR — INCONCLUSO.** La solución propuesta solo puede confirmar 3 modelos gratuitos existentes en OpenRouter (glm-5.3:free, inkling-small:free, inkling-2-small:free). No propone proveedores independientes, no resuelve búsqueda web gratuita, no verifica voz, sin censura, acciones, hooks ni UI. **No cumple §6 ni §9.** La sección [4] queda parcialmente refutada (qwen de pago, SWE-bench 82.2% no 80.2%) pero no superada.

### 4.1 Precondiciones

- [L14] | Etiqueta ↕▾ | Cantidad ↕▾ | Detalle ↕▾ | |---|---|---| | −`[HECHO-VERIFICADO-EN-VIVO]` | 9 | Catálogo OpenRouter para Inkling, GLM-5.3, Qwen3.8-27B | | −`[HECHO-INTERNO]` | 1 | Sección [1] del prompt (ficha técnica Ultron) | | −`[REFUTADO]` | 2 | qwen3.8-27b gratuito; SWE-bench Inkling 80.2% | | −`[NO VERIFICABLE]` | 2 | flint-v1.1:free; precio openrouter:web_search | | −`[REQUIERE BÚSQUEDA]` | ~20 | Todo lo demás (voz, sin censura, acciones, búsqueda, hooks, UI) | ⚙
- [L38] - **M1 — Contexto 1M de `glm-5.3:free` no confirmado literalmente.** El modelo base `glm-5.3` declara 1,048,576 tokens; el endpoint `:free` no muestra el dato en la extracción. - **M2 — Tool calling de `glm-5.3:free` no verificado.** - **M3 — Nueva entidad no contemplada en §4.1: `z-ai/glm-5.4`** (Z.ai tiene 28 modelos en OpenRouter). Puede desplazar a glm-5.3 como primario si es gratuito. - **M4 — Nuevas entidades relevantes para voz: `Qwen-Audio-3.1-ASR Flash`** (ASR de un solo request) y `qwen3.8-flash`.
- [L50] | Afirmación §4.1 ↕▾ | Veredicto ↕▾ | Evidencia ↕▾ | |---|---|---| | −`thinkingmachines/inkling-small:free` existe, 80.2% SWE-bench | **CONFIRMADO con corrección**: existe; SWE-bench es **82.2%** | [openrouter.ai/thinkingmachines/inkling-small](https://openrouter.ai/thinkingmachines/inkling-small) (Vals AI) | | −`z-ai/glm-5.3:free` 1M contexto, tool calling | **PARCIAL**: gratuito confirmado ("Este modelo es de uso gratuito"); 1M confirmado solo para el base; tool calling no verificado | [openrouter.ai/z-ai/glm-5.3:free](https://openrouter.ai/z-ai/glm-5.3:free) y /z-ai/glm-5.3 | | −`qwen/qwen3.8-27b:free` gratis con visión, 262K | **REFUTADO**: es de pago ($0.035/M in, $1.50/M out); visión confirmada; 262K no verificado | [openrouter.ai/qwen/qwen3.8-27b](https://openrouter.ai/qwen/qwen3.8-27b) | | −`recursive/flint-v1.1:free` 262K, 99.49% uptime | **`[NO VERIFICABLE]`** (búsqueda falló) | — | | −`openrouter/free` router interno | **`[REQUIERE BÚSQUEDA]`** | — | | −`:online` deprecado; migrar a `openrouter:web_search`; $4/1000 | **`[REQUIERE BÚSQUEDA]`** (búsqueda falló) | — | | −UnleashedAPI / Oathbreaker / UncensoredLabs / Abliterator | **`[REQUIERE BÚSQUEDA]`** (no ejecutado) | — | | −AI Horde clave anónima `0000000000` | **`[REQUIERE BÚSQUEDA]`** (no ejecutado) | — | | −Groq Whisper 100 RPD / 2h desde 14 dic 2026 | **`[RE
- [L90] | Proveedor/Herramienta ↕▾ | Endpoint/Instalación ↕▾ | Límite gratis ↕▾ | Tarjeta ↕▾ | OpenAI API ↕▾ | RSS estimado ↕▾ | Fuente oficial ↕▾ | Fecha ↕▾ | Riesgos ↕▾ | |---|---|---|---|---|---|---|---|---| | −**GLM-5.3 (free)** | `https://openrouter.ai/z-ai/glm-5.3:free` | "de uso gratuito" (cuota no publicada en página) | No verificado | Sí (OpenRouter) | ~0 (nube) | [openrouter.ai/z-ai/glm-5.3:free](https://openrouter.ai/z-ai/glm-5.3:free) | 2026-12-17 | Cuota [NO VERIFICABLE]; tool calling no confirmado | | −**Inkling Small (free)** | `https://openrouter.ai/thinkingmachines/inkling-small:free` | No publicada en página | No verificado | Sí (OpenRouter) | ~0 (nube) | [openrouter.ai/thinkingmachines/inkling-small](https://openrouter.ai/thinkingmachines/inkling-small) | 2026-12-17 | Contexto 1M no confirmado; cuota [NO VERIFICABLE] | | −**Inkling 2 Small (free)** | `https://openrouter.ai/thinkingmachines/inkling-2-small:free` | No publicada | No verificado | Sí | ~0 | [openrouter.ai/thinkingmachines/inkling-2-small:free](https://openrouter.ai/thinkingmachines/inkling-2-small:free) | 2026-12-17 | 17B activos/594B total; cuota [NO VERIFICABLE] | | −**Inkling (free)** | `https://openrouter.ai/thinkingmachines/inkling:free` | No publicada | No verificado | Sí | ~0 | [openrouter.ai/thinkingmachines/inkling:free](https://openrouter.ai/t
- [L104] | # ↕▾ | Brecha ↕▾ | Estado ↕▾ | Diseño preliminar ↕▾ | Fuera del núcleo ↕▾ | |---|---|---|---|---| | −1 | Cerebro código | **Parcial** | Cadena candidata: `z-ai/glm-5.3:free` → `thinkingmachines/inkling-small:free` → `thinkingmachines/inkling-2-small:free` → `openrouter/free` (no verificado) | No | | −2 | Búsqueda web | **Bloqueado** | Sin alternativa verificada; `openrouter:web_search` con precio [REQUIERE BÚSQUEDA] | — | | −3 | Sin censura | **Bloqueado** | Todos los proveedores [REQUIERE BÚSQUEDA]; **declarar: no existe capa gratuita verificable en este informe** | — | | −4 | Voz | **Bloqueado** | Candidato Qwen-Audio-3.1-ASR Flash (no verificado); TTS sin verificar | Python/Node si aplica | | −5 | Acciones MCP | **Bloqueado** | DroidMCP/termux-phone-mcp/nano-mcp-termux [REQUIERE BÚSQUEDA]; allowlist obligatoria por §6 | Go/Python | | −6 | Hooks Telegram/Gmail/Calendar | **Bloqueado** | Sin verificar | curl puro posible | | −7 | UI ligera | **Bloqueado** | whiptail/dialog [REQUIERE BÚSQUEDA] | No | ⚙
- [L117] ``` [1] z-ai/glm-5.3:free (más fuerte: SWE-bench 95.4%, MMLU Pro 86.8%) │ salto: 4xx≠429 → siguiente; 429/5xx/000 → backoff+jitter, respetar Retry-After ▼ [2] thinkingmachines/inkling-small:free (SWE-bench 82.2%, LiveCodeBench 85.9%) │ salto: ídem; cooldown 60s tras 429 ▼ [3] thinkingmachines/inkling-2-small:free (17B activos) │ salto: ídem ▼ [4] openrouter/free (router) ← [REQUIERE BÚSQUEDA] verificar ```
- [L130] - **Condición de retorno al primario:** cooldown del primario expirado + `Retry-After` cumplido + siguiente request con éxito. - **Backoff:** exponencial 1s→2s→4s→8s→16s con jitter ±25%, tope 60s. - **Fast-fail:** 400/401/403/404 → salto inmediato sin reintento. - **Nota de integridad:** los 4 nodos son **del mismo proveedor (OpenRouter)**. §6 exige "≥3 proveedores independientes". **Esta cadena NO cumple §6** hasta verificar proveedores alternativos (brecha saltada step 22).
- [L195] ### 4.1 `[REQUIERE BÚSQUEDA]` residual

### 4.2 Comprobaciones

- [L67] - **BLOQUEADO:** verificación de cuotas de Groq, precio de web_search, capa sin censura, MCPs de acciones, TTS/STT en Termux, hooks Telegram/Gmail/Calendar, UI ligera. - **BLOQUEADO:** medición RSS empírica en Termux (no ejecutable desde este entorno). - **BLOQUEADO:** alta desde México (no verificable sin prueba de red real).

### 4.3 Por que ocurre

El texto no expone relaciones causales explicitas.

## 5. Vacios declarados

- Sin mecanismo causal declarado.

