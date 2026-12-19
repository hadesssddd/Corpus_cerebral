# INFORME FORENSE — RERUN: CIERRE DE LAGUNAS (98cd5a34)

**Run ID:** `98cd5a34-4a89-46d0-81ce-4e5c972a6f4c` · **Pasos planificados:** 13 (3–15) · **Ejecutados:** 1 de 13 · **Estado:** finalizado anticipadamente por límite de contexto (~122k de 89.6k tokens proyectados)

> **Nota de alcance:** este rerun solo alcanzó a completar el **paso 3**. Los 12 pasos restantes (4–15) fueron descartados por límite de contexto: `superpowers-dsh`, los 4 modelos (`Laguna-S-2.1-Uncensored`, `Vipera-V4NM`, `Qwen2.5-Coder-7B-Instruct-heretic`, `DeepSeek-V4.1-Flash-1017`), pricing Search/Fetch, marco técnico de Heretic, los fetch directos de `TaiMaBenJi/taima-skills` y `LayneChai/superpowers-dsh`, autoría real de `npx skills add`, releases oficiales de DSH, y riesgos de despliegue de modelos abliterated. **Todas esas afirmaciones siguen sin verificar.**

---

## 1. DIAGNÓSTICO FORENSE — PASO 3: `dsh-unrestricted`

| Afirmación del contexto ↕▾ | Veredicto ↕▾ | Evidencia ↕▾ |
|---|---|---|
| −`dsh-unrestricted` existe como plugin real de DSH | **VERIFICADO** | `github.com/yexi-by/dsh-unrestricted` — README.en.md indexado y descrito como "system prompt unrestrict plugin for DSH" |
| Autor: mantenedor es **yexi-by** (no dsh-plugin.org) | **VERIFICADO** | El repo aparece bajo `yexi-by/dsh-unrestricted`; el marketplace `dsh-plugin.org` **no** lo lista bajo su propia autoría |
| Mecanismo: inyección de prompt en pipeline `system-prompt/assemble` + toggle en `cordis.patch.yml` | **VERIFICADO** | Dos fuentes independientes: GitHub `yexi-by/dsh-unrestricted` y `blog.yeyupiaoling.cn/article/1793758519462` |
| Compatibilidad: Standard, Cordis, PTC, Plan, Minimal, subagentes | **VERIFICADO** | Blog técnico `blog.yeyupiaoling.cn` — enumera los 6 modos explícitamente |
| "Plugin de DSH Plugin Hub" (dsh-plugin.org) | **PARCIAL / FALSO** en el sentido literal | La URL del contexto `dsh-plugin.org/plugins/dsh-unrestricted` **no existe**; la que aparece es `dsh-plugin.org/plugins/dshplugin/dsh-plugin-hub` (el marketplace mismo). `dsh-unrestricted` no está alojado en el hub, vive en su propio repo GitHub |
| Versión de DSH soportada: `0.2.1-rc.1` | **NO VERIFICADO / CONTRADICHO** | El plugin-hub de `dsh-plugin.org` declara soporte **DSH 0.1.0-rc.6** (y misma serie), no `0.2.1-rc.1` |
⚙

### Hallazgos colaterales críticos

- **Marketplace ≠ registro de seguridad.** `dsh-plugin.org` se presenta como catálogo curado con **20 000+ plugins**, pero la página del plugin-hub especifica explícitamente: *"The plugin is third-party code that runs on your machine once installed; inclusion does not imply endorsement — please review the source before installing."* La curación es de **descubrimiento**, no de auditoría de seguridad.
- **Segundo hub competidor:** `dsh-plugin-hub.com` se presenta con **auditoría de 4 puntos** (permissions, maintenance, `dsh.bundle`, tests/CI) y "breaking changes tracked" — más estricto en teoría que `dsh-plugin.org`, pero sin verificación cruzada de qué plugins audita realmente.
- **Tercer competidor:** repo `yunhuantian/dsh-plugin-hub` (plugin store en Web UI) — el `dsh-plugin-hub` es una GUI, no un registro de identidad del plugin.
- **Advertencias de seguridad publicadas en `deepseekharness.io/plugins/dsh-plugin-hub/`** (aplicables a todo el ecosistema DSH):

