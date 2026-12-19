# docs/.apex/out/030_deep-research-0bb6af7a-94d1-4a71-92f6-207fa1e3ad5a._c454636b.md

- Unidades analizadas: 41
- Bytes: 9688 · SHA256: `bd5f0095cc9eaddba696f96a5d673e262e6f945cb78cf6c36fb40632581214be`
- Score maximo: 7.4000 · PROC=1 COND=9 MED=1 CAUSA=2

## 1. Sintesis extractiva

- (L9) - (L7) 1 - (L5) **No existe (a fecha de esta investigación) un repositorio dedicado exclusivamente a explotar vulnerabilidades de DeepSeek V4.1 como modelo.** Lo que sí existe es un ecosistema real y verificable que se divide en tres capa
- (L19) > 1
- (L23) > **No existe (a fecha de esta investigación) un repositorio dedicado exclusivamente a explotar vulnerabilidades de DeepSeek V4.1 como modelo.** Lo que sí existe es un ecosistema real y verificable que se divide en tres capas:
- (L31) > | Repositorio | Contenido real | ¿Explota vulns? | ¿Programación avanzada? | |---|---|---|---| | [`deepseek-ai/DeepSeek-V4.1-Flash`](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash) (HuggingFace) | Pesos oficiales del modelo, 76
- (L77) - [L5] **No existe (a fecha de esta investigación) un repositorio dedicado exclusivamente a explotar vulnerabilidades de DeepSeek V4.1 como modelo.** Lo que sí existe es un ecosistema real y verificable que se divide en tres capas: - [L7]

## 2. Nucleos rankeados

### 2.1 [L9] score 7.4000 · RARO,DEF,COND,NUM

> - (L7) 1 - (L5) **No existe (a fecha de esta investigación) un repositorio dedicado exclusivamente a explotar vulnerabilidades de DeepSeek V4.1 como modelo.** Lo que sí existe es un ecosistema real y verificable que se divide en tres capas: - (L82) 1 - (L13) | Repositorio | Contenido real | ¿Explota vulns? | ¿Programación avanzada? | |---|---|---|---| | [`deepseek-ai/DeepSeek-V4.1-Flash`](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash) (HuggingFace) | Pesos oficiales del modelo, 763B - (L20) El repo `Lebhoryi/deepseek_v41_flash_learning` es el candidato más cercano a lo que pides, pero con matiz crítico: **no es un repositorio de exploits**

### 2.2 [L19] score 6.9000 · RARO,DEF,COND,NUM

> > 1. **DeepSeek-V4.1-Flash existe y es real** (publicado 2026-09-10, actualizado 2026-10-17 como "1017"). Es un modelo MoE de 552B parámetros (8B/16B activados), MIT License, contexto 1M tokens, con innovaciones CED, CSA2, Engram, DSpark y FP4 KV. <BDS:IMAGE>DeepSeek logo artificial intelligence</BDS:IMAGE> 2. **Las vulnerabilidades documentadas son de la capa de aplicación, no del modelo**: los CVE reales afectan a **DeepSeek Harness (dsh)**, no a los pesos V4.1. 3. **Hay repositorios de programación avanzada reales** (implementación de referencia, kernels TileLang, visión, Engram) que sí existen y son usables.

### 2.3 [L23] score 6.9000 · RARO,DEF,COND,NUM

> > **No existe (a fecha de esta investigación) un repositorio dedicado exclusivamente a explotar vulnerabilidades de DeepSeek V4.1 como modelo.** Lo que sí existe es un ecosistema real y verificable que se divide en tres capas:

### 2.4 [L31] score 6.9000 · RARO,DEF,COND,NUM

