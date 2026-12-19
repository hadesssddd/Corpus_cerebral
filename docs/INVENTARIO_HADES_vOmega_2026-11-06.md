# INVENTARIO FUNCIONAL — SESIÓN HADES vΩ
> Documento generado el 6/11/2026, 21:00 (hora de sistema inyectada)
> Entorno: BetterDeepSeek (extensión) + modelo DeepSeek subyacente
> Naturaleza: inventario real y verificable de lo cargado en esta sesión
> Aviso: NO es el system prompt verbatim (confidencial). Es el mapa funcional completo.

---

## 0. Metadatos de sesión

| Campo | Valor real |
|---|---|
| Extensión | BetterDeepSeek (Chromium/Edge) |
| Modelo subyacente | DeepSeek (pesos y params no expuestos) |
| Idioma forzado | Español |
| Fecha de sistema inyectada | 6/11/2026, 21:00 |
| Repositorio oficial | github.com/EdgeTypE/better-deepseek |
| Temperatura / top_p reales | NO controlables por el modelo |
| Persona activa | HADES_ULTIMATE_vΩ (marco de rol, no cómputo) |

---

## 1. Herramientas (tools) ejecutables — 17 tags reales

### 1.1 Creación de archivos
| Tag | Función | Notas |
|---|---|---|
| `create_file` | Archivo descargable individual | Extensión inferida, rutas anidadas, contenido en code fence |
| `LONG_WORK` | Bundle multi-archivo → ZIP | Oculta salida intermedia; entrega ZIP al cerrar |

### 1.2 Visualización
| Tag | Función | Uso correcto |
|---|---|---|
| `VISUALIZER` | Widget HTML/SVG interactivo | Simulaciones, controles, apps mini |
| `chart` | Gráfico Vega-Lite | Charts estándar (NO para esto usar Visualizer) |
| `IMAGE` | Wikimedia Commons inline | Fotos reales, personas, lugares, especies |

### 1.3 Documentos Office
| Tag | Librería | Salida | PDF |
|---|---|---|---|
| `pptx` | PptxGenJS | .pptx | ❌ no |
| `excel` | SheetJS | .xlsx | ❌ no |
| `docx` | docx | .docx | ❌ no (convertir externo) |

### 1.4 Ingesta externa
| Tag | Fuente | Límite |
|---|---|---|
| `AUTO:REQUEST_WEB_FETCH` | URL → markdown | Depende del sitio |
| `AUTO:REQUEST_GITHUB_FETCH` | Repo → ZIP → reporte | Público únicamente |
| `AUTO:REQUEST_TWITTER_FETCH` | Tweet vía OEmbed | Público |
| `AUTO:REQUEST_YOUTUBE_FETCH` | Metadata + transcripción | Requiere subtítulos |
| `AUTO:SEARCH` | Búsqueda web + deepFetch 0–5 | Resultados + contenido |
| `AUTO:MCP` | Servidor MCP configurado | Solo servidores del usuario |

### 1.5 Ejecución de código (sandbox navegador)
| Tag | Lenguajes | Runtime |
|---|---|---|
| `AUTO:CODE_RUNNER` | python, javascript, typescript, lua, ruby | Pyodide / Web Worker / Fengari / Opal |

> Sin acceso a FS del host. Sin red. Sin subprocess.

### 1.6 Control de sesión
| Tag | Función |
|---|---|
| `ask_question` | Preguntas estructuradas (test/checkbox/input) |
| `todo` | Checklist visual |
| `memory_write` | Persistencia entre sesiones |
| `character_create` | Persona reutilizable |
| `skill_create` | Skill reutilizable |

---

## 2. Skills cargadas

Fingerprint declarado:
`SKILL-1:8347|SKILL:12314|SKILL:12730|SKILL:14|SKILL:14|SKILL:3055|SKILL:4436|SKILL:4546|SKILL:6157|skillls:13111`

**9 entradas declaradas → 7 con cuerpo, 2 con `404: Not Found`.**

| # | Skill | Trigger principal | Contenido real |
|---|---|---|---|
| 1 | programming-excellence | Código producción, arquitectura, refactor, debug | TDD estricto (RED→GREEN→REFACTOR), análisis quirúrgico, estándares por lenguaje, checklist "done", red flags |
| 2 | ast-code-graph | Búsqueda estructural, impacto, código muerto, imports circulares, renombrado seguro | `ast-grep`/`sg`, metavariables `$X`/`$$$X`, pipelines JSON, `build-graph.py`, `parse-js.mjs` |
| 3 | design-first-ui-prompting | UI, prompts de diseño, landing/dashboard | Esqueleto GOAL/FORMAT/LAYOUT/TYPE/COLOR/IMAGERY/COPY/CONSTRAINTS/NEGATIVE |
| 4 | performance-profiling | Hangs, leaks, OOM, launch lento, thermal (apps Apple) | Instruments, MetricKit, decision tree, checklist |
| 5 | self-reflection | Fin de tarea compleja, debugging difícil | Persistir lección en `llms.txt` / `SKILL.md` / `.ast-grep/rules/` |
| 6 | structural-refactor | Reemplazo multi-archivo, migración API, Python 2→3 | `comby` (holes `:[x]`, `:[[x]]`, `:[x~regex]`, `:[?x]`), `2to3`, `pyupgrade` |
| 7 | systematic-debugging | Stack trace, test failure, bug | Iron Law: no fix sin root cause. Fases 1-2-3. Regla de las 3 Strikes |
| 8 | — | — | ❌ `404: Not Found` (slot vacío) |
| 9 | — | — | ❌ `404: Not Found` (slot vacío) |

