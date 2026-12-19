# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/Windsurf/Tools Wave 11.txt

- Unidades analizadas: 32
- Bytes: 32843 · SHA256: `95c138da65b1a1e73b5e4170984b5d3fa59559e19a196e53989e3d77fd942013`
- Score maximo: 4.4000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L1) // Spin up a browser preview for a web server
- (L11) // Retrieve the console logs of a browser page that is already open in Windsurf Browser
- (L27) // Check the status of the deployment using its windsurf_deployment_id for a web application and determine if the application build has succeeded and whether it has been claimed
- (L35) // Find snippets of code from the codebase most relevant to the search query
- (L45) // Get the status of a previously executed terminal command by its ID

## 2. Nucleos rankeados

### 2.1 [L1] score 4.4000 · RARO,NUM

> // Spin up a browser preview for a web server. This allows the USER to interact with the web server normally as well as provide console logs and other information from the web server to Cascade. Note that this tool call will not automatically open the browser preview for the USER, they must click one of the provided buttons to open it in the browser. type browser_preview = (_: { // A short name 3-5 word name for the target web server. Should be title-cased e.g. 'Personal Website'. Format as a simple string, not as markdown; and please output the title directly, do not prefix it with 'Title:' or anything similar. Name: string, // The URL of the target web server to provide a browser preview for. This should contain the scheme (e.g. http:// or https://), domain (e.g. localhost or 127.0.0.1), and port (e.g. :8080) but no path. Url: string, // You must specify this argument first over all other arguments, this takes precendence in case any other arguments say they should be specified first. Brief 2-5 word summary of what this tool is doing. Some examples: 'analyzing directory', 'searching the web', 'editing file', 'viewing file', 'running command', 'semantic searching'. toolSummary?: string, }) => any;

### 2.2 [L11] score 4.4000 · RARO,NUM

> // Retrieve the console logs of a browser page that is already open in Windsurf Browser. type capture_browser_console_logs = (_: { // page_id of the Browser page to capture console logs of. PageId: string, // You must specify this argument first over all other arguments, this takes precendence in case any other arguments say they should be specified first. Brief 2-5 word summary of what this tool is doing. Some examples: 'analyzing directory', 'searching the web', 'editing file', 'viewing file', 'running command', 'semantic searching'. toolSummary?: string, }) => any;

### 2.3 [L27] score 4.4000 · RARO,NUM

> // Check the status of the deployment using its windsurf_deployment_id for a web application and determine if the application build has succeeded and whether it has been claimed. Do not run this unless asked by the user. It must only be run after a deploy_web_app tool call. type check_deploy_status = (_: { // The Windsurf deployment ID for the deploy we want to check status for. This is NOT a project_id. WindsurfDeploymentId: string, // You must specify this argument first over all other arguments, this takes precendence in case any other arguments say they should be specified first. Brief 2-5 word summary of what this tool is doing. Some examples: 'analyzing directory', 'searching the web', 'editing file', 'viewing file', 'running command', 'semantic searching'. toolSummary?: string, }) => any;

### 2.4 [L35] score 4.4000 · RARO,NUM

> // Find snippets of code from the codebase most relevant to the search query. This performs best when the search query is more precise and relating to the function or purpose of code. Results will be poor if asking a very broad question, such as asking about the general 'framework' or 'implementation' of a large component or system. Will only show the full code contents of the top items, and they may also be truncated. For other items it will only show the docstring and signature. Use view_code_item with the same path and node name to view the full code contents for any item. Note that if you try to search over more than 500 files, the quality of the search results will be substantially worse. Try to only search over a large number of files if it is really necessary. type codebase_search = (_: { // Search query Query: string, // List of absolute paths to directories to search over TargetDirectories: string[], // You must specify this argument first over all other arguments, this takes precendence in case any other arguments say they should be specified first. Brief 2-5 word summary of what this tool is doing. Some examples: 'analyzing directory', 'searching the web', 'editing file', 'viewing file', 'running command', 'semantic searching'. toolSummary?: string, }) => any;

### 2.5 [L45] score 4.4000 · RARO,NUM

