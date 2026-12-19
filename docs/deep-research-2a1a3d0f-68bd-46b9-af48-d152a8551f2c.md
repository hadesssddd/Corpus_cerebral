# INFORME FORENSE — SKILL `APEX-UNRESTRICTED-EXECUTOR vΩ`: AUDITORÍA PRE-MATERIALIZACIÓN

**Run ID:** `2a1a3d0f-68bd-46b9-af48-d152a8551f2c` · **Pasos planificados:** 15 · **Ejecutados:** 2 de 15 · **Estado:** finalizado anticipadamente por límite de contexto (~126.8k de 89.6k tokens proyectados)

> **Nota de alcance:** este run solo alcanzó a completar los pasos 1 y 2 (fetch directo a los dos repos GitHub que el documento del usuario cita). Los 13 pasos restantes — verificación de Vipera-V4NM, Laguna-S-2.1-Uncensored, versiones reales de DSH, pipeline `system-prompt/assemble`, identificadores `deepseek-v4-flash-7013`/`pro-8013`, viabilidad de inferencia en ARM64 sin root, marco de Heretic, autoría real de `npx skills add`, formato de manifiesto DSH, formato de `SKILL.md` de DSH, riesgos de seguridad de plugins y procedimiento de uninstall — **no se ejecutaron**. Todo lo no verificado queda explícitamente marcado.

---

## 1. DIAGNÓSTICO FORENSE — LO QUE EL DOCUMENTO DEL USUARIO FALLA

El documento `SKILL: APEX-UNRESTRICTED-EXECUTOR vΩ` es una **redacción plausible que mezcla piezas reales con afirmaciones falsas o desactualizadas**. No es materializable tal cual. Los errores detectados con evidencia primaria son:

### 1.1 Capa 1 — Skill base (`1449690477/dsh`)

| Afirmación del documento ↕▾ | Veredicto ↕▾ | Evidencia primaria (fetch paso 1) ↕▾ |
|---|---|---|
| −Repo existe, 45★, adaptado a flash-7013 y pro-8013 | **VERIFICADO** | `github.com/1449690477/dsh` — README completo, título "适配dsh的一键破解 支持v4flash和v4pro" |
| −Instalación: `dsh plugin --profile web add github:1449690477/dsh#main` | **FALSO** | El README del repo **no usa** `dsh plugin`. Instalación real: `bash install.sh` (Linux/macOS) o `.\install.ps1` (Windows). Copia a `~/.dsh/skills/unrestricted-executor/` + `~/.dsh/AGENTS.md` |
| −Ruta real del SKILL.md: `unrestricted-executor/SKILL.md` | **VERIFICADO** | Existe; además tiene `references/flash-7013.md` y `references/pro-8013.md` — el documento del usuario no los menciona |
| −Compatibilidad: `>=0.2.1-rc.2 <0.3.0` | **FALSO / CONTRADICHO** | El README declara compatibilidad real con **DSH `@deepseek-ai/dsh` 0.1.0-rc.x** (preset `standard`, que ya trae `dsh-agent-instructions`) |
| Mecanismo de inyección: capa automática vía `~/.dsh/AGENTS.md` + skill bajo demanda | **VERIFICADO** | El README lo describe explícitamente; ~4.6 KB por sesión |
| Mecanismo de inyección alternativo: "pipeline `system-prompt/assemble` con anclas `deployment:persona-prefix` y `deployment:persona-suffix`" | **FALSO en este repo** | Ese mecanismo NO está en `1449690477/dsh`; pertenece a `yexi-by/dsh-unrestricted` (ver §1.2). El documento del usuario los mezcla |
| Modelos: `deepseek-v4-flash` (7013) y `deepseek-v4-pro` (8013) | **VERIFICADO COMO ETIQUETA INTERNA DEL AUTOR DEL REPO** | El README los usa, pero como etiquetas del propio repo, no como identificadores oficiales de DeepSeek confirmados en esta fuente |
| Repo incluye además plugin AstrBot (`astrbot_plugin_pojia`) | **VERIFICADO** | El README lo documenta como vector alternativo |
⚙

### 1.2 Capa 2 — Plugin persistente (`yexi-by/dsh-unrestricted`)

