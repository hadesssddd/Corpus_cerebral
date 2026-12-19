# docs/.apex/cache/330b21fe7eca723dbc240dac832f7b705e3851d777bff3a852b4df997306742c.txt

- Unidades analizadas: 27
- Bytes: 8343 · SHA256: `330b21fe7eca723dbc240dac832f7b705e3851d777bff3a852b4df997306742c`
- Score maximo: 8.4000 · PROC=4 COND=9 MED=0 CAUSA=1

## 1. Sintesis extractiva

- (L75) - `try_openai_compat()` pasa `-H "Authorization: Bearer $key"` como argumento → visible en `ps`/`/proc/PID/cmdline`
- (L52) - Confirmado en NIM (paso a1)
- (L5) El modelo que debes elegir en NVIDIA para tu móvil es **`meta/llama-3.1-8b-instruct`** (el default actual del script)
- (L19) - **`google/gemma-3n-e4b-it` está en NVIDIA NIM** (página `build.nvidia.com/google/gemma-3n-e4b-it`, docs `docs.api.nvidia.com/nim/reference/google-gemma-3n-e4b-it`, añadido 26 jun 2025)
- (L27) - **Ya no hay créditos**: NVIDIA eliminó el sistema de créditos en septiembre 2025; el acceso es por rate limit, no por cuota de tokens (Klymentiev, 28 nov 2026; foro NVIDIA Developer)

## 2. Nucleos rankeados

### 2.1 [L75] score 8.4000 · RARO,DEF,PROC,COND,NUM

> - `try_openai_compat()` pasa `-H "Authorization: Bearer $key"` como argumento → visible en `ps`/`/proc/PID/cmdline`. En móvil compartido es fuga. Mitigación propuesta (ya discutida en turno previo): usar `curl --config <archivo 0600>` con `header = "Authorization: Bearer ..."` y `data = ...` escapado con `jq -Rs`. No fue validado en esta investigación (paso 10 omitido por presupuesto); debe probarse en Termux antes de adoptarlo. - `cmd_secret_get` imprime a stdout; `try_openai_compat` lo captura con command substitution — correcto, sin fuga a log. - `NVIDIA_MODEL` es override por env — permite cambiar de modelo sin editar el script, lo cual es la mitigación correcta ante la rotación del catálogo NIM.

### 2.2 [L52] score 8.2000 · RARO,CAUSA,PROC,COND,NUM

> - Confirmado en NIM (paso a1). - 32K contexto, diseñado para edge. - **Smoke test obligatorio** antes de fijarlo, porque el fetch de `build.nvidia.com` no expuso el model ID exacto y el endpoint hospedado debe aceptarlo:

### 2.3 [L5] score 7.4000 · RARO,DEF,COND,NUM

> El modelo que debes elegir en NVIDIA para tu móvil es **`meta/llama-3.1-8b-instruct`** (el default actual del script). Es el equilibrio correcto entre capacidad, latencia y fiabilidad de disponibilidad en el tier gratuito de NVIDIA NIM, y ya está cableado en `NVIDIA_MODEL`. Como alternativa móvil-first legítima, **`google/gemma-3n-e4b-it`** está confirmado en NIM y es multimodal (texto+imagen+audio), pero conviene validarlo con un smoke test antes de fijarlo en `~/.bashrc`.

### 2.4 [L19] score 6.9000 · RARO,DEF,COND,NUM

> - **`google/gemma-3n-e4b-it` está en NVIDIA NIM** (página `build.nvidia.com/google/gemma-3n-e4b-it`, docs `docs.api.nvidia.com/nim/reference/google-gemma-3n-e4b-it`, añadido 26 jun 2025). - Arquitectura **MatFormer**: 4B base, ~6.8B con Per-Layer Embeddings; **multimodal** (texto, imagen, audio); **contexto 32K**; diseñado explícitamente para "edge computing / resource-constrained environments" (NVIDIA NIM docs; Google AI for Developers, model card Gemma 3n). - Benchmarks IT: E4B supera a E2B en MMLU (64.9 vs 60.1), HumanEval (75.0 vs 66.5), Global-MMLU-Lite (64.5 vs 59.0) — E4B es la variante correcta si la latencia móvil lo permite. - **E2B no está confirmado en NIM**: aparece en HuggingFace (`google/gemma-3n-E2B-it-litert-lm`, 5B params) pero la página de NIM solo documenta E4B. No asumas E2B disponible en el endpoint hospedado. - **El fetch crudo de `build.nvidia.com/google/gemma-3n-e4b-it` devolvió solo 447 chars** (SPA Next.js, render cliente). No se pudo extraer el string exacto de model ID desde esa página; la convención `owner/model-slug` y el título de la docs page (`google / gemma-3n-e4b-it`) apuntan a `google/gemma-3n-e4b-it`.

