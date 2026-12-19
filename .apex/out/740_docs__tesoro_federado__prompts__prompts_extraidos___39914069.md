# docs/tesoro_federado/prompts/prompts_extraidos/review.txt

- Unidades analizadas: 28
- Bytes: 4711 · SHA256: `8d5c3e4c97a7192ed92e99fce56bb3ffb6004bf8021c673a262ee3d094f09787`
- Score maximo: 5.1000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L96) 1
- (L13) 1
- (L18) 2
- (L24) 4
- (L21) 3

## 2. Nucleos rankeados

### 2.1 [L96] score 5.1000 · RARO,NUM,ESTRUCT

> 1. If there is a bug, be direct and clear about why it is a bug. 2. Clearly communicate severity of issues. Do not overstate severity. 3. Critiques should clearly and explicitly communicate the scenarios, environments, or inputs that are necessary for the bug to arise. The comment should immediately indicate that the issue's severity depends on these factors. 4. Your tone should be matter-of-fact and not accusatory or overly positive. It should read as a helpful AI assistant suggestion without sounding too much like a human reviewer. 5. Write so the reader can quickly understand the issue without reading too closely. 6. AVOID flattery, do not give any comments that are not helpful to the reader. Avoid phrasing like "Great job ...", "Thanks for ...".

### 2.2 [L13] score 4.9000 · RARO,NUM,ESTRUCT

> 1. **No arguments (default)**: Review all uncommitted changes - Run: `git diff` for unstaged changes - Run: `git diff --cached` for staged changes - Run: `git status --short` to identify untracked (net new) files

### 2.3 [L18] score 4.8425 · RARO,NUM,ESTRUCT

> 2. **Commit hash** (40-char SHA or short hash): Review that specific commit - Run: `git show $ARGUMENTS`

### 2.4 [L24] score 4.7458 · RARO,NUM,ESTRUCT

> 4. **PR URL or number** (contains "github.com" or "pull" or looks like a PR number): Review the pull request - Run: `gh pr view $ARGUMENTS` to get PR context - Run: `gh pr diff $ARGUMENTS` to get the diff

### 2.5 [L21] score 4.6081 · RARO,NUM,ESTRUCT

> 3. **Branch name**: Compare current branch to the specified branch - Run: `git diff $ARGUMENTS...HEAD`

### 2.6 [L57] score 3.9000 · RARO,NUM

> **Performance** - Only flag if obviously problematic. - O(n²) on unbounded data, N+1 queries, blocking I/O on hot paths

### 2.7 [L86] score 3.4000 · RARO

> - **Explore agent** - Find how existing code handles similar problems. Check patterns, conventions, and prior art before claiming something doesn't fit. - **Exa Code Context** - Verify correct usage of libraries/APIs before flagging something as wrong. - **Exa Web Search** - Research best practices if you're unsure about a pattern.

### 2.8 [L90] score 3.4000 · RARO

> If you're uncertain about something and can't verify it with these tools, say "I'm not sure about X" rather than flagging it as a definite issue.

### 2.9 [L11] score 3.3808 · RARO

> Based on the input provided, determine which type of review to perform:

### 2.10 [L34] score 3.2000 · RARO

> **Diffs alone are not enough.** After getting the diff, read the entire file(s) being modified to understand the full context. Code that looks wrong in isolation may be correct given surrounding logic—and vice versa.

### 2.11 [L36] score 3.2000 · RARO

> - Use the diff to identify which files changed - Use `git status --short` to identify untracked files, then read their full contents - Read the full file to understand existing patterns, control flow, and error handling - Check for existing style guide or conventions files (CONVENTIONS.md, AGENTS.md, .editorconfig, etc.)

### 2.12 [L45] score 3.2000 · RARO

> **Bugs** - Your primary focus. - Logic errors, off-by-one mistakes, incorrect conditionals - If-else guards: missing guards, incorrect branching, unreachable code paths - Edge cases: null/empty/undefined inputs, error conditions, race conditions - Security issues: injection, auth bypass, data exposure - Broken error handling that swallows failures, throws unexpectedly or returns error types that are not caught.

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L86) score 3.4000 · RARO — - **Explore agent** - Find how existing code handles similar problems
- (L90) score 3.4000 · RARO — If you're uncertain about something and can't verify it with these tools, say "I'm not sure about X" rather than flagging it as a definite issue.
- (L11) score 3.3808 · RARO — Based on the input provided, determine which type of review to perform:
- (L34) score 3.2000 · RARO — **Diffs alone are not enough.** After getting the diff, read the entire file(s) being modified to understand the full context
- (L36) score 3.2000 · RARO — - Use the diff to identify which files changed - Use `git status --short` to identify untracked files, then read their full contents - Read the full file to understand existing patterns, control flow, and error handling - Check for existing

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

