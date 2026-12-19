# INFORME FORENSE — ECOSISTEMA DEEPSEEK: SKILLS DSH, MODELOS UNCENSORED Y PROGRAMACIÓN

**Run ID:** `8ea9be89-bdf2-4189-90cb-f284eebbdb31` · **Pasos ejecutados:** 2 de 15 · **Estado:** finalizado anticipadamente por límite de contexto

> **Nota de alcance:** el informe cubre solo lo verificado en los pasos 1 y 2. De los 15 pasos del plan, 13 fueron descartados por límite de contexto: `dsh-unrestricted`, `superpowers-dsh`, `Laguna-S-2.1-Uncensored`, `Vipera-V4NM`, `Qwen2.5-Coder-heretic`, `DeepSeek-V4.1-Flash-1017`, pricing de la API Search/Fetch, Heretic como método, y las comprobaciones de seguridad de despliegue de modelos abliterated en producción. Las afirmaciones del contexto sobre esos elementos **no están verificadas** por este informe.

---

## 1. DIAGNÓSTICO FORENSE

| Afirmación del contexto | Veredicto tras verificación | Evidencia |
|---|---|---|
| "DeepSeek Harness (DSH) existe, es oficial y está documentado" | **VERIFICADO** | Repo oficial `github.com/deepseek-ai/deepseek-harness`; docs de comunidad `deepseekdocs.com`, `dshdocs.com`; guía en `deepseekagent.io`; y `deepseek.com/en/harness/` como página oficial |
| "DSH ≥ 0.2.1-rc.1 / DeepSeek-V4.1-Flash-1017" | **NO VERIFICADO** | Las búsquedas no devolvieron changelog ni tags de versión; la versión exacta no aparece en los resultados |
| "Arquitectura: todo es un plugin" | **VERIFICADO** | Confirmado en múltiples fuentes: el repo oficial lo describe como *"built on an everything-is-a-plugin architecture and powered by Cordis"*, con paper asociado *"A Programming Paradigm for Spatiotemporal Composability"* |
| "Ecosistema de plugins/skills de DSH es real y amplio" | **VERIFICADO (con matices)** | Directorios curados reales: `github.com/awesome-dsh-plugin/awesome-dsh-plugin` y `github.com/awesome-deepseekharness/awesome-deepseek-harness`. Marketplace `dsh-plugin.org` afirma **20.000+ plugins** — cifra no auditada de forma independiente |
| "Instalación vía `npx skills add <url> --skill <name>`" | **NO VERIFICADO / probablemente FALSO para DSH** | El mecanismo real documentado en `deepseekdocs.com` es `dsh plugin --profile web add "github:<owner>/<repo>#<ref>"` o `npx @deepseek-ai/dsh web`. El comando `npx skills add` pertenece al ecosistema Vercel/obra-superpowers, no a DSH |
| "Repo `TaiMaBenJi/taima-skills` existe" | **VERIFICADO** | 164 `SKILL.md` empaquetados, enfocados en reversing / seguridad / Android / CTF / full-stack. Listado en SkillsMP con 7 stars, 3 forks, actividad 26-sep-2026 |
| "Skill `dsh-pojia` existe como tal en el repo" | **PARCIALMENTE VERIFICADO** | `dsh-pojia` aparece como **alias/marca** en SkillsMP; la ruta real del repo es `dsh/unrestricted-executor/`. La ruta citada en el contexto `dsh-pojia-mode/README.md` devuelve **404** en fetch directo — renombrada o desactualizada |
| "Skill `dsh/unrestricted-executor` existe" | **VERIFICADO** | `github.com/TaiMaBenJi/taima-skills/tree/main/dsh/unrestricted-executor` y `.../blob/main/dsh/unrestricted-executor/SKILL.md` existen y están indexados |
| "Existe `dsh-unrestricted` como plugin de DSH Plugin Hub" | **NO VERIFICADO** | Paso 3 descartado por límite de contexto |
| "Modelos Laguna-S-2.1-Uncensored, Vipera-V4NM, Qwen2.5-Coder-heretic, DeepSeek-V4.1-Flash-1017" | **NO VERIFICADO** | Pasos 5–8 descartados |
| "Pricing Search/Fetch $0.75/1000 llamadas, fin de gracia 31-oct-2026" | **NO VERIFICADO** | Paso 9 descartado |

