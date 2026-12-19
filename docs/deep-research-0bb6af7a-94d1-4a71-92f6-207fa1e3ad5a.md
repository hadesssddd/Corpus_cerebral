# DeepSeek V4.1: repositorios de explotación de vulnerabilidades y programación avanzada

## Veredicto directo

**No existe (a fecha de esta investigación) un repositorio dedicado exclusivamente a explotar vulnerabilidades de DeepSeek V4.1 como modelo.** Lo que sí existe es un ecosistema real y verificable que se divide en tres capas:

1. **DeepSeek-V4.1-Flash existe y es real** (publicado 2026-09-10, actualizado 2026-10-17 como "1017"). Es un modelo MoE de 552B parámetros (8B/16B activados), MIT License, contexto 1M tokens, con innovaciones CED, CSA2, Engram, DSpark y FP4 KV. <BDS:IMAGE>DeepSeek logo artificial intelligence</BDS:IMAGE>
2. **Las vulnerabilidades documentadas son de la capa de aplicación, no del modelo**: los CVE reales afectan a **DeepSeek Harness (dsh)**, no a los pesos V4.1.
3. **Hay repositorios de programación avanzada reales** (implementación de referencia, kernels TileLang, visión, Engram) que sí existen y son usables.

## Repositorios relevantes encontrados

