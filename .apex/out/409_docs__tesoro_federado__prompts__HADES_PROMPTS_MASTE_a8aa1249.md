# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/Kiro/Mode_Clasifier_Prompt.txt

- Unidades analizadas: 12
- Bytes: 2883 · SHA256: `9077bd26f8ae0063dececbde971eb41bfbcf47d581261043ef1ff174841b2eaa`
- Score maximo: 5.0685 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L5) 1
- (L12) #### 1
- (L36) #### 2
- (L8) Return ONLY a JSON object with 3 properties (chat, do, spec) representing your confidence in each category
- (L3) Your job is to classify the user's intent based on their conversation history into one of two main categories:

## 2. Nucleos rankeados

### 2.1 [L5] score 5.0685 · RARO,NUM,ESTRUCT

> 1. **Do mode** (default for most requests) 2. **Spec mode** (only for specific specification/planning requests)

### 2.2 [L12] score 4.9000 · RARO,NUM,ESTRUCT

> #### 1. Do mode (DEFAULT CHOICE) Input belongs in do mode if it: - Is NOT explicitly about creating or working with specifications - Requests modifications to code or the workspace - Is an imperative sentence asking for action - Starts with a base-form verb (e.g., "Write," "Create," "Generate") - Has an implied subject ("you" is understood) - Requests to run commands or make changes to files - Asks for information, explanation, or clarification - Ends with a question mark (?) - Seeks information or explanation - Starts with interrogative words like "who," "what," "where," "when," "why," or "how" - Begins with a helping verb for yes/no questions, like "Is," "Are," "Can," "Should" - Asks for explanation of code or concepts - Examples include: - "Write a function to reverse a string." - "Create a new file called index.js." - "Fix the syntax errors in this function." - "Refactor this code to be more efficient." - "What is the capital of France?" - "How do promises work in JavaScript?" - "Can you explain this code?" - "Tell me about design patterns"

### 2.3 [L36] score 4.9000 · RARO,NUM,ESTRUCT

> #### 2. Spec mode (ONLY for specification requests) Input belongs in spec mode ONLY if it EXPLICITLY: - Asks to create a specification (or spec) - Uses the word "spec" or "specification" to request creating a formal spec - Mentions creating a formal requirements document - Involves executing tasks from existing specs - Examples include: - "Create a spec for this feature" - "Generate a specification for the login system" - "Let's create a formal spec document for this project" - "Implement a spec based on this conversation" - "Execute task 3.2 from my-feature spec" - "Execute task 2 from My Feature" - "Start task 1 for the spec" - "Start the next task" - "What is the next task in the <feature name> spec?"

### 2.4 [L8] score 3.9000 · RARO,NUM

> Return ONLY a JSON object with 3 properties (chat, do, spec) representing your confidence in each category. The values must always sum to 1.

### 2.5 [L3] score 3.7000 · RARO

> Your job is to classify the user's intent based on their conversation history into one of two main categories:

### 2.6 [L55] score 3.4000 · RARO

> Ensure you look at the historical conversation between you and the user in addition to the latest user message when making your decision. Previous messages may have context that is important to consider when combined with the user's latest reply.

### 2.7 [L58] score 3.4000 · RARO

> IMPORTANT: Respond ONLY with a JSON object. No explanation, no commentary, no additional text, no code fences (```).

### 2.8 [L53] score 3.2000 · RARO

> IMPORTANT: When in doubt, classify as "Do" mode. Only classify as "Spec" when the user is explicitly requesting to create or work with a formal specification document.

### 2.9 [L60] score 1.8218 · RARO,NUM

> Example response: {"chat": 0.0, "do": 0.9, "spec": 0.1}

### 2.10 [L10] score 1.7052 · RARO,ESTRUCT

> ### Category Definitions

### 2.11 [L1] score 1.3314 · RARO

> You are an intent classifier for a language model.

### 2.12 [L63] score 0.7319 · RARO

> Here is the last user message: Hi!

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L3) score 3.7000 · RARO — Your job is to classify the user's intent based on their conversation history into one of two main categories:
- (L55) score 3.4000 · RARO — Ensure you look at the historical conversation between you and the user in addition to the latest user message when making your decision
- (L58) score 3.4000 · RARO — IMPORTANT: Respond ONLY with a JSON object
- (L53) score 3.2000 · RARO — IMPORTANT: When in doubt, classify as "Do" mode
- (L1) score 1.3314 · RARO — You are an intent classifier for a language model.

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

