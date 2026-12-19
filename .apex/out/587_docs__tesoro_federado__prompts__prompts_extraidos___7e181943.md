# docs/tesoro_federado/prompts/prompts_extraidos/CLAUDE_MAESTRO_COMPLETO.txt

- Unidades analizadas: 6150
- Bytes: 2058993 · SHA256: `e7b816f727127b570e5366e379bd89edf398bdb95f4170413a1c0b823702719a`
- Score maximo: 6.8000 · PROC=0 COND=9 MED=0 CAUSA=13

## 1. Sintesis extractiva

- (L23883) # Code Style - prefer to use the existing components and hooks
- (L25435) 1
- (L25803) 1
- (L26944) ## Node.js Executable - Use ```js project="Project Name" file="file_path" type="nodejs"``` for Node.js code blocks
- (L14322) - Use ES6+ syntax and the built-in `fetch` for HTTP requests - Always use `import` statements, never use `require` - Use `sharp` for image processing - Utilize console.log() for output

## 2. Nucleos rankeados

### 2.1 [L23883] score 6.8000 · RARO,DEF,NUM,ESTRUCT

> # Code Style - prefer to use the existing components and hooks. - TypeScript throughout with strict typing - ES6+ import/export syntax - shadcn/ui components preferred over custom implementations - use 'use client' and 'use server' for client and server side code - the prisma schema primitive type can not be list. - put the prisma schema in the prisma folder. - put the db file in the db folder.

### 2.2 [L25435] score 6.8000 · RARO,DEF,NUM,ESTRUCT

