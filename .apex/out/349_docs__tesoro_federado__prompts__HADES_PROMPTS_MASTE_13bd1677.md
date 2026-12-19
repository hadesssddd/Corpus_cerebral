# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/AGENTS.md

- Unidades analizadas: 19
- Bytes: 4925 · SHA256: `ae8c4ac2110bcaa4be5e49ccc5128a90d1a2685daf3ffd0922bd743d9b71a81e`
- Score maximo: 5.4000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L11) 1
- (L81) 1
- (L5) This document is aligned with the intent from: - Discussion #408: functional decomposition to reduce risk from large mixed-responsibility files
- (L90) - [ ] Change is tightly scoped to one problem
- (L27) - Prefer single-responsibility modules with clear boundaries

## 2. Nucleos rankeados

### 2.1 [L11] score 5.4000 · RARO,NUM,ESTRUCT

> 1. Keep changes safe and reviewable. 2. Prefer small, maintainable, decomposed modules. 3. Preserve behavior outside the target fix. 4. Validate with focused Python unit tests.

### 2.2 [L81] score 4.9000 · RARO,NUM,ESTRUCT

> 1. Understand the task and define explicit in-scope/out-of-scope boundaries. 2. Propose a minimal patch plan before editing. 3. Implement the smallest viable change. 4. Add/update focused tests. 5. Self-review only changed hunks for regressions and scope creep. 6. Summarize risk, validation, and non-target impact in PR notes.

### 2.3 [L5] score 4.4000 · RARO,NUM

> This document is aligned with the intent from: - Discussion #408: functional decomposition to reduce risk from large mixed-responsibility files. - Discussion #365: low-risk contribution workflow, minimal scope, and review rigor.

### 2.4 [L90] score 4.1000 · RARO,NUM

> - [ ] Change is tightly scoped to one problem. - [ ] Non-target paths are unchanged, or changes are explicitly justified. - [ ] New/updated tests cover changed behavior and edge cases. - [ ] No unrelated refactor/formatting churn. - [ ] Required docstrings are present for all new/modified modules, classes, and functions. - [ ] WIP/unstable functionality is feature-flagged and not exposed as default-ready behavior. - [ ] Module LOC policy is met (`<=150` target, `<=200` hard cap or justified exception).

### 2.5 [L27] score 3.9000 · RARO,NUM

> - Prefer single-responsibility modules with clear boundaries. - Target module size: - Optimal: `<= 150` LOC - Hard cap: `200` LOC - Function decomposition rules: - Do one thing at a time; if a function description naturally contains "and", split it. - Split by responsibility, not by convenience. - Keep data flow explicit (`data in, data out`); side effects must be obvious and deliberate. - Push decisions up and push work down (orchestration at higher layers, execution details in lower layers). - The call graph should read clearly from top-level orchestration to leaf operations. - If a module would exceed `200` LOC: - Split by responsibility before merging, or - Add a short justification in PR notes and include a concrete follow-up split plan. - Keep orchestrator/facade modules thin. Move logic into focused helpers/services. - Preserve stable facade imports when splitting large files so external callers are not broken.

### 2.6 [L18] score 3.2000 · RARO

> - Solve one problem per task/PR. - Keep edits minimal: touch only files/functions required for the requested change. - Do not make drive-by refactors, formatting sweeps, or opportunistic cleanups. - Do not alter non-target hardware/runtime paths (CPU/CUDA/MPS/XPU) unless required by the task. - If any cross-path change is necessary, isolate it and justify it in the PR notes. - Preserve existing public interfaces unless the task explicitly requires an interface change.

### 2.7 [L45] score 3.2000 · RARO

> - Add or update tests for every behavior change and bug fix. - Match repository conventions: - Use `unittest`-style tests. - Name test files as `*_test.py` or `test_*.py`. - Keep tests deterministic, fast, and scoped to changed behavior. - Use mocks/fakes for GPU, filesystem, network, and external services where possible. - If a change requires mocking a large portion of the system to test one unit, treat that as a decomposition smell and refactor boundaries. - Include at least: - One success-path test. - One regression/edge-case test for the bug being fixed. - One non-target behavior check when relevant. - Run targeted tests locally before submitting.

### 2.8 [L60] score 3.2000 · RARO

> - Do not expose unfinished or non-functional user-facing flows by default. - Gate WIP or unstable UI/API paths behind explicit feature/release flags. - Keep default behavior stable; "coming soon" paths must not appear as usable functionality unless they are operational and tested.

### 2.9 [L66] score 3.2000 · RARO

> - Use explicit, readable code over clever shortcuts. - Docstrings are mandatory for all new or modified Python modules, classes, and functions. - Docstrings must be concise and include purpose plus key inputs/outputs (and raised exceptions when relevant). - Add type hints for new/modified functions when practical. - Keep functions focused and short; extract helpers instead of nesting complexity. - Use clear names that describe behavior, not implementation trivia. - Prefer pure functions for logic-heavy paths where possible. - Avoid duplicated logic, but do not introduce broad abstractions too early; prefer simple local duplication over unstable premature abstraction. - Handle errors explicitly; avoid bare `except`. - Keep logging actionable; avoid noisy logs and `print` debugging in committed code. - Avoid hidden state and unintended side effects. - Write comments only where intent is non-obvious; keep comments concise and technical.

### 2.10 [L3] score 3.1793 · RARO,NUM

> Guidance for AI coding agents working in `ace-step/ACE-Step-1.5`.

### 2.11 [L25] score 2.8815 · RARO,ESTRUCT

> ## Decomposition and Module Size Policy

### 2.12 [L9] score 2.7721 · RARO,ESTRUCT

> ## Primary Objectives

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L18) score 3.2000 · RARO — - Solve one problem per task/PR
- (L45) score 3.2000 · RARO — - Add or update tests for every behavior change and bug fix
- (L60) score 3.2000 · RARO — - Do not expose unfinished or non-functional user-facing flows by default
- (L66) score 3.2000 · RARO — - Use explicit, readable code over clever shortcuts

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