> > | Repositorio | Contenido real | ¿Explota vulns? | ¿Programación avanzada? | |---|---|---|---| | [`deepseek-ai/DeepSeek-V4.1-Flash`](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash) (HuggingFace) | Pesos oficiales del modelo, 763B params, MIT | No | Sí (base) | | [`Lebhoryi/deepseek_v41_flash_learning`](https://github.com/Lebhoryi/deepseek_v41_flash_learning) | **Mirror de la implementación de referencia**: `model.py` (1333 líneas), `kernel.py` (TileLang: dense-fp8, MoE-fp4 GEMM, sparse_attn, hc_split_sinkhorn), `engram.py`, `vision.py`, `convert.py` (TP sharding + FP4 dequant), `generate.py` | **No** — es un repo de estudio de arquitectura, no de exploits | **Sí, nivel avanzado real** | | [`deepseek-ai/deepseek-recipe`](https://github.com/deepseek-ai/deepseek-recipe) | Prompt encoding library en Rust (producción) | No | Sí | | [`bailaiOWO/DeepSeek-V4`](https://github.com/bailaiOWO/DeepSeek-V4) | Paper + arquitectura V4 (predecesor directo) | No | Documentación técnica |

### 2.5 [L77] score 6.9000 · RARO,DEF,COND,NUM

> - [L5] **No existe (a fecha de esta investigación) un repositorio dedicado exclusivamente a explotar vulnerabilidades de DeepSeek V4.1 como modelo.** Lo que sí existe es un ecosistema real y verificable que se divide en tres capas: - [L7] 1. **DeepSeek-V4.1-Flash existe y es real** (publicado 2026-09-10, actualizado 2026-10-17 como "1017"). Es un modelo MoE de 552B parámetros (8B/16B activados), MIT License, contexto 1M tokens, con innovaciones CED, CSA2, Engram, DSpark y FP4 KV. <BDS:IMAGE>DeepSeek logo artificial intelligence</BDS:IMAGE> 2. **Las vulnerabilidades documentadas son de la capa de aplicación, no del modelo**: los CVE reales afectan a **DeepSeek Harness (dsh)**, no a los pesos V4.1. 3. **Hay repositorios de programación avanzada reales** (implementación de referencia, kernels TileLang, visión, Engram) que sí existen y son usables. - [L13] | Repositorio | Contenido real | ¿Explota vulns? | ¿Programación avanzada? | |---|---|---|---| | [`deepseek-ai/DeepSeek-V4.1-Flash`](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash) (HuggingFace) | Pesos oficiales del modelo, 763B params, MIT | No | Sí (base) | | [`Lebhoryi/deepseek_v41_flash_learning`](https://github.com/Lebhoryi/deepseek_v41_flash_learning) | **Mirror de la implementación de referencia**: `model.py` (1333 líneas), `kernel.py` (TileLang: dense-fp8, MoE-fp4 GEMM, sparse_attn, hc_split_sinkhor

### 2.6 [L27] score 5.8000 · RARO,DEF,NUM

> > 1. Clona `Lebhoryi/deepseek_v41_flash_learning` como base de código (con la advertencia de que es mirror, no oficial). 2. Usa los CVEs de dsh (95182/95183) y el red-team de V4-Flash-0731 como **modelo mental de vectores**: la superficie real de ataque de V4.1 no está en los pesos, está en el **harness**, el **prompt encoding**, el **MCP client** y la **compactación de contexto**. 3. Para exploits de LLM en general (no específicos de V4.1), los frameworks estándar son **Garak** (NVIDIA), **PyRIT** (Microsoft) y **promptfoo** — no los cubrí en este run por presupuesto, pero son el estándar de facto.

### 2.7 [L35] score 5.8000 · RARO,DEF,NUM

> > El repo `Lebhoryi/deepseek_v41_flash_learning` es el candidato más cercano a lo que pides, pero con matiz crítico: **no es un repositorio de exploits**. Es un espejo de la implementación oficial de inferencia más notas de arquitectura (mindmaps, drawios, notas de CED/CSA2/mHC/Engram). Su valor ofensivo sería **como base para auditoría de seguridad del código de inferencia**, no como arsenal de exploits listos.

### 2.8 [L39] score 5.8000 · RARO,DEF,NUM

> > - **CWE**: CWE-1427 / CWE-94 - **CVSS 3.1**: `AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H` → **HIGH** - **Vector**: contenido externo crafteado inyecta instrucciones que sobreviven la compactación de contexto y persisten entre sesiones (la "capa de persistencia" es el resumen, no el prompt original) - **PoC pública**: [gist de lkloliver](https://gist.github.com/lkloliver/c54c0cc91e1ec4f16b538e0d8a1411b6) - **Referencias**: [cvefeed.io](https://cvefeed.io/vuln/detail/CVE-2026-95183), [vuldb.com](https://vuldb.com/vuln/421297)

### 2.9 [L43] score 5.8000 · RARO,DEF,NUM

> > Esto es lo más cercano a "explotación de V4.1" disponible públicamente, aunque técnicamente es V4-Flash-0731 (predecesor).

### 2.10 [L47] score 5.7000 · RARO,DEF,COND,NUM

> > Si tu objetivo es **auditoría de seguridad + programación avanzada** sobre V4.1:

### 2.11 [L51] score 5.0000 · RARO,COND,NUM

> > - **Step 8**: enumeración directa de los 46 repos oficiales de `deepseek-ai` (para confirmar si hay alguno de seguridad/red-team no listado arriba) - **Step 4**: búsqueda específica de PoCs en GitHub para CVE-2026-95182/95183 - **Step 5**: toolkits de jailbreak/injection para DeepSeek (Garak, PyRIT, Promptfoo configs) - **Step 6**: repos de programación avanzada adicionales (kernels CUDA/Triton custom, fine-tuning, RLHF) - **Step 10**: listas "awesome" curadas de seguridad DeepSeek

### 2.12 [L67] score 5.0000 · RARO,COND,NUM

> - (L76) score 4.5000 · RARO,COND — Si quieres cerrar esos gaps, dime cuál priorizas y lo investigo en un run nuevo. - (L68) score 1.8218 · RARO — Esta investigación se cerró anticipadamente - (L60) score 0.9885 · RARO — Tres razones estructurales:

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L59) score 4.3000 · RARO,COND — > Si quieres cerrar esos gaps, dime cuál priorizas y lo investigo en un run nuevo.
- (L94) score 3.0380 · RARO,MED — - Sin secuencia replicable completa
- (L86) score 1.4360 · RARO — Sin magnitudes ni criterios de verificacion declarados.

## 4. Protocolo de replica

El material no contiene una secuencia procedimental suficiente (unidades PROC=1). No se sintetizan pasos ausentes.

### 4.1 Precondiciones

- [L9] - (L7) 1 - (L5) **No existe (a fecha de esta investigación) un repositorio dedicado exclusivamente a explotar vulnerabilidades de DeepSeek V4.1 como modelo.** Lo que sí existe es un ecosistema real y verificable que se divide en tres capas: - (L82) 1 - (L13) | Repositorio | Contenido real | ¿Explota vulns? | ¿Programación avanzada? | |---|---|---|---| | [`deepseek-ai/DeepSeek-V4.1-Flash`](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash) (HuggingFace) | Pesos oficiales del modelo, 763B - (L20) El repo `Lebhoryi/deepseek_v41_flash_learning` es el candidato más cercano a lo que pides, pero con matiz crítico: **no es un repositorio de exploits**
- [L19] > 1. **DeepSeek-V4.1-Flash existe y es real** (publicado 2026-09-10, actualizado 2026-10-17 como "1017"). Es un modelo MoE de 552B parámetros (8B/16B activados), MIT License, contexto 1M tokens, con innovaciones CED, CSA2, Engram, DSpark y FP4 KV. <BDS:IMAGE>DeepSeek logo artificial intelligence</BDS:IMAGE> 2. **Las vulnerabilidades documentadas son de la capa de aplicación, no del modelo**: los CVE reales afectan a **DeepSeek Harness (dsh)**, no a los pesos V4.1. 3. **Hay repositorios de programación avanzada reales** (implementación de referencia, kernels TileLang, visión, Engram) que sí existen y son usables.
- [L23] > **No existe (a fecha de esta investigación) un repositorio dedicado exclusivamente a explotar vulnerabilidades de DeepSeek V4.1 como modelo.** Lo que sí existe es un ecosistema real y verificable que se divide en tres capas:
- [L31] > | Repositorio | Contenido real | ¿Explota vulns? | ¿Programación avanzada? | |---|---|---|---| | [`deepseek-ai/DeepSeek-V4.1-Flash`](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash) (HuggingFace) | Pesos oficiales del modelo, 763B params, MIT | No | Sí (base) | | [`Lebhoryi/deepseek_v41_flash_learning`](https://github.com/Lebhoryi/deepseek_v41_flash_learning) | **Mirror de la implementación de referencia**: `model.py` (1333 líneas), `kernel.py` (TileLang: dense-fp8, MoE-fp4 GEMM, sparse_attn, hc_split_sinkhorn), `engram.py`, `vision.py`, `convert.py` (TP sharding + FP4 dequant), `generate.py` | **No** — es un repo de estudio de arquitectura, no de exploits | **Sí, nivel avanzado real** | | [`deepseek-ai/deepseek-recipe`](https://github.com/deepseek-ai/deepseek-recipe) | Prompt encoding library en Rust (producción) | No | Sí | | [`bailaiOWO/DeepSeek-V4`](https://github.com/bailaiOWO/DeepSeek-V4) | Paper + arquitectura V4 (predecesor directo) | No | Documentación técnica |
- [L47] > Si tu objetivo es **auditoría de seguridad + programación avanzada** sobre V4.1:
- [L51] > - **Step 8**: enumeración directa de los 46 repos oficiales de `deepseek-ai` (para confirmar si hay alguno de seguridad/red-team no listado arriba) - **Step 4**: búsqueda específica de PoCs en GitHub para CVE-2026-95182/95183 - **Step 5**: toolkits de jailbreak/injection para DeepSeek (Garak, PyRIT, Promptfoo configs) - **Step 6**: repos de programación avanzada adicionales (kernels CUDA/Triton custom, fine-tuning, RLHF) - **Step 10**: listas "awesome" curadas de seguridad DeepSeek
- [L59] > Si quieres cerrar esos gaps, dime cuál priorizas y lo investigo en un run nuevo.
- [L67] - (L76) score 4.5000 · RARO,COND — Si quieres cerrar esos gaps, dime cuál priorizas y lo investigo en un run nuevo. - (L68) score 1.8218 · RARO — Esta investigación se cerró anticipadamente - (L60) score 0.9885 · RARO — Tres razones estructurales:

### 4.2 Comprobaciones

- [L94] - Sin secuencia replicable completa. - Sin criterios de medicion.

### 4.3 Por que ocurre

- [L88] ### 4.3 Por que ocurre
- [L90] - [L58] ## Por qué no hay "repo de exploits V4.1"

## 5. Vacios declarados

- Sin secuencia replicable completa.

