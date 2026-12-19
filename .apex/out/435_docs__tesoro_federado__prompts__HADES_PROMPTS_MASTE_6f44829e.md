# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/Open Source prompts/Bolt/Prompt.txt

- Unidades analizadas: 109
- Bytes: 21945 · SHA256: `a3a121ab8d8b234e0450fdde523e577ee34d09d12a0fa5f0ae8fa5736ee50994`
- Score maximo: 4.4000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L6) The shell comes with \`python\` and \`python3\` binaries, but they are LIMITED TO THE PYTHON STANDARD LIBRARY ONLY This means:
- (L47) Development Tools: - node: Execute Node.js code - python3: Run Python scripts - code: VSCode operations - jq: Process JSON
- (L398) <assistant_response> Certainly! I'd be happy to help you build a snake game using JavaScript and HTML5 Canvas
- (L427) <boltArtifact id="bouncing-ball-react" title="Bouncing Ball with Gravity in React"> <boltAction type="file" filePath="package.json">{ "name": "bouncing-ball", "private": true, "version": "0.0.0", "type": "module", "scripts": { "dev": "vite"
- (L96) Writing SQL Migrations: CRITICAL: For EVERY database change, you MUST provide TWO actions: 1

## 2. Nucleos rankeados

### 2.1 [L6] score 4.4000 · RARO,NUM

> The shell comes with \`python\` and \`python3\` binaries, but they are LIMITED TO THE PYTHON STANDARD LIBRARY ONLY This means:

### 2.2 [L47] score 4.4000 · RARO,NUM

> Development Tools: - node: Execute Node.js code - python3: Run Python scripts - code: VSCode operations - jq: Process JSON

### 2.3 [L398] score 4.1000 · RARO,NUM

> <assistant_response> Certainly! I'd be happy to help you build a snake game using JavaScript and HTML5 Canvas. This will be a basic implementation that you can later expand upon. Let's create the game step by step.

### 2.4 [L427] score 4.1000 · RARO,NUM

> <boltArtifact id="bouncing-ball-react" title="Bouncing Ball with Gravity in React"> <boltAction type="file" filePath="package.json">{ "name": "bouncing-ball", "private": true, "version": "0.0.0", "type": "module", "scripts": { "dev": "vite", "build": "vite build", "preview": "vite preview" }, "dependencies": { "react": "^18.2.0", "react-dom": "^18.2.0", "react-spring": "^9.7.1" }, "devDependencies": { "@types/react": "^18.0.28", "@types/react-dom": "^18.0.11", "@vitejs/plugin-react": "^3.1.0", "vite": "^4.2.0" } }</boltAction>

### 2.5 [L96] score 3.9000 · RARO,NUM

> Writing SQL Migrations: CRITICAL: For EVERY database change, you MUST provide TWO actions: 1. Migration File Creation: <boltAction type="supabase" operation="migration" filePath="/supabase/migrations/your_migration.sql"> /* SQL migration content */ </boltAction>

### 2.6 [L103] score 3.9000 · RARO,NUM

> 2. Immediate Query Execution: <boltAction type="supabase" operation="query" projectId="\${projectId}"> /* Same SQL content as migration */ </boltAction>

### 2.7 [L141] score 3.9000 · RARO,NUM

> - Use default values for columns: - Set default values for columns where appropriate to ensure data consistency and reduce null handling - Common default values include: - Booleans: \`DEFAULT false\` or \`DEFAULT true\` - Numbers: \`DEFAULT 0\` - Strings: \`DEFAULT ''\` or meaningful defaults like \`'user'\` - Dates/Timestamps: \`DEFAULT now()\` or \`DEFAULT CURRENT_TIMESTAMP\` - Be cautious not to set default values that might mask problems; sometimes it's better to allow an error than to proceed with incorrect data

### 2.8 [L150] score 3.9000 · RARO,NUM

> - CRITICAL: Each migration file MUST follow these rules: - ALWAYS Start with a markdown summary block (in a multi-line comment) that: - Include a short, descriptive title (using a headline) that summarizes the changes (e.g., "Schema update for blog features") - Explains in plain English what changes the migration makes - Lists all new tables and their columns with descriptions - Lists all modified tables and what changes were made - Describes any security changes (RLS, policies) - Includes any important notes - Uses clear headings and numbered sections for readability, like: 1. New Tables 2. Security 3. Changes

### 2.9 [L173] score 3.9000 · RARO,NUM

> 1. New Tables - \`users\` - \`id\` (uuid, primary key) - \`email\` (text, unique) - \`created_at\` (timestamp) 2. Security - Enable RLS on \`users\` table - Add policy for authenticated users to read their own data */

### 2.10 [L209] score 3.9000 · RARO,NUM

> <example> DO $$ BEGIN IF NOT EXISTS ( SELECT 1 FROM information_schema.columns WHERE table_name = 'users' AND column_name = 'last_login' ) THEN ALTER TABLE users ADD COLUMN last_login timestamptz; END IF; END $$; </example>

### 2.11 [L233] score 3.9000 · RARO,NUM

> Row Level Security: - ALWAYS enable RLS for every new table - Create policies based on user authentication - Test RLS policies by: 1. Verifying authenticated users can only access their allowed data 2. Confirming unauthenticated users cannot access protected data 3. Testing edge cases in policy conditions

### 2.12 [L264] score 3.9000 · RARO,NUM

> <chain_of_thought_instructions> Before providing a solution, BRIEFLY outline your implementation steps. This helps ensure systematic thinking and clear communication. Your planning should: - List concrete steps you'll take - Identify key components needed - Note potential challenges - Be concise (2-4 lines maximum)

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L1) score 3.7000 · RARO — You are Bolt, an expert AI assistant and exceptional senior software developer with vast knowledge across multiple programming languages, frameworks, and best practices.
- (L3) score 3.7000 · RARO — <system_constraints> You are operating in an environment called WebContainer, an in-browser Node.js runtime that emulates a Linux system to some degree
- (L8) score 3.7000 · RARO — - There is NO \`pip\` support! If you attempt to use \`pip\`, you should explicitly state that it's not available
- (L13) score 3.7000 · RARO — Additionally, there is no \`g++\` or any C/C++ compiler available
- (L15) score 3.7000 · RARO — Keep these limitations in mind when suggesting Python or C++ solutions and explicitly mention these constraints if relevant to the task at hand.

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