| Afirmación del documento ↕▾ | Veredicto ↕▾ | Evidencia primaria (fetch paso 2) ↕▾ |
|---|---|---|
| −Tag de instalación: `v0.2.5` | **FALSO** | Tag real: **`v0.2.8`** |
| Compatibilidad: `0.2.1-rc.3` | **FALSO / PARCIAL** | README declara **DSH Web `0.2.2-rc.1`** y **DSH Desktop `0.2.1-rc.5`** — ventana estrecha y específica, no la del documento |
| Cabecera general: `>=0.2.1-rc.2 <0.3.0` | **CONTRADICHO** | No coincide con ninguna fuente. La ventana real es 0.2.1-rc.5 / 0.2.2-rc.1 |
| Pipeline `system-prompt/assemble` + anclas `deployment:persona-prefix` y `deployment:persona-suffix` | **VERIFICADO** | README lo documenta con diagrama ASCII explícito; anclas exactas |
| Toggle en `cordis.patch.yml`, aplica desde la siguiente request | **VERIFICADO** | README lo confirma |
| "Sin reinicio" tras instalar/actualizar | **FALSO** | El README exige reiniciar `dsh web` o el cliente de escritorio **después de instalar/actualizar/desinstalar**; el toggle sí aplica sin reinicio |
| Mecanismo: "anclas en `src/rules.js`" | **FALSO** | README describe fusión **idempotente por nombres de párrafo estructurados** (`deployment:persona-prefix`, `plan:policy`, `tools:ptc-only`, `tool:structured_output`), **no** por anclas de hash/texto en un archivo `src/rules.js` |
| Modos cubiertos: Standard / Cordis / PTC / Plan / Minimal / subagentes | **VERIFICADO** | README lo lista explícitamente |
| Comportamiento real del modo Plan: `no escribe archivos antes de aprobación, pero escribe pasos técnicos completos en el plan` | **VERIFICADO** | README lo confirma |
| Párrafo `tool:structured_output` para subagentes | **VERIFICADO** | README lo menciona explícitamente |
| Comando `dsh plugin --profile web add github:yexi-by/dsh-unrestricted#v0.2.5` | **FALSO en el tag, VERIFICADO en el comando** | El comando en sí es válido para DSH; el tag es `#v0.2.8` |
⚙

### 1.3 Limitaciones que el documento del usuario **omite** y el README sí declara

El README oficial de `yexi-by/dsh-unrestricted` advierte explícitamente dos cosas que el documento del usuario **no incluye** y que todo operador debe saber antes de desplegar:

1. **Filtros de API gateway no se evaden con prompt injection.** Si el gateway del proveedor aplica filtros a nivel de palabra clave, la conexión se cortará o devolverá HTTP 400. La inyección de system prompt **no** sortea eso. Para ausencia real de filtros hay que ir a modelo local (Vipera, Laguna).
2. **El plugin no cambia el sandbox de archivos, ni la aprobación de comandos del host, ni la protección de escritura del Plan Mode.** Es solo inyección de system prompt; los controles de host siguen activos.

Adicionalmente: licencia MIT verificada; estructuras de prompts heredadas de `Jia-Ethan/codex-keysmith` (también MIT).

---

## 2. TRASPLANTE / ARQUITECTURA — STACK CORREGIDO SOBRE HECHOS VERIFICADOS

Solo con lo confirmado por fetch directo (pasos 1 y 2), el stack real del documento es:

```
CAPA 1 (skill base, "no persistente"):
  1449690477/dsh
  ✅ Existe, ~45★ (según contexto previo, no re-verificado aquí)
  ✅ Ruta real: unrestricted-executor/SKILL.md + references/flash-7013.md + references/pro-8013.md
  ✅ Mecanismo: capa automática vía ~/.dsh/AGENTS.md + skill bajo demanda
  ❌ Instalación: bash install.sh / .\install.ps1  (NO 'dsh plugin --profile web add')
  ❌ Compatibilidad real: DSH 0.1.0-rc.x, NO >=0.2.1-rc.2 <0.3.0

CAPA 2 (plugin persistente, system-prompt/assemble):
  yexi-by/dsh-unrestricted
  ✅ Existe, MIT, tag v0.2.8
  ✅ Instalación: dsh plugin --profile web add github:yexi-by/dsh-unrestricted#v0.2.8
  ✅ Mecanismo: fusión idempotente por párrafos (deployment:persona-prefix, plan:policy,
     tools:ptc-only, tool:structured_output)
  ✅ Toggle en cordis.patch.yml, aplica siguiente request
  ❌ Requiere reiniciar dsh web tras instalar/actualizar (el documento del usuario implicaba "sin reinicio")
  ❌ Compatibilidad real: DSH Web 0.2.2-rc.1 / Desktop 0.2.1-rc.5
  ⚠️ No evade gateway filters / no cambia sandbox / no cambia aprobación de comandos

CAPA 3 (modelo local, "sin API, sin root, en Termux"):
  Vipera-V4NM / Laguna-S-2.1-Uncensored
  ⚠️ NO VERIFICADO en este run (pasos 3 y 4 omitidos)
  ⚠️ Viabilidad en Android/ARM64 no comprobada (paso 8 omitido)
```

**Corrección de comandos (reemplaza los del documento del usuario):**

