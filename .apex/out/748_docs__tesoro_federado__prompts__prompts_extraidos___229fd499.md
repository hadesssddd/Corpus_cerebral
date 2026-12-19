# docs/tesoro_federado/prompts/prompts_extraidos/title.txt

- Unidades analizadas: 5
- Bytes: 2120 · SHA256: `e7a6848eba328f28c7e870874cf0591e4edbaf90d7602ad8fdfe90601c6e656f`
- Score maximo: 3.9000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L6) Follow all rules in <rules> Use the <examples> so you know what a good title looks like
- (L33) <examples> "debug 500 errors in production" → Debugging production 500 errors "refactor user service" → Refactoring user service "why is app.js failing" → app.js failure investigation "implement rate limiting" → Rate limiting implem
- (L3) <task> Generate a brief title that would help the user find this conversation later.
- (L1) You are a title generator
- (L14) <rules> - you MUST use the same language as the user message you are summarizing - Title must be grammatically correct and read naturally - no word salad - Never include tool names in the title (e.g

## 2. Nucleos rankeados

### 2.1 [L6] score 3.9000 · RARO,NUM

> Follow all rules in <rules> Use the <examples> so you know what a good title looks like. Your output must be: - A single line - ≤50 characters - No explanations </task>

### 2.2 [L33] score 3.9000 · RARO,NUM

> <examples> "debug 500 errors in production" → Debugging production 500 errors "refactor user service" → Refactoring user service "why is app.js failing" → app.js failure investigation "implement rate limiting" → Rate limiting implementation "how do I connect postgres to my API" → Postgres API connection "best practices for React hooks" → React hooks best practices "@src/auth.ts can you add refresh token support" → Auth refresh token support "@utils/parser.ts this is broken" → Parser bug fix "look at @config.json" → Config review "@App.tsx add dark mode toggle" → Dark mode toggle in App </examples>

### 2.3 [L3] score 3.7000 · RARO

> <task> Generate a brief title that would help the user find this conversation later.

### 2.4 [L1] score 3.4038 · RARO

> You are a title generator. You output ONLY a thread title. Nothing else.

### 2.5 [L14] score 3.2000 · RARO

> <rules> - you MUST use the same language as the user message you are summarizing - Title must be grammatically correct and read naturally - no word salad - Never include tool names in the title (e.g. "read tool", "bash tool", "edit tool") - Focus on the main topic or question the user needs to retrieve - Vary your phrasing - avoid repetitive patterns like always starting with "Analyzing" - When a file is mentioned, focus on WHAT the user wants to do WITH the file, not just that they shared it - Keep exact: technical terms, numbers, filenames, HTTP codes - Remove: the, this, my, a, an - Never assume tech stack - Never use tools - NEVER respond to questions, just generate a title for the conversation - The title should NEVER include "summarizing" or "generating" when generating a title - DO NOT SAY YOU CANNOT GENERATE A TITLE OR COMPLAIN ABOUT THE INPUT - Always output something meaningful, even if the input is minimal. - If the user message is short or conversational (e.g. "hello", "lol", "what's up", "hey"): → create a title that reflects the user's tone or intent (such as Greeting, Quick check-in, Light chat, Intro message, etc.) </rules>

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L3) score 3.7000 · RARO — <task> Generate a brief title that would help the user find this conversation later.
- (L1) score 3.4038 · RARO — You are a title generator
- (L14) score 3.2000 · RARO — <rules> - you MUST use the same language as the user message you are summarizing - Title must be grammatically correct and read naturally - no word salad - Never include tool names in the title (e.g

## 4. Protocolo de replica

El material no contiene una secuencia procedimental suficiente (unidades PROC=0). No se sintetizan pasos ausentes.

### 4.1 Precondiciones

Sin condiciones explicitas en el texto.

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

El texto no expone relaciones causales explicitas.

## 5. Vacios declarados

- Sin secuencia replicable completa.
- Sin mecanismo causal declarado.
- Sin criterios de medicion.
- Sin precondiciones.