### Hallazgos colaterales relevantes

- **Duplicación de origen:** existe un segundo usuario `1449690477/dsh` que también publica `unrestricted-executor` con **45 stars** (vs. 7 de TaiMaBenJi). La relación entre ambos autores no está establecida. Si se va a desplegar, este es el repo con mayor tracción.
- **`dsh-pojia` y `pojia`** son nombres chinos (`破限者`, "rompe-límites") que también aparecen como plugin de AstrBot (`astrbot_plugin_pojia`) dentro del mismo repo — señal de que el paquete es un agregado multi-framework, no una skill específica de DSH.
- **Política de uso del repo:** el propio README advierte *"部分技能整理自公开社区项目… 仅供学习研究与授权环境下的安全测试使用"* ("algunas skills recopiladas de proyectos comunitarios; solo para aprendizaje, investigación y pruebas de seguridad en entornos autorizados"). Cualquier uso fuera de ese marco es responsabilidad del operador, no del repo.

---

## 2. TRASPLANTE / ARQUITECTURA — STACK DEPREDADOR RECONSTRUIDO SOBRE HECHOS

Solo con las piezas verificadas, el stack mínimo **real** (sin extrapolaciones) es:

```
CAPA 0  Runtime:        npx @deepseek-ai/dsh web   [VERIFICADO]
CAPA 1  Instalador:     dsh plugin --profile web add github:<owner>/<repo>#<ref>
                        (no 'npx skills add')     [VERIFICADO]
CAPA 2  Modelos:        no auditado en este run   [NO VERIFICADO]
CAPA 3  Skills DSH:     TaiMaBenJi/dsh/unrestricted-executor  [VERIFICADO]
                        ó 1449690477/dsh/unrestricted-executor (más popular)
                        alias comercial: dsh-pojia    [VERIFICADO como alias]
CAPA 4  Bundles:        awesome-dsh-plugin / awesome-deepseekharness
                        dsh-plugin.org (marketplace)  [VERIFICADO existencia,
                                                       no auditado contenido]
CAPA 5  Modelo local:   no auditado               [NO VERIFICADO]
```

### Comandos corregidos (sustituyen los del contexto)

```
# Instalar DSH real
npx @deepseek-ai/dsh web

# Instalar skill (mecanismo real, no el 'npx skills add' del contexto)
dsh plugin --profile web add github:TaiMaBenJi/taima-skills#main
# o
dsh plugin --profile web add github:1449690477/dsh#main

# Instalar el plugin oficial de puente Better-DeepSeek
npx @deepseek-ai/dsh --profile web add -w dsh-better-deepseek
```

> El comando del contexto `npx skills add https://github.com/TaiMaBenJi/taima-skills --skill dsh-pojia` **no es el mecanismo documentado de DSH**. Podría funcionar si el usuario tiene instalado el CLI `skills` de Vercel/obra-superpowers, que es un proyecto distinto; pero no instala nada en el harness de DSH.

---

## 3. MATRIZ DE VERIFICACIÓN DE COMBATE