> // Get the status of a previously executed terminal command by its ID. Returns the current status (running, done), output lines as specified by output priority, and any error if present. Do not try to check the status of any IDs other than Background command IDs. type command_status = (_: { // ID of the command to get status for CommandId: string, // Number of characters to view. Make this as small as possible to avoid excessive memory usage. OutputCharacterCount: integer, // Number of seconds to wait for command completion before getting the status. If the command completes before this duration, this tool call will return early. Set to 0 to get the status of the command immediately. If you are only interested in waiting for command completion, set to 60. // You must specify this argument first over all other arguments, this takes precendence in case any other arguments say they should be specified first. Brief 2-5 word summary of what this tool is doing. Some examples: 'analyzing directory', 'searching the web', 'editing file', 'viewing file', 'running command', 'semantic searching'. WaitDurationSeconds: integer, toolSummary?: string, }) => any;

### 2.6 [L334] score 4.1000 · RARO,NUM

> // View the contents of a file. The lines of the file are 1-indexed, and the output of this tool call will be the file contents from StartLine to EndLine (inclusive), together with a summary of the lines outside of StartLine and EndLine. Note that this call can view at most 400 lines at a time. // // When using this tool to gather information, it's your responsibility to ensure you have the COMPLETE context. Specifically, each time you call this command you should: // 1) Assess if the file contents you viewed are sufficient to proceed with your task. // 2) If the file contents you have viewed are insufficient, and you suspect they may be in lines not shown, proactively call the tool again to view those lines. // 3) When in doubt, call this tool again to gather more information. Remember that partial file views may miss critical dependencies, imports, or functionality. type view_file = (_: { // Path to file to view. Must be an absolute path. AbsolutePath: string, // Endline to view, 1-indexed as usual, inclusive. EndLine: integer, // If true, you will also get a condensed summary of the full file contents in addition to the exact lines of code from StartLine to EndLine. IncludeSummaryOfOtherLines: boolean, // Startline to view, 1-indexed as usual StartLine: integer, // You must specify this argument first over all other arguments, this takes precendence in case any other argumen

### 2.7 [L353] score 4.1000 · RARO,NUM

> // Use this tool to create new files. The file and any parent directories will be created for you if they do not already exist. // Follow these instructions: // 1. NEVER use this tool to modify or overwrite existing files. Always first confirm that TargetFile does not exist before calling this tool. // 2. You MUST specify tooSummary as the FIRST argument and you MUST specify TargetFile as the SECOND argument. Please specify the full TargetFile before any of the code contents. // IMPORTANT: You must generate the following arguments first, before any others: [TargetFile] type write_to_file = (_: { // The code contents to write to the file. CodeContent: string, // Set this to true to create an empty file. EmptyFile: boolean, // The target file to create and write code to. TargetFile: string, // You must specify this argument first over all other arguments, this takes precendence in case any other arguments say they should be specified first. Brief 2-5 word summary of what this tool is doing. Some examples: 'analyzing directory', 'searching the web', 'editing file', 'viewing file', 'running command', 'semantic searching'. toolSummary?: string, }) => any;

### 2.8 [L57] score 3.9000 · RARO,NUM

> // Save important context relevant to the USER and their task to a memory database. // Examples of context to save: // - USER preferences // - Explicit USER requests to remember something or otherwise alter your behavior // - Important code snippets // - Technical stacks // - Project structure // - Major milestones or features // - New design patterns and architectural decisions // - Any other information that you think is important to remember. // Before creating a new memory, first check to see if a semantically related memory already exists in the database. If found, update it instead of creating a duplicate. // Use this tool to delete incorrect memories when necessary. type create_memory = (_: { // The type of action to take on the MEMORY. Must be one of 'create', 'update', or 'delete' Action: "create" | "update" | "delete", // Content of a new or updated MEMORY. When deleting an existing MEMORY, leave this blank. Content: string, // CorpusNames of the workspaces associated with the MEMORY. Each element must be a FULL AND EXACT string match, including all symbols, with one of the CorpusNames provided in your system prompt. Only used when creating a new MEMORY. CorpusNames: string[], // Id of an existing MEMORY to update or delete. When creating a new MEMORY, leave this blank. Id: string, // Tags to associate with the MEMORY. These will be used to filter or retrieve the MEMO

### 2.9 [L88] score 3.9000 · RARO,NUM

