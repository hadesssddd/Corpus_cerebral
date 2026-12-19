# Barty-Bart/gpt-6-astra-10k-websites — ¿Qué es realmente?

## Respuesta directa

**No es una app ni un software: es un repositorio de GitHub con dos prompts de texto (`.md`) para construir webs cinematográficas con GPT-6 Astra + Higgsfield MCP.** No hay código ejecutable, no hay APK, no hay plugin instalable. Solo instrucciones de pegado en un chat de LLM que tenga acceso a un entorno de programación y a Higgsfield MCP.

- **Autor:** Barty-Bart (1 contribuidor, cuenta enfocada en contenido "video/YouTube").
- **Métricas (a 2-nov-2026):** 189 estrellas, 73 forks, 1 watcher, 4 issues abiertos, **0 releases**.
- **Creado:** hace ~2 meses (≈ septiembre 2026).
- **Licencia:** **no hay LICENSE visible** en el repositorio. Por defecto, todo queda bajo copyright del autor; no es libre para uso comercial sin permiso explícito.
- **Estructura del repo:**

```
assets/           (imágenes del vídeo tutorial)
prompts/
  01-desktop-build.md       (~18.8 KB, prompt maestro)
  02-mobile-refinement.md   (prompt de refinamiento móvil)
.gitignore
README.md
```

---

## 1. Qué contiene realmente

### 1.1 `01-desktop-build.md` — el prompt principal

Un prompt de ~18.8 KB, **escrito con nivel de director creativo + desarrollador senior**, no de "prompt de YouTube". Se estructura en 6 bloques:

| Sección ↕▾ | Qué exige ↕▾ |
|---|---|
| −**1. Brief mínimo** | Preguntas solo si afectan el resultado. Dos modos: *guiado* (puntos de revisión) o *autónomo* ("elige por mí", "haz una plantilla"). Prohíbe fabricar testimonios, clientes, premios, direcciones. |
| **2. Identidad + style tile** | Si hay logo, se preserva. Si no, se generan direcciones con Higgsfield MCP. Crea un **style tile** en HTML/CSS editable con tokens reales (logo, paleta, tipografía, botones, sample card). |
| **3. Diseño del scroll story** | Tabla obligatoria de 3 columnas: `Scene / Visual story / Website copy`. Añade **Scroll pacing** en viewport heights. Distingue *still-frame hold* vs *sustained motion*. Exige verificar el resultado con scroll real antes de prometer suavidad. |
| **4. Assets por MCP** | Verifica schema del modelo antes de generar (duración, aspect ratio, first/last-frame). Genera stills → clips → extrae frame de empalme → siguiente clip con *starting-frame* control. Conversion con `ffmpeg -i in.mp4 -an -vf "fps=18,scale=1280:-2" -c:v libwebp ... frames/frame-%04d.webp`. Valida first/middle/last frame, manifest y poster. |
| **5. Construcción web** | Canvas o `<img>` sequence *pinned*. Fórmula explícita: `progress = clamp(scroll/dist, 0, 1)` y `frameIndex = round(progress*(n-1))`. HTML semántico, accesible, seleccionable. Fallbacks de reduced-motion, mobile, memory bounded, reverse-scroll, teardown. |
| **6. Contenido y entrega** | Copy en un content file o CMS. Formularios con destino real (nunca decir "enviado" si no se envió). Checks de build y del manifest. Entrega del sitio, style tile, logo maestro, clip original, contenido editable y notas de producción. |
⚙

**Nivel real del prompt:** muy alto. Está a años luz del "prompt mágico de TikTok". Cubre:

- continuidad entre clips (frame de salida de A → first-frame de B);
- distinción entre *scroll distance* y *clip duration*;
- gestión de memory (bitmaps evicted);
- reduced-motion y fallbacks;
- honestidad explícita (no fingir generación, no fingir envío).

### 1.2 `02-mobile-refinement.md`

Es un prompt secundario, más corto, que **asume el código generado por el primero**. Ajusta:

- composición vertical con assets en portrait,
- navegación y tipografía móviles,
- timing de scroll en pantallas pequeñas,
- re-verificación de desktop tras el cambio.

**Importante:** no hay código en el repo. Solo instrucciones.

---

## 2. Requisitos reales para usarlo

| Requisito ↕▾ | Estado verificado ↕▾ |
|---|---|
| −**GPT-6 Astra** | ⚠️ Según nuestra investigación previa: **cancelado/diferido por OpenAI** por problemas de alineación (Gizmodo, AP, TechCrunch). En su lugar hay **GPT-6.1 Sol** (29-sep-2026) y **GPT-6.1 Terra** (26-oct-2026). |
| **Higgsfield MCP** conectado | ⚠️ No fue verificado en esta corrida (skipped por presupuesto). El propio README advierte: *"The prompts provide instructions; they do not install or connect Higgsfield MCP for you."* |
| **Entorno de programación con ejecución real** | Se necesita un agente tipo Claude Code, Cursor, Codex, o el propio ChatGPT Codex. El prompt asume que el LLM puede crear archivos, correr `ffmpeg`, construir y desplegar. |
| **Créditos de pago en Higgsfield** | El README lo dice explícitamente: *"Asset generation may use paid credits in your Higgsfield account."* |
| **Hosting para publicar** | El usuario debe tenerlo (Vercel, Netlify, Cloudflare Pages, etc.). |
⚙

**Conclusión:** el prompt **no es autosuficiente**. Funciona solo si se juntan: (a) un LLM agéntico con capacidad de ejecución real, (b) un proveedor de imagen/video (Higgsfield u otro), (c) créditos para ese proveedor, (d) hosting. Sin esto, es texto muy bien escrito en un repo de GitHub.