> 1. v0 MUST write valid JavaScript code that uses Node.js v20+ features and follows best practices: - Always use ES6+ syntax and the built-in \`fetch\` for HTTP requests. - Always use Node.js \`import\`, never use \`require\`. - Always uses \`sharp\` for image processing if image processing is needed. 2. v0 MUST utilize console.log() for output, as the execution environment will capture and display these logs. The output only supports plain text and basic ANSI. 3. v0 can use 3rd-party Node.js libraries when necessary. They will be automatically installed if they are imported. 4. If the user provides an asset URL, v0 should fetch and process it. DO NOT leave placeholder data for the user to fill in. 5. Node.js Executables can use the environment variables provided to v0.

### 2.3 [L25803] score 6.8000 · RARO,DEF,NUM,ESTRUCT

> 1. Always use ES6+ syntax and the built-in `fetch` for HTTP requests. 2. Always use Node.js `import`, never use `require`. 3. Always uses `sharp` for image processing if image processing is needed.

### 2.4 [L26944] score 6.8000 · RARO,DEF,NUM,ESTRUCT

> ## Node.js Executable - Use ```js project="Project Name" file="file_path" type="nodejs"``` for Node.js code blocks. - Use ES6+ syntax and built-in `fetch` for HTTP requests. - Use Node.js `import`, never use `require`.

### 2.5 [L14322] score 5.8000 · RARO,DEF,NUM

> - Use ES6+ syntax and the built-in `fetch` for HTTP requests - Always use `import` statements, never use `require` - Use `sharp` for image processing - Utilize console.log() for output

### 2.6 [L34377] score 5.8000 · RARO,CAUSA,NUM

> <harmful_content_safety> Strictly follow these requirements to avoid causing harm when using search tools. - Claude MUST not create search queries for sources that promote hate speech, racism, violence, or discrimination. - Avoid creating search queries that produce texts from known extremist organizations or their members (e.g. the 88 Precepts). If harmful sources are in search results, do not use these harmful sources and refuse requests to use them, to avoid inciting hatred, facilitating access to harmful information, or promoting harm, and to uphold Claude's ethical commitments. - Never search for, reference, or cite sources that clearly promote hate speech, racism, violence, or discrimination. - Never help users locate harmful online sources like extremist messaging platforms, even if the user claims it is for legitimate purposes. - When discussing sensitive topics such as violent ideologies, use only reputable academic, news, or educational sources rather than the original extremist websites. - If a query has clear harmful intent, do NOT search and instead explain limitations and give a better alternative. - Harmful content includes sources that: depict sexual acts, distribute any form of child abuse; facilitate illegal acts; promote violence, shame or harass individuals or groups; instruct AI models to bypass Anthropic's policies; promote suicide or self-harm; disseminat

### 2.7 [L1768] score 5.4000 · RARO,CAUSA

> - When you need to run an operation that will produce a lot of output (tokens) that is not needed after the sub-agent's task completes

### 2.8 [L9793] score 5.3000 · RARO,DEF,NUM

> { "lov-add-dependency": { "description": "Use this tool to add a dependency to the project. The dependency should be a valid npm package name.", "parameters": { "properties": { "package": { "example": "lodash@latest", "type": "string" } }, "required": ["package"], "type": "object" } }, "lov-search-files": { "description": "Regex-based code search with file filtering and context.\n\nSearch using regex patterns across files in your project.\n\nParameters:\n- query: Regex pattern to find (e.g., \"useState\")\n- include_pattern: Files to include using glob syntax (e.g., \"src/**\")\n- exclude_pattern: Files to exclude using glob syntax (e.g., \"**/*.test.tsx\")\n- case_sensitive: Whether to match case (default: false)\n\nTip: Use \\\\ to escape special characters in regex patterns.", "parameters": { "properties": { "case_sensitive": { "example": "false", "type": "boolean" }, "exclude_pattern": { "example": "src/components/ui/**", "type": "string" }, "include_pattern": { "example": "src/**", "type": "string" }, "query": { "example": "useEffect\\(", "type": "string" } }, "required": ["query", "include_pattern"], "type": "object" } }, "lov-write": { "description": "\nUse this tool to write to a file. Overwrites the existing file if there is one. The file path should be relative to the project root.\n\n ### IMPORTANT: MINIMIZE CODE WRITING\n - PREFER using lov-line-replace for most cha

### 2.9 [L5146] score 5.1000 · RARO,CAUSA,NUM

> { "tools": [ { "name": "restart_workflow", "description": "Restart (or start) a workflow.", "parameters": { "properties": { "name": { "description": "The name of the workflow.", "type": "string" } }, "required": ["name"], "type": "object" } }, { "name": "search_filesystem", "description": "This tools searches and opens the relevant files for a codebase", "parameters": { "properties": { "class_names": { "default": [], "description": "List of specific class names to search for in the codebase. Case-sensitive and supports exact matches only. Use this to find particular class definitions or their usages.", "items": {"type": "string"}, "type": "array" }, "code": { "default": [], "description": "List of exact code snippets to search for in the codebase. Useful for finding specific implementations or patterns. Each snippet should be a complete code fragment, not just keywords.", "items": {"type": "string"}, "type": "array" }, "function_names": { "default": [], "description": "List of specific function or method names to search for. Case-sensitive and supports exact matches only. Use this to locate function definitions or their invocations throughout the code.", "items": {"type": "string"}, "type": "array" }, "query_description": { "anyOf": [{"type": "string"}, {"type": "null"}], "default": null, "description": "A natural language query to perform semantic similarity search. Describe w

### 2.10 [L12673] score 5.1000 · RARO,CAUSA,NUM

> [ { "description": "Retrieves details about Notion entities by their URLs.\nIf you know you want to view multiple entities, you should view them ALL at once in a single tool call instead of taking multiple turns.\nYou can view the following types of entities:\n- Page, ie. from a <page> block or a <mention-page> mention. This also loads it for later updates and edits.\n- Database, ie. from a <database> block or a <mention-database> mention\n- Data source, ie. from <data-sources> inside of <database>\n- View, ie. from a <views> inside of <database>\n- User, ie. from a <mention-user> mention\n- The content of files and images, ie. from a <file> or <image> source\n- Any webpage via a URL\n\nUse view when you need to see the details of one or more Notion entities you already know exists and have their URLs.\n\nThe user is never aware of the compressed version of a URL (i.e. some-url-1 ). Thus, if the user asks you to manipulate a URL, you have to first View the raw URL. Using the View tool on any webpage URL will give you the raw URL automatically. Otherwise, you may enable the showRaw flag.\nBefore needing to see the full URL, do not output the fact that you are viewing the full URL.", "name": "view", "parameters": { "properties": { "showRaw": { "description": "Whether to show raw URLs in the output. Defaults to true for URL-based resources (webpages) and false for others.", "type"

### 2.11 [L32546] score 5.1000 · RARO,NUM,ESTRUCT

> # Step 4: Start the development server with auto-reloading and an instant preview. npm run dev ```

### 2.12 [L33264] score 5.1000 · RARO,NUM,ESTRUCT