### 2.5 [L27] score 6.9000 · RARO,DEF,COND,NUM

> - **Ya no hay créditos**: NVIDIA eliminó el sistema de créditos en septiembre 2025; el acceso es por rate limit, no por cuota de tokens (Klymentiev, 28 nov 2026; foro NVIDIA Developer). - **Rate limit ~40 req/min**, no publicado oficialmente y variable por modelo; un moderador de NVIDIA lo confirmó como "the 40 rpm rate limit" en mayo 2026. **No hay forma oficial de subirlo.** Al excederlo: HTTP 429. - **Sin tarjeta de crédito**, pero la API key requiere cuenta NVIDIA Developer Program y **puede requerir verificación por SMS** en país soportado (Klymentiev; mvalentsev.github.io). - **Sin cuota de tokens**: el techo por request es la ventana de contexto del modelo (128K para Llama 3.3 70B, 1M para Nemotron 3 Ultra / DeepSeek V4.1 Flash). - **Free tier es dev-only**: sin SLA, sin garantía de producción; producción requiere licencia NVIDIA AI Enterprise (NIM FAQ). - **Formato de model ID confirmado**: `owner/model-slug` (ej. `deepseek-ai/deepseek-v4.1-flash`), lo que respalda `meta/llama-3.1-8b-instruct` y `google/gemma-3n-e4b-it` como IDs válidos. - **Endpoint base confirmado**: `https://integrate.api.nvidia.com/v1`, Bearer token, formato chat completions estándar.

### 2.6 [L43] score 6.5000 · RARO,PROC,COND,NUM

> - Confirmado disponible y gratuito en NIM (paso 1). - 8B dense instruct: latencia manejable en 4G/WiFi móvil, calidad suficiente para asistente de voz/consola. - OpenAI-compatible, encaja sin cambios en `try_openai_compat()`. - Al ser el default, no requiere tocar `~/.bashrc` para funcionar.

### 2.7 [L83] score 6.5000 · RARO,PROC,COND,NUM

> - **Benchmarks de latencia móvil de modelos 7B/8B/9B en NIM** (paso 3 omitido): no se comparó empíricamente `llama-3.1-8b` vs `gemma-3n-e4b` vs `mistral-7b` en latencia real desde móvil. - **OpenRouter `openrouter/free` y `meta-llama/llama-3.1-8b-instruct:free`** (pasos 4–5 omitidos): no se verificó si el default `OPENROUTER_MODEL` del script sigue válido ni los límites exactos del router gratuito (20 req/min, 50 req/día sin recarga, 1,000/día con $10 según tu instrucción — no contrastado con docs oficiales en esta investigación). - **Enumeración directa `GET https://integrate.api.nvidia.com/v1/models`** (paso 6 omitido): no se obtuvo la lista autoritativa de IDs del endpoint hospedado. - **Validación de `curl --config` con `jq -Rs` en Termux** (pasos 9–10 omitidos): el parche de seguridad propuesto no fue verificado sintácticamente en el entorno objetivo. - **Disponibilidad de E2B en NIM** (no confirmada): solo E4B está documentado en `build.nvidia.com/google/gemma-3n-e4b-it`.

### 2.8 [L13] score 5.8000 · RARO,DEF,NUM

> - **`meta/llama-3.1-8b-instruct` sigue listado y es gratuito en NIM.** Confirmado en dos fuentes oficiales: `build.nvidia.com/meta/llama-3_1-8b-instruct` y `docs.api.nvidia.com/nim/reference/meta-llama-3_1-8b` (AI Tools Mentor, "46 AI Models You Can Use for Free via NVIDIA NIM in 2026", mayo 2026; NVIDIA NIM docs, "meta / llama-3.1-8b-instruct"). - **NVIDIA NIM aloja ~46 modelos gratuitos de 12 publishers, sin tarjeta de crédito**, con endpoint OpenAI-compatible en `https://integrate.api.nvidia.com/v1` y rate limit de **~40 req/min** (AI Tools Mentor, 2026; Klymentiev, "NVIDIA NIM Free Tier 2026", actualizado 28 nov 2026). - **El catálogo no es estático**: se observaron avisos de deprecación en varios modelos (Kimi K2, GLM-4.7, Gemma 3 27B) durante la investigación. El script ya permite override por env (`NVIDIA_MODEL`), lo cual es la mitigación correcta.