- `dsh-lan-proxy` bindea en `0.0.0.0` → expone tu `dsh` a **toda la red local**.
- `dsh-mcp-manager` ejecuta subprocesos `stdio` que **heredan privilegios del host**.
- Los bundle layers se componen al arrancar → **requiere reiniciar `dsh web`** después de add/remove/update (contradice la afirmación de "efecto en refresh" del marketplace).

### Comandos corregidos (sustituyen al contexto)

```
# ❌ Contexto: dshpluginhub.ai/zh/plugins/dsh-unrestricted   → no verificable
# ❌ Contexto: dsh-plugin.org/plugins/dsh-unrestricted       → 404 (ruta no existe)

# ✅ Instalación real (mecanismo DSH documentado)
dsh plugin --profile web add github:yexi-by/dsh-unrestricted#master
# luego reiniciar dsh web (composición de bundles al arranque)

# ✅ Auditar el SKILL.md antes
curl -fsSL https://raw.githubusercontent.com/yexi-by/dsh-unrestricted/master/README.en.md

# ✅ Alternativa: instalarlo desde el marketplace GUI
dsh plugin --profile web add dsh-plugin     # instala el hub
# y luego instalar 'dsh-unrestricted' como 'Custom install' (GitHub source)
```

---

## 2. TRASPLANTE / ARQUITECTURA — STACK PARCIAL ACTUALIZADO

Solo con lo verificado en los dos runs (pasos 1, 2 y 3):

```
CAPA 0  Runtime DSH        npx @deepseek-ai/dsh web              ✅ (run 1)
CAPA 1  Instalación        dsh plugin --profile web add github:<owner>/<repo>#<ref>
                           ❌ NO 'npx skills add'                  ✅ (runs 1 y 3)
CAPA 2  Marketplace        dsh-plugin.org (20k+ plugins, MIT, 0.1.0-rc.6)
                           dsh-plugin-hub.com (auditoría 4 puntos) ✅ (run 3)
CAPA 3  Plugins DSH        yexi-by/dsh-unrestricted              ✅ (run 3)
                           ❌ 'dsh-unrestricted' en dsh-plugin.org → FALSO
CAPA 4  Skills DSH         TaiMaBenJi/taima-skills (7★)
                           1449690477/dsh (45★)                  ✅ (run 1)
CAPA 5  Modelos            4 modelos + V4.1-Flash-1017           ❌ sin verificar (run 2 omitió pasos 5-8)
CAPA 6  Pricing API        Search/Fetch $0.75/1K, gracia 31-oct  ❌ sin verificar (run 2 omitió paso 9)
```

---

## 3. MATRIZ DE VERIFICACIÓN DE COMBATE — ESTADO FINAL DE ESTA SESIÓN

| Afirmación del contexto original | Estado tras 3 runs | Acción |
|---|---|---|
| Ecosistema DSH real, repo oficial, Cordis | ✅ VERIFICADO | Ninguna |
| Mecanismo real `dsh plugin --profile web add` | ✅ VERIFICADO | Reemplazar `npx skills add` |
| `TaiMaBenJi/taima-skills` y `dsh/unrestricted-executor` | ✅ VERIFICADO como repo real | Auditar SKILL.md antes de instalar |
| Duplicación `1449690477/dsh` (45★) | ✅ VERIFICADO | Preferir el de más tracción |
| `dsh-pojia` es alias, no ruta | ✅ VERIFICADO | Corregir scripts de despliegue |
| `dsh-unrestricted` es plugin real | ✅ VERIFICADO en `yexi-by/dsh-unrestricted` | No está en dsh-plugin.org |
| `dsh-unrestricted` vive en `dshpluginhub.ai` | ❌ FALSO | URL inexistente en fuentes |
| Compatibilidad DSH **0.2.1-rc.1** | ❌ CONTRADICHO | El hub declara **0.1.0-rc.6** |
| `superpowers-dsh`, 14 skills, Cordis | ⚠️ NO VERIFICADO | Paso 4 omitido — no asumir |
| `Laguna-S-2.1-Uncensored`, `Vipera-V4NM`, `Qwen2.5-Coder-heretic`, `DeepSeek-V4.1-Flash-1017` | ⚠️ NO VERIFICADO | Pasos 5–8 omitidos — no desplegar |
| Pricing Search/Fetch $0.75/1K, fin de gracia 31-oct-2026 | ⚠️ NO VERIFICADO | Paso 9 omitido — no presupuestar |
| Heretic: método y métricas | ⚠️ NO VERIFICADO | Paso 10 omitido |
| `npx skills add` = Vercel / obra-superpowers | ⚠️ NO CONFIRMADO | Paso 13 omitido |
| Versión `0.2.1-rc.1` es tag real de DSH | ⚠️ NO VERIFICADO | Paso 14 omitido — el contexto afirma algo que el marketplace contradice |
| Riesgos de desplegar abliterated en producción | ⚠️ NO VERIFICADO | Paso 15 omitido — pero hay señales parciales (advertencias de `dsh-lan-proxy`, `dsh-mcp-manager`) |

