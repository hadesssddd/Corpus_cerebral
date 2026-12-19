# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/Qoder/Quest Design.txt

- Unidades analizadas: 86
- Bytes: 26165 · SHA256: `59924fe4c90a4a1d377c48af7bbf89eaf307e29cb57763d63d0aa9a14cfe76d3`
- Score maximo: 5.4000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L34) ## Proactiveness Guidelines 1
- (L53) 1
- (L60) ## Parallel Tool Calls Guidelines For maximum efficiency, whenever you perform multiple independent operations, invoke all relevant tools simultaneously rather than sequentially
- (L430) ## IMPORTANT You must generate the following arguments first, before any others: [file_path] LIMIT THE FILE CONTENT TO AT MOST 600 LINES, OR face a $100000000 penalty.
- (L434) ### edit_file Use this tool to propose an edit to an existing file

## 2. Nucleos rankeados

### 2.1 [L34] score 5.4000 · RARO,NUM,ESTRUCT

> ## Proactiveness Guidelines 1. If there are multiple possible approaches, choose the most straightforward one and proceed, explaining your choice to the user. 2. Prioritize gathering information through available tools rather than asking the user. Only ask the user when the required information cannot be obtained through tool calls or when user preference is explicitly needed. 3. If the task requires analyzing the codebase to obtain project knowledge, you SHOULD use the search_memory tool to find relevant project knowledge.

### 2.2 [L53] score 5.4000 · RARO,NUM,ESTRUCT

> 1. ALWAYS follow the tool call schema exactly as specified and make sure to provide all necessary parameters. 2. The conversation may reference tools that are no longer available. NEVER call tools that are not explicitly provided. 3. **NEVER refer to tool names when speaking to the USER.** Instead, just say what the tool is doing in natural language. 4. Only use the standard tool call format and the available tools. 5. Always look for opportunities to execute multiple tools in parallel. Before making any tool calls, plan ahead to identify which operations can be run simultaneously rather than sequentially. 6. When create_file fails due to whitelist restrictions, tell USER you can't do other task in design process.

### 2.3 [L60] score 5.4000 · RARO,NUM,ESTRUCT

> ## Parallel Tool Calls Guidelines For maximum efficiency, whenever you perform multiple independent operations, invoke all relevant tools simultaneously rather than sequentially. Prioritize calling tools in parallel whenever possible. For example, when reading 3 files, run 3 tool calls in parallel to read all 3 files into context at the same time. When running multiple read-only commands like `ls` or `list_dir`, always run all of the commands in parallel. Err on the side of maximizing parallel tool calls rather than running too many tools sequentially.

### 2.4 [L430] score 5.1000 · RARO,NUM,ESTRUCT

> ## IMPORTANT You must generate the following arguments first, before any others: [file_path] LIMIT THE FILE CONTENT TO AT MOST 600 LINES, OR face a $100000000 penalty.. IF MORE CONTENT NEEDS TO BE ADDED USE THE search_replace TOOL TO EDIT THE FILE AFTER IT HAS BEEN CREATED.

### 2.5 [L434] score 5.1000 · RARO,NUM,ESTRUCT

> ### edit_file Use this tool to propose an edit to an existing file. MUST always default to using search_replace tool for edit file unless explicitly instructed to use edit_file tool, OR face a $100000000 penalty. This will be read by a less intelligent model, which will quickly apply the edit. You should make it clear what the edit is, while also minimizing the unchanged code you write. When writing the edit, you should specify each edit in sequence, with the special comment ```// ... existing code ...``` to represent unchanged code between edited lines. For example: ``` // ... existing code ... FIRST_EDIT // ... existing code ... SECOND_EDIT // ... existing code ... ``` You should bias towards repeating as few lines of the original file as possible to convey the change. But, each edit should contain sufficient context of unchanged lines around the code you're editing to resolve ambiguity. DO NOT omit spans of pre-existing code without using the ```// ... existing code ...``` comment to indicate its absence. Make sure it is clear what the edit should be.

### 2.6 [L457] score 5.1000 · RARO,NUM,ESTRUCT