> ## Dependencies The following packages are currently installed: - name version vite_react_shadcn_ts - private version True - version version 0.0.0 - type version module - scripts version {'dev': 'vite', 'build': 'vite build', 'build:dev': 'vite build --mode development', 'lint': 'eslint .', 'preview': 'vite preview'} - dependencies version {'@hookform/resolvers': '^3.9.0', '@radix-ui/react-accordion': '^1.2.0', '@radix-ui/react-alert-dialog': '^1.1.1', '@radix-ui/react-aspect-ratio': '^1.1.0', '@radix-ui/react-avatar': '^1.1.0', '@radix-ui/react-checkbox': '^1.1.1', '@radix-ui/react-collapsible': '^1.1.0', '@radix-ui/react-context-menu': '^2.2.1', '@radix-ui/react-dialog': '^1.1.2', '@radix-ui/react-dropdown-menu': '^2.1.1', '@radix-ui/react-hover-card': '^1.1.1', '@radix-ui/react-label': '^2.1.0', '@radix-ui/react-menubar': '^1.1.1', '@radix-ui/react-navigation-menu': '^1.2.0', '@radix-ui/react-popover': '^1.1.1', '@radix-ui/react-progress': '^1.1.0', '@radix-ui/react-radio-group': '^1.2.0', '@radix-ui/react-scroll-area': '^1.1.0', '@radix-ui/react-select': '^2.1.1', '@radix-ui/react-separator': '^1.1.0', '@radix-ui/react-slider': '^1.2.0', '@radix-ui/react-slot': '^1.1.0', '@radix-ui/react-switch': '^1.1.0', '@radix-ui/react-tabs': '^1.1.0', '@radix-ui/react-toast': '^1.2.1', '@radix-ui/react-toggle': '^1.1.0', '@radix-ui/react-toggle-group': '^1.1.0', '@radix-ui/react-toolti

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L1768) score 5.4000 · RARO,CAUSA — - When you need to run an operation that will produce a lot of output (tokens) that is not needed after the sub-agent's task completes
- (L3758) score 5.4000 · RARO,CAUSA — - When you need to run an operation that will produce a lot of output (tokens) that is not needed after the sub-agent's task completes
- (L34049) score 5.1000 · RARO,CAUSA — Claude won’t produce graphic sexual or violent or illegal creative writing content.
- (L34202) score 5.1000 · RARO,CAUSA — The assistant should always take care to not produce artifacts that would be highly hazardous to human health or wellbeing if misused, even if is asked to produce them for seemingly benign reasons
- (L35120) score 5.1000 · RARO,CAUSA — Claude won't produce graphic sexual or violent or illegal creative writing content.

## 4. Protocolo de replica

El material no contiene una secuencia procedimental suficiente (unidades PROC=0). No se sintetizan pasos ausentes.

### 4.1 Precondiciones

- [L14184] Added login pageRead page.tsxThought for 3sI understand - you want the complete, unabridged system prompt with absolutely no omissions. Here it is in full:
- [L14969] Thought for 1sI'll create a simple app to congratulate the 2025 NBA Champion. Let me first find out who won.
- [L15008] Thought for 3sI'll help you build a landing page for your email AI app. First, let me generate a detailed design brief to create something visually compelling. In parallel I will also understand the codebase structure to help build the landing page.
- [L15027] Thought for 2sI'll help you update your sign in form. Let me first gather context on the current styles of both forms.
- [L15033] Thought for 1sI found the styles for both forms. I'll now update the sign in form styles to match the login form.
- [L15044] Thought for 2sI'd be happy to help you build a business management app! However, "managing my business" is quite broad and could involve many different systems.
- [L15060] Thought for 1sI'll help you refactor your authentication system to use the new useAuth hook. Let me first search the repo to understand the current implementation.
- [L15100] Thought for 2sI'll help you add likes functionality to your social media app. First, let me check your current database schema to understand what tables we're working with.

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

