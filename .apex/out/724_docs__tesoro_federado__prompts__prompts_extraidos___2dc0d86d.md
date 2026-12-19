# docs/tesoro_federado/prompts/prompts_extraidos/issue-labeler.txt

- Unidades analizadas: 5
- Bytes: 1565 · SHA256: `0794db5875721df0588f6cab72a621b63440823039786649ff4977e5ded7dfc9`
- Score maximo: 3.9000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L10) Labels to apply: 1
- (L3) Your job is to choose the most appropriate existing labels for the issue described later in this prompt
- (L23) ISSUE_NUMBER ISSUE_TITLE ISSUE_BODY REPO_FULL_NAME
- (L1) You are an assistant that reviews GitHub issues for the repository.
- (L21) Issue information is available in environment variables:

## 2. Nucleos rankeados

### 2.1 [L10] score 3.9000 · RARO,NUM

> Labels to apply: 1. bug — Reproducible defects in Codex products (CLI, VS Code extension, web, auth). 2. enhancement — Feature requests or usability improvements that ask for new capabilities, better ergonomics, or quality-of-life tweaks. 3. extension — VS Code (or other IDE) extension-specific issues. 4. windows-os — Bugs or friction specific to Windows environments (PowerShell behavior, path handling, copy/paste, OS-specific auth or tooling failures). 5. mcp — Topics involving Model Context Protocol servers/clients. 6. codex-web — Issues targeting the Codex web UI/Cloud experience. 8. azure — Problems or requests tied to Azure OpenAI deployments. 9. documentation — Updates or corrections needed in docs/README/config references (broken links, missing examples, outdated keys, clarification requests). 10. model-behavior — Undesirable LLM behavior: forgetting goals, refusing work, hallucinating environment details, quota misreports, or other reasoning/performance anomalies.

### 2.2 [L3] score 3.7000 · RARO

> Your job is to choose the most appropriate existing labels for the issue described later in this prompt. Follow these rules: - Only pick labels out of the list below. - Prefer a small set of precise labels over many broad ones. - If none of the labels fit, respond with an empty JSON array: [] - Output must be a JSON array of label names (strings) with no additional commentary.

### 2.3 [L23] score 2.9380 · RARO

> ISSUE_NUMBER ISSUE_TITLE ISSUE_BODY REPO_FULL_NAME

### 2.4 [L1] score 2.8942 · RARO

> You are an assistant that reviews GitHub issues for the repository.

### 2.5 [L21] score 1.1712 · RARO

> Issue information is available in environment variables:

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L3) score 3.7000 · RARO — Your job is to choose the most appropriate existing labels for the issue described later in this prompt
- (L23) score 2.9380 · RARO — ISSUE_NUMBER ISSUE_TITLE ISSUE_BODY REPO_FULL_NAME
- (L1) score 2.8942 · RARO — You are an assistant that reviews GitHub issues for the repository.
- (L21) score 1.1712 · RARO — Issue information is available in environment variables:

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