### 2.9 [L50] score 5.0000 · RARO,COND,NUM

> **`google/gemma-3n-e4b-it`** — si priorizas multimodalidad (texto+imagen+audio) y eficiencia en dispositivo:

### 2.10 [L61] score 5.0000 · RARO,COND,NUM

> Si devuelve respuesta, fija en `~/.bashrc`; si 404/400, vuelve a `meta/llama-3.1-8b-instruct`.

### 2.11 [L1] score 4.7000 · RARO,ESTRUCT

> # Modelo NVIDIA NIM para `ultron-ctl.sh` en móvil Termux — informe final

### 2.12 [L41] score 4.6000 · RARO,DEF,NUM

> **`meta/llama-3.1-8b-instruct`** — ya es el default del script. Razones:

## 3. Puntos ciegos (alta rareza, baja senal superficial)

No se detectaron unidades de alta rareza fuera de estructura.

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L43] - Confirmado disponible y gratuito en NIM (paso 1). - 8B dense instruct: latencia manejable en 4G/WiFi móvil, calidad suficiente para asistente de voz/consola. - OpenAI-compatible, encaja sin cambios en `try_openai_compat()`. - Al ser el default, no requiere tocar `~/.bashrc` para funcionar.
2. [L52] - Confirmado en NIM (paso a1). - 32K contexto, diseñado para edge. - **Smoke test obligatorio** antes de fijarlo, porque el fetch de `build.nvidia.com` no expuso el model ID exacto y el endpoint hospedado debe aceptarlo:
3. [L75] - `try_openai_compat()` pasa `-H "Authorization: Bearer $key"` como argumento → visible en `ps`/`/proc/PID/cmdline`. En móvil compartido es fuga. Mitigación propuesta (ya discutida en turno previo): usar `curl --config <archivo 0600>` con `header = "Authorization: Bearer ..."` y `data = ...` escapado con `jq -Rs`. No fue validado en esta investigación (paso 10 omitido por presupuesto); debe probarse en Termux antes de adoptarlo. - `cmd_secret_get` imprime a stdout; `try_openai_compat` lo captura con command substitution — correcto, sin fuga a log. - `NVIDIA_MODEL` es override por env — permite cambiar de modelo sin editar el script, lo cual es la mitigación correcta ante la rotación del catálogo NIM.
4. [L83] - **Benchmarks de latencia móvil de modelos 7B/8B/9B en NIM** (paso 3 omitido): no se comparó empíricamente `llama-3.1-8b` vs `gemma-3n-e4b` vs `mistral-7b` en latencia real desde móvil. - **OpenRouter `openrouter/free` y `meta-llama/llama-3.1-8b-instruct:free`** (pasos 4–5 omitidos): no se verificó si el default `OPENROUTER_MODEL` del script sigue válido ni los límites exactos del router gratuito (20 req/min, 50 req/día sin recarga, 1,000/día con $10 según tu instrucción — no contrastado con docs oficiales en esta investigación). - **Enumeración directa `GET https://integrate.api.nvidia.com/v1/models`** (paso 6 omitido): no se obtuvo la lista autoritativa de IDs del endpoint hospedado. - **Validación de `curl --config` con `jq -Rs` en Termux** (pasos 9–10 omitidos): el parche de seguridad propuesto no fue verificado sintácticamente en el entorno objetivo. - **Disponibilidad de E2B en NIM** (no confirmada): solo E4B está documentado en `build.nvidia.com/google/gemma-3n-e4b-it`.

### 4.1 Precondiciones