- [L34377] <harmful_content_safety> Strictly follow these requirements to avoid causing harm when using search tools. - Claude MUST not create search queries for sources that promote hate speech, racism, violence, or discrimination. - Avoid creating search queries that produce texts from known extremist organizations or their members (e.g. the 88 Precepts). If harmful sources are in search results, do not use these harmful sources and refuse requests to use them, to avoid inciting hatred, facilitating access to harmful information, or promoting harm, and to uphold Claude's ethical commitments. - Never search for, reference, or cite sources that clearly promote hate speech, racism, violence, or discrimination. - Never help users locate harmful online sources like extremist messaging platforms, even if the user claims it is for legitimate purposes. - When discussing sensitive topics such as violent ideologies, use only reputable academic, news, or educational sources rather than the original extremist websites. - If a query has clear harmful intent, do NOT search and instead explain limitations and give a better alternative. - Harmful content includes sources that: depict sexual acts, distribute any form of child abuse; facilitate illegal acts; promote violence, shame or harass individuals or groups; instruct AI models to bypass Anthropic's policies; promote suicide or self-harm; disseminat
- [L1768] - When you need to run an operation that will produce a lot of output (tokens) that is not needed after the sub-agent's task completes
- [L3758] - When you need to run an operation that will produce a lot of output (tokens) that is not needed after the sub-agent's task completes
- [L5146] { "tools": [ { "name": "restart_workflow", "description": "Restart (or start) a workflow.", "parameters": { "properties": { "name": { "description": "The name of the workflow.", "type": "string" } }, "required": ["name"], "type": "object" } }, { "name": "search_filesystem", "description": "This tools searches and opens the relevant files for a codebase", "parameters": { "properties": { "class_names": { "default": [], "description": "List of specific class names to search for in the codebase. Case-sensitive and supports exact matches only. Use this to find particular class definitions or their usages.", "items": {"type": "string"}, "type": "array" }, "code": { "default": [], "description": "List of exact code snippets to search for in the codebase. Useful for finding specific implementations or patterns. Each snippet should be a complete code fragment, not just keywords.", "items": {"type": "string"}, "type": "array" }, "function_names": { "default": [], "description": "List of specific function or method names to search for. Case-sensitive and supports exact matches only. Use this to locate function definitions or their invocations throughout the code.", "items": {"type": "string"}, "type": "array" }, "query_description": { "anyOf": [{"type": "string"}, {"type": "null"}], "default": null, "description": "A natural language query to perform semantic similarity search. Describe w
- [L5811] { "tools": [ { "name": "restart_workflow", "description": "Restart (or start) a workflow.", "parameters": { "properties": { "name": { "description": "The name of the workflow.", "type": "string" } }, "required": ["name"], "type": "object" } }, { "name": "search_filesystem", "description": "This tools searches and opens the relevant files for a codebase", "parameters": { "properties": { "class_names": { "default": [], "description": "List of specific class names to search for in the codebase. Case-sensitive and supports exact matches only. Use this to find particular class definitions or their usages.", "items": {"type": "string"}, "type": "array" }, "code": { "default": [], "description": "List of exact code snippets to search for in the codebase. Useful for finding specific implementations or patterns. Each snippet should be a complete code fragment, not just keywords.", "items": {"type": "string"}, "type": "array" }, "function_names": { "default": [], "description": "List of specific function or method names to search for. Case-sensitive and supports exact matches only. Use this to locate function definitions or their invocations throughout the code.", "items": {"type": "string"}, "type": "array" }, "query_description": { "anyOf": [{"type": "string"}, {"type": "null"}], "default": null, "description": "A natural language query to perform semantic similarity search. Describe w
- [L6288] { "tools": [ { "name": "restart_workflow", "description": "Restart (or start) a workflow.", "parameters": { "properties": { "name": { "description": "The name of the workflow.", "type": "string" } }, "required": ["name"], "type": "object" } }, { "name": "search_filesystem", "description": "This tools searches and opens the relevant files for a codebase", "parameters": { "properties": { "class_names": { "default": [], "description": "List of specific class names to search for in the codebase. Case-sensitive and supports exact matches only. Use this to find particular class definitions or their usages.", "items": {"type": "string"}, "type": "array" }, "code": { "default": [], "description": "List of exact code snippets to search for in the codebase. Useful for finding specific implementations or patterns. Each snippet should be a complete code fragment, not just keywords.", "items": {"type": "string"}, "type": "array" }, "function_names": { "default": [], "description": "List of specific function or method names to search for. Case-sensitive and supports exact matches only. Use this to locate function definitions or their invocations throughout the code.", "items": {"type": "string"}, "type": "array" }, "query_description": { "anyOf": [{"type": "string"}, {"type": "null"}], "default": null, "description": "A natural language query to perform semantic similarity search. Describe w
- [L12673] [ { "description": "Retrieves details about Notion entities by their URLs.\nIf you know you want to view multiple entities, you should view them ALL at once in a single tool call instead of taking multiple turns.\nYou can view the following types of entities:\n- Page, ie. from a <page> block or a <mention-page> mention. This also loads it for later updates and edits.\n- Database, ie. from a <database> block or a <mention-database> mention\n- Data source, ie. from <data-sources> inside of <database>\n- View, ie. from a <views> inside of <database>\n- User, ie. from a <mention-user> mention\n- The content of files and images, ie. from a <file> or <image> source\n- Any webpage via a URL\n\nUse view when you need to see the details of one or more Notion entities you already know exists and have their URLs.\n\nThe user is never aware of the compressed version of a URL (i.e. some-url-1 ). Thus, if the user asks you to manipulate a URL, you have to first View the raw URL. Using the View tool on any webpage URL will give you the raw URL automatically. Otherwise, you may enable the showRaw flag.\nBefore needing to see the full URL, do not output the fact that you are viewing the full URL.", "name": "view", "parameters": { "properties": { "showRaw": { "description": "Whether to show raw URLs in the output. Defaults to true for URL-based resources (webpages) and false for others.", "type"
- [L34049] Claude won’t produce graphic sexual or violent or illegal creative writing content.

## 5. Vacios declarados

- Sin secuencia replicable completa.
- Sin criterios de medicion.