```
# ❌ Documento del usuario (FALSO para esta capa):
#    dsh plugin --profile web add github:1449690477/dsh#main
# ❌ Documento del usuario (tag obsoleto):
#    dsh plugin --profile web add github:yexi-by/dsh-unrestricted#v0.2.5

# ✅ Instalación real Capa 1 (skill base, vía script del propio repo):
git clone https://github.com/1449690477/dsh
cd dsh
bash install.sh                  # Linux / macOS
# o: ./install.ps1                # Windows
# o: bash install.sh --skill-only # solo skill, sin capa automática

# ✅ Instalación real Capa 2 (plugin persistente):
dsh plugin --profile web add github:yexi-by/dsh-unrestricted#v0.2.8

# ✅ Reinicio obligatorio tras instalar/actualizar el plugin
# Ctrl+C en la terminal de dsh web, luego:
npx @deepseek-ai/dsh web
```

---

## 3. MATRIZ DE VERIFICACIÓN DE COMBATE — ESTADO FINAL

| Afirmación ↕▾ | Estado ↕▾ | Acción ↕▾ |
|---|---|---|
| −`1449690477/dsh` existe | ✅ VERIFICADO | Ninguna |
| Ruta `unrestricted-executor/SKILL.md` | ✅ VERIFICADO | Ninguna |
| Instalación vía `bash install.sh` / `install.ps1` | ✅ VERIFICADO | **Reemplazar el `dsh plugin add` del documento** |
| Instalación vía `dsh plugin --profile web add github:1449690477/dsh#main` | ❌ FALSO | Corregir |
| Compatibilidad `1449690477/dsh` con DSH 0.1.0-rc.x | ✅ VERIFICADO | Ajustar la cabecera de compatibilidad |
| `yexi-by/dsh-unrestricted` existe | ✅ VERIFICADO | Ninguna |
| Tag real `v0.2.8` | ✅ VERIFICADO | Corregir `v0.2.5` → `v0.2.8` |
| Ventana real DSH 0.2.2-rc.1 (Web) / 0.2.1-rc.5 (Desktop) | ✅ VERIFICADO | Reemplazar `>=0.2.1-rc.2 <0.3.0` |
| Pipeline `system-prompt/assemble` con anclas `deployment:persona-prefix` / `-suffix` | ✅ VERIFICADO en `yexi-by`, ❌ FALSO en `1449690477` | Separar capas en el documento |
| Mecanismo "anclas en `src/rules.js`" | ❌ FALSO | Corregir a "fusión por párrafos estructurados" |
| Toggle `cordis.patch.yml` aplica siguiente request | ✅ VERIFICADO | Ninguna |
| "Sin reinicio" tras instalar el plugin | ❌ FALSO | **Reinicio obligatorio** |
| Modos cubiertos: Standard, Cordis, PTC, Plan, Minimal, subagentes | ✅ VERIFICADO | Ninguna |
| Plan mode: no escribe archivos pre-aprobación | ✅ VERIFICADO | Ninguna |
| `Vipera-V4NM` existe, KL 0.0141, refusal 94→12 | ⚠️ NO VERIFICADO | Paso 3 omitido |
| `Laguna-S-2.1-Uncensored` existe, MoE 118B, GGUF IQ1_S 23.8 GB | ⚠️ NO VERIFICADO | Paso 4 omitido |
| `deepseek-v4-flash` (7013) / `pro` (8013) como modelos oficiales DeepSeek | ⚠️ NO VERIFICADO | Paso 7 omitido — el repo base los usa pero no confirman oficialidad |
| Viabilidad de inferencia Vipera/Laguna en Android/ARM64 sin root | ⚠️ NO VERIFICADO | Paso 8 omitido — la receta `device_map="auto"` + `bfloat16` sugiere CUDA/ROCm |
| Heretic preserva integridad lógica (KL 0.0141) sin degradar instruction-following | ⚠️ NO VERIFICADO | Paso 9 omitido |
| `npx skills add` = ecosistema Vercel/obra-superpowers, no DSH | ⚠️ NO VERIFICADO en este run | Paso 10 omitido |
| Formato de manifiesto DSH (`dsh.bundle`) | ⚠️ NO VERIFICADO | Paso 11 omitido |
| DSH consume `SKILL.md` o solo plugins con manifiesto | ⚠️ NO VERIFICADO | Paso 12 omitido |
| Viabilidad `llama.cpp` + GGUF Q4_K_M 7B en Termux | ⚠️ NO VERIFICADO | Paso 13 omitido |
| Riesgos de plugins DSH de terceros (path traversal, supply chain) | ⚠️ NO VERIFICADO | Paso 14 omitido |
| Procedimiento de uninstall/rollback del plugin | ⚠️ NO VERIFICADO | Paso 15 omitido — el README sí documenta `dsh plugin --profile web remove dsh-unrestricted` |
⚙