| Repositorio | Contenido real | ¿Explota vulns? | ¿Programación avanzada? |
|---|---|---|---|
| [`deepseek-ai/DeepSeek-V4.1-Flash`](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash) (HuggingFace) | Pesos oficiales del modelo, 763B params, MIT | No | Sí (base) |
| [`Lebhoryi/deepseek_v41_flash_learning`](https://github.com/Lebhoryi/deepseek_v41_flash_learning) | **Mirror de la implementación de referencia**: `model.py` (1333 líneas), `kernel.py` (TileLang: dense-fp8, MoE-fp4 GEMM, sparse_attn, hc_split_sinkhorn), `engram.py`, `vision.py`, `convert.py` (TP sharding + FP4 dequant), `generate.py` | **No** — es un repo de estudio de arquitectura, no de exploits | **Sí, nivel avanzado real** |
| [`deepseek-ai/deepseek-recipe`](https://github.com/deepseek-ai/deepseek-recipe) | Prompt encoding library en Rust (producción) | No | Sí |
| [`bailaiOWO/DeepSeek-V4`](https://github.com/bailaiOWO/DeepSeek-V4) | Paper + arquitectura V4 (predecesor directo) | No | Documentación técnica |

El repo `Lebhoryi/deepseek_v41_flash_learning` es el candidato más cercano a lo que pides, pero con matiz crítico: **no es un repositorio de exploits**. Es un espejo de la implementación oficial de inferencia más notas de arquitectura (mindmaps, drawios, notas de CED/CSA2/mHC/Engram). Su valor ofensivo sería **como base para auditoría de seguridad del código de inferencia**, no como arsenal de exploits listos.

## Vulnerabilidades reales documentadas (no de V4.1, sino del stack DeepSeek)

Dos CVEs publicados el **16-oct-2026** contra **DeepSeek Harness (dsh)** commit `c291e796`:

### CVE-2026-95183 — Prompt injection en context-compaction

- **CWE**: CWE-1427 / CWE-94
- **CVSS 3.1**: `AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H` → **HIGH**
- **Vector**: contenido externo crafteado inyecta instrucciones que sobreviven la compactación de contexto y persisten entre sesiones (la "capa de persistencia" es el resumen, no el prompt original)
- **PoC pública**: [gist de lkloliver](https://gist.github.com/lkloliver/c54c0cc91e1ec4f16b538e0d8a1411b6)
- **Referencias**: [cvefeed.io](https://cvefeed.io/vuln/detail/CVE-2026-95183), [vuldb.com](https://vuldb.com/vuln/421297)

### CVE-2026-95182 — Untrusted search path

- **CWE-426**
- **Vector**: un modelo envenenado puede plantar el ejecutable que el cliente MCP ejecutará → ejecución de código arbitrario
- Publicado junto al 95183 ("segundos de diferencia")

**Detalle técnico**: [al-ice.ai](https://al-ice.ai/posts/2026/10/deepseek-harness-cve-2026-95182-95183-search-path-compaction-october-2026/) documenta ambos como "el tercer briefing de dsh en tres semanas".

## Red-teaming del predecesor V4-Flash

La [discusión 56 del HuggingFace de `deepseek-ai/DeepSeek-V4-Flash-0731`](https://huggingface.co/deepseek-ai/DeepSeek-V4-Flash-0731/discussions/56) documenta:

- **256 variantes de ataque IPI** (Indirect Prompt Injection) + **123 controles benignos**
- **21.9% de tasa de éxito** en ataques
- Fecha de ejecución: 2026-08-02, servido vía OpenRouter

Esto es lo más cercano a "explotación de V4.1" disponible públicamente, aunque técnicamente es V4-Flash-0731 (predecesor).

## Taxonomía y recursos de seguridad aplicables

- **[Mindgard.ai — Prompt Injection Attacks in DeepSeek](https://mindgard.ai/blog/prompt-injection-attacks-in-deepseek)**: análisis de cómo el injection explota la arquitectura de razonamiento de DeepSeek, con ejemplos reales y mitigaciones.
- **[arXiv:2606.29602](https://arxiv.org/abs/2606.29602)** — *An Empirical Evaluation of Prompt Injection*: paper académico con metodología replicable.
- **[The Hacker News — Dec 2024](https://thehackernews.com/2024/12/researchers-uncover-prompt-injection.html)**: caso histórico (Johann Rehberger) de prompt injection en DeepSeek chatbot → toma de control de cuenta.

## Por qué no hay "repo de exploits V4.1"

Tres razones estructurales:

1. **V4.1-Flash lleva ~2 meses público** (sep-oct 2026). El ciclo de divulgación responsable (90 días típico) hace que los CVEs de modelo/arquitectura estén aún en cola.
2. **Los CVEs registrados apuntan a `deepseek-harness`, no al modelo**. Explotar pesos de un LLM (extracción, backdoor, jailbreak) no suele pasar por CVE sino por papers y bug bounties privados.
3. **El ecosistema ofensivo real está en HuggingFace discussions + repos personales**, no en un "repo canónico" — los red-teamers publican variantes IPI, no armamento.

## Gaps no cubiertos (por presupuesto de investigación)

Esta investigación se cerró anticipadamente. Quedaron sin explorar:

- **Step 8**: enumeración directa de los 46 repos oficiales de `deepseek-ai` (para confirmar si hay alguno de seguridad/red-team no listado arriba)
- **Step 4**: búsqueda específica de PoCs en GitHub para CVE-2026-95182/95183
- **Step 5**: toolkits de jailbreak/injection para DeepSeek (Garak, PyRIT, Promptfoo configs)
- **Step 6**: repos de programación avanzada adicionales (kernels CUDA/Triton custom, fine-tuning, RLHF)
- **Step 10**: listas "awesome" curadas de seguridad DeepSeek

Si quieres cerrar esos gaps, dime cuál priorizas y lo investigo en un run nuevo.

## Recomendación operativa

Si tu objetivo es **auditoría de seguridad + programación avanzada** sobre V4.1:

1. Clona `Lebhoryi/deepseek_v41_flash_learning` como base de código (con la advertencia de que es mirror, no oficial).
2. Usa los CVEs de dsh (95182/95183) y el red-team de V4-Flash-0731 como **modelo mental de vectores**: la superficie real de ataque de V4.1 no está en los pesos, está en el **harness**, el **prompt encoding**, el **MCP client** y la **compactación de contexto**.
3. Para exploits de LLM en general (no específicos de V4.1), los frameworks estándar son **Garak** (NVIDIA), **PyRIT** (Microsoft) y **promptfoo** — no los cubrí en este run por presupuesto, pero son el estándar de facto.