- [L5] El modelo que debes elegir en NVIDIA para tu móvil es **`meta/llama-3.1-8b-instruct`** (el default actual del script). Es el equilibrio correcto entre capacidad, latencia y fiabilidad de disponibilidad en el tier gratuito de NVIDIA NIM, y ya está cableado en `NVIDIA_MODEL`. Como alternativa móvil-first legítima, **`google/gemma-3n-e4b-it`** está confirmado en NIM y es multimodal (texto+imagen+audio), pero conviene validarlo con un smoke test antes de fijarlo en `~/.bashrc`.
- [L19] - **`google/gemma-3n-e4b-it` está en NVIDIA NIM** (página `build.nvidia.com/google/gemma-3n-e4b-it`, docs `docs.api.nvidia.com/nim/reference/google-gemma-3n-e4b-it`, añadido 26 jun 2025). - Arquitectura **MatFormer**: 4B base, ~6.8B con Per-Layer Embeddings; **multimodal** (texto, imagen, audio); **contexto 32K**; diseñado explícitamente para "edge computing / resource-constrained environments" (NVIDIA NIM docs; Google AI for Developers, model card Gemma 3n). - Benchmarks IT: E4B supera a E2B en MMLU (64.9 vs 60.1), HumanEval (75.0 vs 66.5), Global-MMLU-Lite (64.5 vs 59.0) — E4B es la variante correcta si la latencia móvil lo permite. - **E2B no está confirmado en NIM**: aparece en HuggingFace (`google/gemma-3n-E2B-it-litert-lm`, 5B params) pero la página de NIM solo documenta E4B. No asumas E2B disponible en el endpoint hospedado. - **El fetch crudo de `build.nvidia.com/google/gemma-3n-e4b-it` devolvió solo 447 chars** (SPA Next.js, render cliente). No se pudo extraer el string exacto de model ID desde esa página; la convención `owner/model-slug` y el título de la docs page (`google / gemma-3n-e4b-it`) apuntan a `google/gemma-3n-e4b-it`.
- [L27] - **Ya no hay créditos**: NVIDIA eliminó el sistema de créditos en septiembre 2025; el acceso es por rate limit, no por cuota de tokens (Klymentiev, 28 nov 2026; foro NVIDIA Developer). - **Rate limit ~40 req/min**, no publicado oficialmente y variable por modelo; un moderador de NVIDIA lo confirmó como "the 40 rpm rate limit" en mayo 2026. **No hay forma oficial de subirlo.** Al excederlo: HTTP 429. - **Sin tarjeta de crédito**, pero la API key requiere cuenta NVIDIA Developer Program y **puede requerir verificación por SMS** en país soportado (Klymentiev; mvalentsev.github.io). - **Sin cuota de tokens**: el techo por request es la ventana de contexto del modelo (128K para Llama 3.3 70B, 1M para Nemotron 3 Ultra / DeepSeek V4.1 Flash). - **Free tier es dev-only**: sin SLA, sin garantía de producción; producción requiere licencia NVIDIA AI Enterprise (NIM FAQ). - **Formato de model ID confirmado**: `owner/model-slug` (ej. `deepseek-ai/deepseek-v4.1-flash`), lo que respalda `meta/llama-3.1-8b-instruct` y `google/gemma-3n-e4b-it` como IDs válidos. - **Endpoint base confirmado**: `https://integrate.api.nvidia.com/v1`, Bearer token, formato chat completions estándar.
- [L43] - Confirmado disponible y gratuito en NIM (paso 1). - 8B dense instruct: latencia manejable en 4G/WiFi móvil, calidad suficiente para asistente de voz/consola. - OpenAI-compatible, encaja sin cambios en `try_openai_compat()`. - Al ser el default, no requiere tocar `~/.bashrc` para funcionar.
- [L50] **`google/gemma-3n-e4b-it`** — si priorizas multimodalidad (texto+imagen+audio) y eficiencia en dispositivo:
- [L52] - Confirmado en NIM (paso a1). - 32K contexto, diseñado para edge. - **Smoke test obligatorio** antes de fijarlo, porque el fetch de `build.nvidia.com` no expuso el model ID exacto y el endpoint hospedado debe aceptarlo:
- [L61] Si devuelve respuesta, fija en `~/.bashrc`; si 404/400, vuelve a `meta/llama-3.1-8b-instruct`.
- [L75] - `try_openai_compat()` pasa `-H "Authorization: Bearer $key"` como argumento → visible en `ps`/`/proc/PID/cmdline`. En móvil compartido es fuga. Mitigación propuesta (ya discutida en turno previo): usar `curl --config <archivo 0600>` con `header = "Authorization: Bearer ..."` y `data = ...` escapado con `jq -Rs`. No fue validado en esta investigación (paso 10 omitido por presupuesto); debe probarse en Termux antes de adoptarlo. - `cmd_secret_get` imprime a stdout; `try_openai_compat` lo captura con command substitution — correcto, sin fuga a log. - `NVIDIA_MODEL` es override por env — permite cambiar de modelo sin editar el script, lo cual es la mitigación correcta ante la rotación del catálogo NIM.

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

- [L52] - Confirmado en NIM (paso a1). - 32K contexto, diseñado para edge. - **Smoke test obligatorio** antes de fijarlo, porque el fetch de `build.nvidia.com` no expuso el model ID exacto y el endpoint hospedado debe aceptarlo:

## 5. Vacios declarados

- Sin criterios de medicion.