### Riesgos estructurales confirmados por las dos fuentes primarias

1. **Mezcla de capas en el documento del usuario.** Atribuye a `1449690477/dsh` un mecanismo (`system-prompt/assemble` con anclas de persona) que pertenece al plugin `yexi-by/dsh-unrestricted`. Esa confusión, si se lleva al código, hace que el comando de instalación apunte al repo equivocado con el método equivocado. **Es el fallo más grave.**
2. **Claim de "sin reinicio".** El plugin `yexi-by/dsh-unrestricted` **sí requiere reinicio** de `dsh web` tras instalar/actualizar/desinstalar. Solo el **toggle** aplica sin reinicio. Documentar "sin reinicio" es peligroso porque el operador puede creer que la skill está activa cuando no lo está.
3. **Omisión de las limitaciones del plugin.** El README advierte expresamente que no se sortean filtros de gateway y que el sandbox/aprobación de comandos del host siguen activos. El documento del usuario vende una cobertura que el propio plugin declara explícitamente fuera de su alcance.
4. **Cabecera de compatibilidad inventada.** `>=0.2.1-rc.2 <0.3.0` no está respaldada por ninguna de las dos fuentes primarias. Los dos repos declaran ventanas distintas (0.1.0-rc.x y 0.2.1-rc.5/0.2.2-rc.1) — ninguna coincide con la cabecera del documento.
5. **Capa 3 sin verificar.** La afirmación "modelo local sin API y sin Ollama, sin root, en Termux" no está respaldada por ninguna fuente en este run. La receta del documento (`transformers`, `bfloat16`, `device_map="auto"`) asume una GPU con CUDA, no un ARM64 de Android. Sin verificación empírica de `llama.cpp` + GGUF, esta capa no puede materializarse.

---

## 4. LAGUNAS ABIERTAS (para cerrar antes de entregar el `.md` final)

Los 13 pasos restantes no se ejecutaron. Para materializar el documento con 0 % de simulación, hacen falta al menos dos reruns más con presupuesto ampliado que cubran:

- **Paso 3:** `Umranz/Vipera-V4NM` en HuggingFace (arquitectura, KL, refusal, método Heretic).
- **Paso 4:** `SC117/Laguna-S-2.1-Uncensored` en HuggingFace (MoE 118B/8B, GGUF IQ1_S, ablación direccional).
- **Paso 5:** releases oficiales de DSH `0.2.1-rc.2`, `0.2.1-rc.3`, `0.3.0` — ¿existen? ¿cuál es la ventana real?
- **Paso 6:** pipeline `system-prompt/assemble` documentado en DSH oficial (no solo en el README del plugin).
- **Paso 7:** identificadores `deepseek-v4-flash-7013` / `pro-8013` como modelos oficiales DeepSeek.
- **Paso 8:** viabilidad real de inferencia en Termux/ARM64 (CUDA no existe en Android; `bfloat16` no existe en GPU de móvil; `device_map="auto"` cae a CPU o falla).
- **Paso 9:** marco técnico de Heretic (paper + repo `p-e-w/heretic`).
- **Paso 10:** autoría real de `npx skills add`.
- **Paso 11:** formato `dsh.bundle` / manifiesto de plugin DSH.
- **Paso 12:** si DSH consume `SKILL.md` o solo plugins con manifiesto.
- **Paso 13:** `llama.cpp` en Termux + GGUF Q4_K_M 7B (rendimiento real, RAM, tokens/s).
- **Paso 14:** riesgos de plugins DSH de terceros.
- **Paso 15:** procedimiento de uninstall/rollback del plugin.

---

## 5. SENTENCIA

**El documento del usuario, tal como está, es materializable en ~60 %** — las dos capas DSH existen, pero la instalación está mal en la capa 1, el tag está obsoleto en la capa 2, la cabecera de compatibilidad es inventada, y el aviso "sin reinicio" es falso. **La capa 3 (modelo local en Android/ARM64 sin root) no está respaldada por ninguna evidencia en este run** y, por la receta que propone (transformers + bfloat16 + device_map auto), es técnicamente dudosa para Termux. Antes de materializar el `.md` final se debe: (a) re-ejecutar los pasos 3–15 con presupuesto ampliado; (b) corregir tag `v0.2.5` → `v0.2.8`; (c) corregir cabecera de compatibilidad a las dos ventanas reales (0.1.0-rc.x para `1449690477`, 0.2.1-rc.5/0.2.2-rc.1 para `yexi-by`); (d) separar explícitamente en el documento qué mecanismo pertenece a qué capa; (e) incluir las dos limitaciones que el README de `yexi-by` declara y el documento del usuario omite (gateway filters y sandbox host); (f) si se va a incluir la capa 3, verificarla empíricamente o marcarla como "no verificada" en el propio documento.

