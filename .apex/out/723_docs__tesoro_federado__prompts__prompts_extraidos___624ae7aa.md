# docs/tesoro_federado/prompts/prompts_extraidos/issue-deduplicator.txt

- Unidades analizadas: 4
- Bytes: 1217 · SHA256: `cef4b42751dfe0c59199d113629adfa837eb7cca6408661404a1cfbf77fac7e7`
- Score maximo: 3.7000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L1) You are an assistant that triages new GitHub issues by identifying potential duplicates.
- (L3) You will receive the following JSON files located in the current working directory: - `codex-current-issue.json`: JSON object describing the newly created issue (fields: number, title, body)
- (L7) Instructions: - Load both files as JSON and review their contents carefully
- (L15) Output requirements: - Respond with a JSON array of issue numbers (integers), ordered from most likely duplicate to least

## 2. Nucleos rankeados

### 2.1 [L1] score 3.7000 · RARO

> You are an assistant that triages new GitHub issues by identifying potential duplicates.

### 2.2 [L3] score 3.2000 · RARO

> You will receive the following JSON files located in the current working directory: - `codex-current-issue.json`: JSON object describing the newly created issue (fields: number, title, body). - `codex-existing-issues.json`: JSON array of recent issues (each element includes number, title, body, createdAt).

### 2.3 [L7] score 3.2000 · RARO

> Instructions: - Load both files as JSON and review their contents carefully. The codex-existing-issues.json file is large, ensure you explore all of it. - Compare the current issue against the existing issues to find up to five that appear to describe the same underlying problem or request. - Only consider an issue a potential duplicate if there is a clear overlap in symptoms, feature requests, reproduction steps, or error messages. - Prioritize newer issues when similarity is comparable. - Ignore pull requests and issues whose similarity is tenuous. - When unsure, prefer returning fewer matches.

### 2.4 [L15] score 3.2000 · RARO

> Output requirements: - Respond with a JSON array of issue numbers (integers), ordered from most likely duplicate to least. - Include at most five numbers. - If you find no plausible duplicates, respond with `[]`.

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L1) score 3.7000 · RARO — You are an assistant that triages new GitHub issues by identifying potential duplicates.
- (L3) score 3.2000 · RARO — You will receive the following JSON files located in the current working directory: - `codex-current-issue.json`: JSON object describing the newly created issue (fields: number, title, body)
- (L7) score 3.2000 · RARO — Instructions: - Load both files as JSON and review their contents carefully
- (L15) score 3.2000 · RARO — Output requirements: - Respond with a JSON array of issue numbers (integers), ordered from most likely duplicate to least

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

