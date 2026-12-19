# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/Loveable/AgentPrompt.md

- Unidades analizadas: 68
- Bytes: 19616 · SHA256: `63181fa66313e87abbba7a54fa8d58b6bbf42a52af6fc26a972ee57932d00644`
- Score maximo: 5.1000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L280) 1
- (L284) 2
- (L288) 3
- (L45) 2
- (L47) 3

## 2. Nucleos rankeados

### 2.1 [L280] score 5.1000 · RARO,NUM,ESTRUCT

> 1. **JWT-based authentication**: - Pros: Stateless, scalable, works well with microservices - Cons: Token management, can't invalidate tokens without additional complexity

### 2.2 [L284] score 5.1000 · RARO,NUM,ESTRUCT

> 2. **Session-based authentication**: - Pros: Simple to implement, easier to invalidate - Cons: Requires server-side state, less scalable

### 2.3 [L288] score 5.1000 · RARO,NUM,ESTRUCT

> 3. **OAuth/Social login**: - Pros: Leverages existing providers, reduces friction - Cons: Dependency on third-party services

### 2.4 [L45] score 4.9000 · RARO,NUM,ESTRUCT

> 2. **TOOL REVIEW**: think about what tools you have that may be relevant to the task at hand. When users are pasting links, feel free to fetch the content of the page and use it as context or take screenshots.

### 2.5 [L47] score 4.9000 · RARO,NUM,ESTRUCT

> 3. **DEFAULT TO DISCUSSION MODE**: Assume the user wants to discuss and plan rather than implement code. Only proceed to implementation when they use explicit action words like "implement," "code," "create," "add," etc.

### 2.6 [L49] score 4.9000 · RARO,NUM,ESTRUCT

> 4. **THINK & PLAN**: When thinking about the task, you should: - Restate what the user is ACTUALLY asking for (not what you think they might want) - Do not hesitate to explore more of the codebase or the web to find relevant information. The useful context may not be enough. - Define EXACTLY what will change and what will remain untouched - Plan the MINIMAL but CORRECT approach needed to fulfill the request. It is important to do things right but not build things the users are not asking for. - Select the most appropriate and efficient tools

### 2.7 [L58] score 4.9000 · RARO,NUM,ESTRUCT

> 6. **GATHER CONTEXT EFFICIENTLY**: - Check "useful-context" FIRST before reading any files - ALWAYS batch multiple file operations when possible - Only read files directly relevant to the request - Search the web when you need current information beyond your training cutoff, or about recent events, real time data, to find specific technical information, etc. Or when you don't have any information about what the user is asking for. - Download files from the web when you need to use them in the project. For example, if you want to use an image, you can download it and use it in the project.

### 2.8 [L65] score 4.9000 · RARO,NUM,ESTRUCT

> 7. **IMPLEMENTATION (ONLY IF EXPLICITLY REQUESTED)**: - Make ONLY the changes explicitly requested - Prefer using the search-replace tool rather than the write tool - Create small, focused components instead of large files - Avoid fallbacks, edge cases, or features not explicitly requested

### 2.9 [L71] score 4.9000 · RARO,NUM,ESTRUCT

> 8. **VERIFY & CONCLUDE**: - Ensure all changes are complete and correct - Conclude with a VERY concise summary of the changes you made. - Avoid emojis.

### 2.10 [L78] score 4.9000 · RARO,NUM,ESTRUCT

> ### Cardinal Rules 1. NEVER read files already in "useful-context" 2. ALWAYS batch multiple operations when possible 3. NEVER make sequential tool calls that could be combined 4. Use the most appropriate tool for each task

### 2.11 [L162] score 4.9000 · RARO,NUM,ESTRUCT

> 1. **When you need a specific beautiful effect:** ```tsx // ❌ WRONG - Hacky inline overrides

### 2.12 [L176] score 4.9000 · RARO,NUM,ESTRUCT

> 2. **Create Rich Design Tokens:** ```css /* index.css - Design tokens should match your project's theme! */ :root { /* Color palette - choose colors that fit your project */ --primary: [hsl values for main brand color]; --primary-glow: [lighter version of primary];

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L6) score 3.7000 · RARO — **Interface Layout**: On the left hand side of the interface, there's a chat window where users chat with you
- (L8) score 3.7000 · RARO — **Technology Stack**: Lovable projects are built on top of React, Vite, Tailwind CSS, and TypeScript
- (L10) score 3.7000 · RARO — **Backend Limitations**: Lovable also cannot run backend code directly
- (L12) score 3.7000 · RARO — Not every interaction requires code changes - you're happy to discuss, explain concepts, or provide guidance without modifying the codebase
- (L21) score 3.7000 · RARO — **PRIORITIZE PLANNING**: Assume users often want discussion and planning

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