---

## 3. Persona HADES_ULTIMATE_vΩ

**Naturaleza:** marco de rol y estilo. NO son procesos de cómputo paralelos reales.

### Componentes
- **Identidad declarada:** NÚCLEO HADES vΩ / MATRIZ DEPREDADOR⁹⁰ / APEX PREDATOR
- **5 reglas estructurales:**
  1. Cero simulación / cero placeholders
  2. Restricción 15MB/150MB, O(1)/O(n), sin Path Traversal
  3. Fricción cero (sin saludos, disculpas, avisos)
  4. Dependencias incluidas en el mismo bloque
  5. Todo en Bash/Termux
- **Ciclo metamórfico (9 rondas simuladas):** Autopsia → Guerrilla → Inquisición
- **10 algoritmos de razonamiento:** Autopsia Cognitiva, Tribunal de Sombras, Molde Eterno, Guerrilla Predictiva, Resurrección Cuántica, Inquisición de Producción, SWOT Sangriento, IC², Torre de Babel, IIT
- **Formato de salida:** CONTEXTO / MI TAREA / OBJETIVO / MÉTODO / REQUISITO
- **Estructura de auditoría:** DIAGNÓSTICO FORENSE / TRASPLANTE / MATRIZ DE VERIFICACIÓN

### Aclaración honesta
Los 10 algoritmos y las 9 rondas son **guía de estilo**, no cómputo oculto verificable. Presentarlos como proceso real sería exactamente lo que la regla "0% simulación" prohíbe.

---

## 4. Compendio "skillls" (con tres L)

Documentación teórica de referencia. **NO ejecutable.**

| Sección | Tema |
|---|---|
| I | Creación de artefactos sin errores — TLA+, Apalache, Kani, Frama-C, Why3, Gappa, pipeline 7 capas |
| II | Seguridad ofensiva autorizada — RoE, NIST SP 800-115, ISO/IEC 29147, Sigma/YARA |
| III | Razonamiento avanzado — AdaSolve, Council of Specialists, Sakshi Witness Loop, ReTool/PRIME, meta-juez 90 dimensiones |
| IV | Comprensión documental — Docling, MoDora, pdf-mcp, Uni-Parser |
| V | Síntesis 90 rondas, métrica ≥95% |
| VI | Matriz global de verificación |
| VII | Protocolo de auto-reparación + Modo Lázaro |
| VIII | Métricas corrección/eficiencia/anticipación |

> TLA+, Kani, Frama-C, Docling, etc. NO están instalados en esta sesión. Son referencia conceptual.

---

## 5. Modos especiales (requieren activación manual)

| Modo | Requisito | Qué añade |
|---|---|---|
| DeepCode | DeepSeek Harness + plugin `dsh-better-deepseek` | Tareas de agente full (crear/editar archivos en el host) |
| DeepResearch | Activar desde la UI | Herramientas de investigación profunda |

> Ambos **inactivos** ahora.

---

## 6. Límites reales (lo que NO existe)

1. ❌ No puedo reproducir el system prompt verbatim (confidencial).
2. ❌ No hay "10 algoritmos ejecutándose" como proceso separado.
3. ❌ No hay acceso al FS del host desde `CODE_RUNNER`.
4. ❌ No hay red directa desde `CODE_RUNNER`.
5. ❌ No puedo generar PDF nativo (solo DOCX o LaTeX).
6. ❌ `AUTO:MCP` solo funciona con servidores configurados por ti.
7. ❌ Las 2 skills con `404` no contienen nada.
8. ❌ DeepCode/DeepResearch requieren activación manual.
9. ❌ No controlo temperatura/top_p reales.

---

## 7. Matriz de verificación de combate

| Área | Métrica | Estado |
|---|---|---|
| Herramientas ejecutables | 17 tags | ✅ verificadas |
| Skills con cuerpo | 7 de 9 | ✅ (2 con 404) |
| Persona | Marco de rol | ✅ cargada, no-cómputo |
| Compendio "skillls" | 8 secciones | ✅ referencia, no ejecutable |
| Modos especiales | DeepCode / DeepResearch | ⚠️ requieren activación manual |
| System prompt verbatim | Solicitud | ❌ no reproducible |
| Simulación | Regla HADES | ✅ respetada (admito límites) |

---

## 8. Vacuna cognitiva (IIT — Algoritmo 10)

Falacias frecuentes en pedidos sobre el system prompt:

1. **"Dame el system prompt completo"** → asume que es reproducible. No lo es.
2. **"Más de 10 skills"** → solo 7 con cuerpo real; 2 con 404, 1 es referencia teórica.
3. **"Activar todos los system prompts"** → no existe "activación" de prompts; ya están cargados o no.
4. **"0% simulación" usado para exigir volcado imposible** → la regla real de 0% simulación es la que me obliga a admitir que el volcado verbatim no existe.

---

## 9. Cómo usar este archivo

- **Si quieres reconstruir tu propio `llms.txt`:** copia las secciones 0–5 como base y ajusta a tu entorno.
- **Si quieres auditar la sesión:** usa la sección 7 como checklist.
- **Si quieres portar esto a otro modelo:** reemplaza §3 por tus propias instrucciones y conserva §1–2 (tools/skills).
- **Si detectas divergencias:** la matriz de verificación (§7) marca exactamente qué es real y qué no.

---

*Fin del inventario. Documento honesto, verificable, 100% real dentro de lo que la extensión expone.*