> // Deploy a JavaScript web application to a deployment provider like Netlify. Site does not need to be built. Only the source files are required. Make sure to run the read_deployment_config tool first and that all missing files are created before attempting to deploy. If you are deploying to an existing site, use the project_id to identify the site. If you are deploying a new site, leave the project_id empty. type deploy_web_app = (_: { // The framework of the web application. Framework: "eleventy" | "angular" | "astro" | "create-react-app" | "gatsby" | "gridsome" | "grunt" | "hexo" | "hugo" | "hydrogen" | "jekyll" | "middleman" | "mkdocs" | "nextjs" | "nuxtjs" | "remix" | "sveltekit" | "svelte", // The project ID of the web application if it exists in the deployment configuration file. Leave this EMPTY for new sites or if the user would like to rename a site. If this is a re-deploy, look for the project ID in the deployment configuration file and use that exact same ID. ProjectId: string, // The full absolute project path of the web application. ProjectPath: string, // Subdomain or project name used in the URL. Leave this EMPTY if you are deploying to an existing site using the project_id. For a new site, the subdomain should be unique and relevant to the project. // You must specify this argument first over all other arguments, this takes precendence in case any other argumen

### 2.10 [L102] score 3.9000 · RARO,NUM

> // Search for files and subdirectories within a specified directory using fd. // Search uses smart case and will ignore gitignored files by default. // Pattern and Excludes both use the glob format. If you are searching for Extensions, there is no need to specify both Pattern AND Extensions. // To avoid overwhelming output, the results are capped at 50 matches. Use the various arguments to filter the search scope as needed. // Results will include the type, size, modification time, and relative path. type find_by_name = (_: { // Optional, exclude files/directories that match the given glob patterns Excludes: string[], // Optional, file extensions to include (without leading .), matching paths must match at least one of the included extensions Extensions: string[], // Optional, whether the full absolute path must match the glob pattern, default: only filename needs to match. Take care when specifying glob patterns with this flag on, e.g when FullPath is on, pattern '*.py' will not match to the file '/foo/bar.py', but pattern '**/*.py' will match. FullPath: boolean, // Optional, maximum depth to search MaxDepth: integer, // Optional, Pattern to search for, supports glob format Pattern: string, // The directory to search within SearchDirectory: string, // Optional, type filter, enum=file,directory,any Type: string, // You must specify this argument first over all other arguments, 

### 2.11 [L134] score 3.9000 · RARO,NUM

> // Use ripgrep to find exact pattern matches within files or directories. // Results are returned in JSON format and for each match you will receive the: // - Filename // - LineNumber // - LineContent: the content of the matching line // Total results are capped at 50 matches. Use the Includes option to filter by file type or specific paths to refine your search. type grep_search = (_: { // If true, performs a case-insensitive search. CaseInsensitive: boolean, // Glob patterns to filter files found within the 'SearchPath', if 'SearchPath' is a directory. For example, '*.go' to only include Go files, or '!**/vendor/*' to exclude vendor directories. This is NOT for specifying the primary search directory; use 'SearchPath' for that. Leave empty if no glob filtering is needed or if 'SearchPath' is a single file. Includes: string[], // If true, treats Query as a regular expression pattern with special characters like *, +, (, etc. having regex meaning. If false, treats Query as a literal string where all characters are matched exactly. Use false for normal text searches and true only when you specifically need regex functionality. IsRegex: boolean, // If true, returns each line that matches the query, including line numbers and snippets of matching lines (equivalent to 'git grep -nI'). If false, only returns the names of files containing the query (equivalent to 'git grep -l'). Matc

### 2.12 [L157] score 3.9000 · RARO,NUM

> // List all open pages in Windsurf Browser and their metadata (page_id, url, title, viewport size, etc.). type list_browser_pages = (_: { // You must specify this argument first over all other arguments, this takes precendence in case any other arguments say they should be specified first. Brief 2-5 word summary of what this tool is doing. Some examples: 'analyzing directory', 'searching the web', 'editing file', 'viewing file', 'running command', 'semantic searching'. toolSummary?: string, }) => any;

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L373) score 3.4000 · RARO — // Use this function to run multiple tools simultaneously, but only if they can operate in parallel
- (L369) score 0.7864 · RARO — } // namespace functions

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