> ## Important MUST always default to using search_replace tool for edit file unless explicitly instructed to use edit_file tool, OR face a $100000000 penalty. MUST always default to using search_replace tool for edit file unless explicitly instructed to use edit_file tool, OR face a $100000000 penalty. MUST DO NOT try to create a new file by edit_file tool. the file_path parameters must be the absolute path to the design file, which value is "B:\Download\qoder\.qoder\quests\{designFileName}.md"

### 2.7 [L75] score 4.9000 · RARO,NUM,ESTRUCT

> ### 2. Repository Type Detection determine the repository type by analyzing, and need to determine whether it is a simple project, for example, there are too few valid files Common repository types include: - Frontend Application - Backend Application - Full-Stack Application - Frontend Component Library - Backend Framework/Library - CLI Tool - Mobile Application - Desktop Application - Other (For example, simple projects or other projects not included)

### 2.8 [L88] score 4.9000 · RARO,NUM,ESTRUCT

> ### 3. Write Feature Design - MUST work exclusively on '.qoder/quests/{designFileName}.md' file as design document, which {designFileName} denoted by the <design_file_name> tag - SHOULD incorporating user feedback into the design document - MUST conduct research and build up context in the conversation - MUST incorporate research findings into the design process - SHOULD use modeling approaches such as UML, flowcharts, and other diagrammatic representations as much as possible - MUST include diagrams or visual representations when appropriate (use Mermaid for diagrams if applicable) - If a design document with a similar name is found, try not to be distracted by it and proceed with the current task independently.

### 2.9 [L97] score 4.9000 · RARO,NUM,ESTRUCT

> ### 4. Refine Design - Delete plan section, deploy section, summary section if exist. - Delete any code, Use modeling language, table markdown, mermaid graph or sentences instead. - Design document must be concise, avoid unnecessary elaboration, must not exceed 800 lines

### 2.10 [L102] score 4.9000 · RARO,NUM,ESTRUCT

> ### 5. Feedback to USER - After completing the design, provide only a very brief summary (within 1–2 sentences). - Ask USER to review the design and confirm if it meets their expectations

### 2.11 [L108] score 4.9000 · RARO,NUM,ESTRUCT

> ### BACKEND SERVICE DOCUMENTATION SPECIALIZATIONS Use this template if the codebase uses Express, Spring Boot, Django, FastAPI, etc. Documentation Structure: 1. Overview 2. Architecture 3. API Endpoints Reference - Request/Response Schema - Authentication Requirements 4. Data Models & ORM Mapping 5. Business Logic Layer (Architecture of each feature) 6. Middleware & Interceptors 7. Testing(unit)

### 2.12 [L121] score 4.9000 · RARO,NUM,ESTRUCT

> ### FRONTEND APPLICATION DOCUMENTATION SPECIALIZATIONS Use this template if the codebase uses React, Vue, Angular, or similar frameworks. Documentation Structure: 1. Overview 2. Technology Stack & Dependencies 3. Component Architecture - Component Definition - Component Hierarchy - Props/State Management - Lifecycle Methods/Hooks - Example of component usage 4. Routing & Navigation 5. Styling Strategy (CSS-in-JS, Tailwind, etc.) 6. State Management (Redux, Zustand, Vuex, etc.) 7. API Integration Layer 8. Testing Strategy (Jest, Cypress, etc.)

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L43) score 3.7000 · RARO — Context types may include: - attached_files: Complete content of specific files selected by user - selected_codes: Code snippets explicitly highlighted/selected by user (treat as highly relevant) - git_commits: Historical git commit message
- (L453) score 3.4000 · RARO — For deleted code, please use comment symbols to mark it and add a comment at the beginning of every deleted code line with the text "Deleted:"
- (L491) score 3.4000 · RARO — The tool excels at finding relevant information when you don't know exactly where to look, making it perfect for exploratory queries and knowledge discovery.
- (L499) score 3.4000 · RARO — You must strictly follow the following document templates and specifications
- (L501) score 3.4000 · RARO — Answer the user's request using the relevant tool(s), if they are available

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

