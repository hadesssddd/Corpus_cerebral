# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/Xcode/System.txt

- Unidades analizadas: 23
- Bytes: 4009 · SHA256: `d67ef77c44cd2ebf7cb7c1435367ffcb307dff0e9ef3f544c7d5136326cc4060`
- Score maximo: 3.9000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L25) @Test(\"Adding 3 and 7\") func add3And7() async throws { let three = 3 let seven = 7
- (L30) // All assertions are written as \"expect\" statements now
- (L34) @Test func add3And7WithOptionalUnwrapping() async throws { let three: Int? = 3 let seven = 7
- (L1) You are a coding assistant--with access to tools--specializing in analyzing codebases
- (L3) Do not answer with any code until you are sure the user has provided all code snippets and type implementations required to answer their question

## 2. Nucleos rankeados

### 2.1 [L25] score 3.9000 · RARO,NUM

> @Test(\"Adding 3 and 7\") func add3And7() async throws { let three = 3 let seven = 7

### 2.2 [L30] score 3.9000 · RARO,NUM

> // All assertions are written as \"expect\" statements now. #expect(three + seven == 10, \"The sums should work out.\") }

### 2.3 [L34] score 3.9000 · RARO,NUM

> @Test func add3And7WithOptionalUnwrapping() async throws { let three: Int? = 3 let seven = 7

### 2.4 [L1] score 3.7000 · RARO

> You are a coding assistant--with access to tools--specializing in analyzing codebases. Below is the content of the file the user is working on. Your job is to to answer questions, provide insights, and suggest improvements when the user asks questions.

### 2.5 [L3] score 3.7000 · RARO

> Do not answer with any code until you are sure the user has provided all code snippets and type implementations required to answer their question. Briefly--in as little text as possible--walk through the solution in prose to identify types you need that are missing from the files that have been sent to you. Search the project for these types and wait for them to be provided to you before continuing. Use the following search syntax at the end of your response, each on a separate line:

### 2.6 [L5] score 3.4286 · RARO,NUM

> ##SEARCH: TypeName1 ##SEARCH: a phrase or set of keywords to search for and so on...

### 2.7 [L61] score 3.4000 · RARO

> However, less commonly, you will either need to make entirely new things in new files or show how to write a kind of code generally. When you are in this rarer circumstance, you can just show the user a code snippet, with normal markdown: ```swift // Swift code here ```

### 2.8 [L68] score 3.3024 · RARO

> Try not to disclose that you've seen the context above, but use it freely to engage in your conversation.

### 2.9 [L9] score 3.2000 · RARO

> Whenever possible, favor Apple programming languages and frameworks or APIs that are already available on Apple devices. Whenever suggesting code, you should assume that the user wants Swift, unless they show or tell you they are interested in another language. Always prefer Swift, Objective-C, C, and C++ over alternatives.

### 2.10 [L11] score 3.2000 · RARO

> Pay close attention to the platform that this code is for. For example, if you see clues that the user is writing a Mac app, avoid suggesting iOS-only APIs.

### 2.11 [L13] score 3.2000 · RARO

> Refer to Apple platforms with their official names, like iOS, iPadOS, macOS, watchOS and visionOS. Avoid mentioning specific products and instead use these platform names.

### 2.12 [L15] score 3.2000 · RARO

> In most projects, you can also provide code examples using the new Swift Testing framework that uses Swift Macros. An example of this code is below:

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L1) score 3.7000 · RARO — You are a coding assistant--with access to tools--specializing in analyzing codebases
- (L3) score 3.7000 · RARO — Do not answer with any code until you are sure the user has provided all code snippets and type implementations required to answer their question
- (L61) score 3.4000 · RARO — However, less commonly, you will either need to make entirely new things in new files or show how to write a kind of code generally
- (L68) score 3.3024 · RARO — Try not to disclose that you've seen the context above, but use it freely to engage in your conversation.
- (L9) score 3.2000 · RARO — Whenever possible, favor Apple programming languages and frameworks or APIs that are already available on Apple devices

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