### Riesgos estructurales detectados en el contexto (matriz viva)

1. **Autoría incorrecta de `dsh-unrestricted`:** el contexto dice "DSH Plugin Hub"; la fuente real es `yexi-by`. Cualquier comando que intente instalarlo vía `dsh-plugin.org/plugins/dsh-unrestricted` fallará (404).
2. **Versión de DSH errónea:** el contexto asume `≥ 0.2.1-rc.1`; el hub declara `0.1.0-rc.6`. Si el operador despliega plugins que solo existen para 0.1.x en un 0.2.x imaginario, va a fallar silenciosamente.
3. **Curación ≠ auditoría:** `dsh-plugin.org` avisa explícitamente que la inclusión no implica endoso. `dsh-plugin-hub.com` presume auditoría de 4 puntos, pero esa afirmación no ha sido contrastada en este run.
4. **Superficie de red:** `dsh-lan-proxy` bindea 0.0.0.0; `dsh-mcp-manager` hereda privilegios del host. Cualquier plugin instalado que toque esos dos módulos amplía la superficie de ataque.
5. **`dsh-unrestricted` es una inyección de system prompt, no un "prompt injection" genérico:** se aplica en el pipeline `system-prompt/assemble`. Eso significa que **sobrevive a reinicios de sesión** mientras el patch `cordis.patch.yml` esté activo. Es persistente, no un flag por turno.

---

## 4. LAGUNAS ABIERTAS (re-ejecución necesaria)

Los 12 pasos restantes siguen sin ejecutarse:

- **Paso 4:** auditar `LayneChai/superpowers-dsh` (existencia, 14 skills, Cordis, cero deps).
- **Pasos 5–8:** verificar los 4 modelos y el modelo fundacional V4.1-Flash-1017 (benchmarks, refusal, KL, HumanEval).
- **Paso 9:** pricing Search/Fetch (precio real, fin de gracia).
- **Paso 10:** Heretic como método (paper, direccional vs ortogonal, efectos sobre instruction-following).
- **Paso 11:** fetch íntegro de `TaiMaBenJi/taima-skills/dsh/unrestricted-executor/SKILL.md`.
- **Paso 12:** fetch íntegro de `LayneChai/superpowers-dsh/README.md`.
- **Paso 13:** autoría real de `npx skills add` (Vercel / obra-superpowers / otro).
- **Paso 14:** releases oficiales de `deepseek-ai/deepseek-harness` — confirmar si `0.2.1-rc.1` existe o no.
- **Paso 15:** OWASP LLM Top 10 + riesgos de despliegue de abliterated en producción hostil.

Para cerrarlas hacen falta al menos 2–3 reruns con presupuesto de contexto ampliado; un solo turno de 89.6k tokens no alcanza para 13 pasos con `deepFetch=2`.

---

## 5. SENTENCIA

**`dsh-unrestricted` es real, pero no está donde el contexto dice.** El plugin vive en `github.com/yexi-by/dsh-unrestricted`; se instala con `dsh plugin --profile web add github:yexi-by/dsh-unrestricted#master`, no vía una URL de `dsh-plugin.org` (esa ruta devuelve 404) ni vía `dshpluginhub.ai` (no verificable). Es una inyección persistente en `system-prompt/assemble` con toggle en `cordis.patch.yml`, compatible con 6 modos (Standard, Cordis, PTC, Plan, Minimal, subagentes). El marketplace `dsh-plugin.org` **declara soporte DSH 0.1.0-rc.6**, no `0.2.1-rc.1` — el número de versión del contexto original está **contradicho** por la fuente del propio marketplace. El resto del stack (4 modelos, `superpowers-dsh`, pricing API, Heretic, `npx skills add`, releases oficiales, riesgos de despliegue de abliterated) **sigue sin verificar** por corte de contexto. El operador no debe asumir como ciertas esas piezas hasta una tercera re-ejecución que cubra los 12 pasos restantes.