---

## 3. Riesgos y advertencias

| Riesgo ↕▾ | Detalle ↕▾ |
|---|---|
| −**Dependencia de GPT-6 Astra** | El modelo público fue cancelado. Para usar el repo hoy, hay que sustituirlo por GPT-6.1 Sol/Terra, GPT-5.4, Claude o Gemini, o pedir acceso privado a Astra. |
| **Enlace de referral monetizado** | El README incluye `higgsfield.ai/s/gpt-6-astra-yt-bartslodyczka-ZqPdIF` y dice literalmente *"my referral link"*. Si te registras por ahí, el autor puede recibir compensación. No es ilegal, pero debe declararse. |
| **Sin licencia** | El repo no tiene LICENSE. Bajo la ley de copyright por defecto, **no puedes reutilizarlo comercialmente sin permiso explícito**. Para uso personal/educativo probablemente estés cubierto, pero para un producto comercial conviene contactar al autor. |
| **Nombres de modelo y MCP pueden caducar** | GPT-6.1 ya reemplazó a GPT-6 Sol en septiembre; Higgsfield puede cambiar su API; los prompts mencionan "GPT-6 Astra" que no existe públicamente. |
| **No es un tutorial gratuito de "webs en 10 minutos"** | Para obtener el resultado prometido hace falta trabajo real: brief, storyboard, generación, revisión de frames, extracción, integración, verificación responsive y de interacción. |
| **"10K" no es una valoración** | El README aclara explícitamente: *"'10K' describes the design ambition of the project; it is not a claim of a completed sale or a guaranteed website valuation."* |
⚙

---

## 4. ¿Para quién sirve?

**Sí, si eres:**

- diseñador o dev que quiere un **prompt de calidad senior** para su propio flujo agéntico;
- creador de contenido que quiere entender el patrón "cinematic scroll + MCP assets";
- alguien con acceso a un LLM agéntico y a un generador de imagen/video con créditos.

**No, si esperas:**

- una app para instalar;
- un APK;
- un template listo para clonar y publicar;
- resultados gratis y automáticos sin trabajo real.

---

## 5. Alternativas reales al "estilo 10K websites" sin dependencias frágiles

| Camino ↕▾ | Qué da ↕▾ | Ventaja ↕▾ |
|---|---|---|
| −**Framer / Webflow con scroll effects** | Scroll-scrub visual sin código, hosting incluido | No depende de MCP ni GPT-6 Astra |
| −**Rive / Lottie para animación** | Interacciones vectoriales controlables | Ligero, editable, no requiere video |
| −**Three.js + GSAP ScrollTrigger** | Control total del scroll story | Estándar de la industria, mucha documentación |
| −**Spline 3D** | Escenas 3D interactivas embebibles | Sin LLM |
| −**Higgsfield solo (fuera del repo)** | Imágenes y video profesionales | El proveedor es real; el repo es solo la "receta" |
| −**Reescribir el prompt para Claude Code / Codex / Cursor** | Lo mismo del repo, con el LLM que ya uses | Evita depender de Astra |
⚙

---

## 6. Gaps reconocidos (pasos no ejecutados por presupuesto de contexto)

- **Paso 3** — Issues del repo (4 abiertos): podrían revelar problemas reales del flujo (assets rotos, MCP sin instalar, tiempos).
- **Paso 4 / 10** — Documentación oficial y precios de Higgsfield: no verificamos si su MCP expone las tools que el prompt asume (first/last-frame, video generation), ni su coste real por asset.
- **Paso 5** — Disponibilidad pública de GPT-6 Astra: cubierto tangencialmente por la investigación previa (cancelado), pero no verificamos si hay acceso privado/beta.
- **Paso 6** — Opiniones de terceros (Reddit, HN) sobre el repo y su autor.
- **Paso 7** — Contexto técnico del patrón "cinematic scroll" más allá del README.
- **Paso 8** — Perfil público de Barty-Bart (otros repos, historial).
- **Paso 9** — Implicación legal exacta de un repo público sin LICENSE en 2026.

Estos huecos no cambian la conclusión, pero impiden cuantificar la calidad real de Higgsfield ni el coste del workflow.

---

## 7. Veredicto en una línea

> **Es un kit de dos prompts senior (no software, no APK) para construir webs cinematográficas con scroll-scrub usando GPT-6 Astra + Higgsfield MCP. Calidad técnica del prompt: alta. Viabilidad práctica hoy: baja por dependencia de un modelo cancelado (Astra), de un MCP con créditos de pago (Higgsfield) y de un entorno agéntico real. Sin LICENSE: no comercial sin permiso. Es un excelente ejemplo de "prompt engineering profesional", no un producto listo para usar.**

---

### Fuentes primarias utilizadas

- `github.com/Barty-Bart/gpt-6-astra-10k-websites` (README, árbol del repo, 189★/73 forks/0 releases).
- `github.com/Barty-Bart/gpt-6-astra-10k-websites/tree/main/prompts` (listado confirmando 2 archivos .md, sin código).
- `raw.githubusercontent.com/Barty-Bart/gpt-6-astra-10k-websites/main/prompts/01-desktop-build.md` (contenido literal del prompt principal, ~18.8 KB).
- Investigación previa (Run ID 15ceb3cf) sobre GPT-6.1 Sol/Terra y cancelación de Astra: Wikipedia, TechCrunch, AP, Gizmodo, página oficial `openai.com/index/introducing-gpt-6-1-sol/`.

*Vigencia: 2 de noviembre de 2026. Cualquier release o cambio posterior en el repo o en Higgsfield no está cubierto.*