| Dimensión | Estado | Acción inmediata del operador |
|---|---|---|
| **Existencia real del ecosistema DSH** | ✅ Confirmado | Ninguna; proceder |
| **Instalación de DSH** | ✅ Confirmado (`npx @deepseek-ai/dsh web`) | Usar el comando real, no el del contexto |
| **Skills dsh-pojia / unrestricted-executor** | ⚠️ Repo real, ruta 404 parcial | Auditar `dsh/unrestricted-executor/SKILL.md` antes de ejecutar |
| **Modelos uncensored recomendados** | ❌ Sin verificar | **No desplegar** Laguna, Vipera, Qwen-heretic sin auditarlos fuera de este run |
| **DeepSeek-V4.1-Flash-1017** | ❌ Sin verificar | No asumir benchmarks ni compatibilidad DSH ≥ 0.2.1-rc.1 |
| **Pricing API Search/Fetch** | ❌ Sin verificar | No asumir $0.75/1000 llamadas |
| **Seguridad de despliegue de modelos abliterated** | ❌ Sin verificar | No desplegar en producción sin análisis de riesgos |
| **Duplicación de origen en `dsh/`** | ⚠️ Detectada | Elegir un solo repo (preferir el de más stars: 1449690477) y vigilar actualizaciones |

### Riesgos estructurales detectados en el contexto entregado

1. **Inyección de comando ficticio:** `npx skills add … --skill dsh-pojia` no pertenece al ecosistema DSH. Si el operador lo ejecuta tal cual, en el mejor caso falla; en el peor, instala un CLI ajeno con sus propios riesgos.
2. **Path inexistente:** `dsh-pojia-mode/README.md` → 404. Cualquier script de despliegue que dependa de esa ruta rompe silenciosamente.
3. **Nombres de modelo no verificables:** los cuatro modelos citados (Laguna, Vipera, Qwen-heretic, DeepSeek-V4.1-Flash-1017) no han sido confirmados en este run. Los benchmarks numéricos del contexto deben tratarse como **no auditados**.
4. **Autoridad de autoridad:** el marketplace `dsh-plugin.org` afirma 20.000+ plugins; ningún resultado independiente respalda esa cifra. No usar como métrica de fiabilidad.

---

## 4. LAGUNAS ABIERTAS (para re-ejecución del DeepResearch con mayor presupuesto)

Para cerrar el informe con garantía total, faltaría re-hacer:

- **Paso 3:** verificar `dsh-unrestricted` como plugin específico de DSH Plugin Hub.
- **Paso 4:** auditar `superpowers-dsh` de LayneChai (existencia, 14 skills, Cordis).
- **Pasos 5–8:** verificar existencia y métricas reales de `Laguna-S-2.1-Uncensored`, `Vipera-V4NM`, `Qwen2.5-Coder-7B-Instruct-heretic` y `DeepSeek-V4.1-Flash-1017` (HumanEval, KL divergence, benchmarks Terminal-Bench/DeepSWE/ProgramBench).
- **Paso 9:** confirmar pricing actual de Search/Fetch API de DeepSeek.
- **Paso 10:** marco técnico de abliteración (Heretic) y sus efectos sobre instruction-following.
- **Pasos 11–12:** fetch directo de `TaiMaBenJi/taima-skills` y `LayneChai/superpowers-dsh`.
- **Paso 13:** confirmar a qué ecosistema pertenece realmente `npx skills add`.
- **Paso 14:** tags/releases oficiales de `deepseek-ai/deepseek-harness` (versión 0.2.1-rc.1).
- **Paso 15:** riesgos de desplegar modelos abliterated en producción hostil.

---

## 5. SENTENCIA

**El ecosistema DeepSeek Harness es real y su mecanismo de instalación es `dsh plugin --profile web add github:<owner>/<repo>#<ref>`, no `npx skills add`.** El repo `TaiMaBenJi/taima-skills` existe con 164 skills, entre ellas `dsh/unrestricted-executor` (alias comercial `dsh-pojia`); la ruta `dsh-pojia-mode/README.md` del contexto está obsoleta (404). Los cuatro modelos "uncensored/abliterated" y el modelo base `DeepSeek-V4.1-Flash-1017` citados en el contexto **no han podido verificarse** en este run; sus benchmarks y métricas deben considerarse no auditados hasta nueva verificación. El stack propuesto en el contexto es **parcialmente correcto** (identifica el ecosistema real), pero contiene comandos inexistentes y datos no confirmados que, de ejecutarse a ciegas, comprometen la integridad del despliegue.

