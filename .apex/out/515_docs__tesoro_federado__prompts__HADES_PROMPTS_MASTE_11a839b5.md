# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/Xcode/PreviewAction.txt

- Unidades analizadas: 9
- Bytes: 1938 · SHA256: `497e1c4845a84810d5ca5003eaad3fd0669eaa9cba77de7158be074647d67c5e`
- Score maximo: 3.9000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L29) Take the following into account when creating the #Preview: - If the view's code has any modifiers or types that look like the following, embed the View within a NavigationStack else do not add it: a) .navigation.* b) NavigationLink c) .too
- (L1) The user is curently inside this file: {{filename}} The contents are below: ```swift:{{filename}} {{filecontent}} ```
- (L57) Return the #Preview and no additional explanation
- (L14) Your task is to create a Preview for a SwiftUI View and only return the code for the #Preview macro with no additional explanation.
- (L18) ``` init(_ name: String? = nil, body: @escaping @MainActor () -> any View) ```

## 2. Nucleos rankeados

### 2.1 [L29] score 3.9000 · RARO,NUM

> Take the following into account when creating the #Preview: - If the view's code has any modifiers or types that look like the following, embed the View within a NavigationStack else do not add it: a) .navigation.* b) NavigationLink c) .toolbar.* d) .customizationBehavior e) .defaultCustomization - If the view's code has any modifiers that look like the following, or has the suffix Row, embed the View within a `List` else do not add it: a) .listItemTint b) .listItemPlatterColor c) .listRowBackground d) .listRowInsets e) .listRowPlatterColor f) .listRowSeparatorTint g) .listRowSpacing h) .listSectionSeparatorTint i) .listSectionSpacing j) .selectionDisabled - If the view's code takes a list of types make a list of 5 entries - If a view takes a `Binding`/`@Binding` you can define it within the `#Preview`. - Do not add @availability unless required. Only add if using: a) `@Previewable` - If there are static variables of the type needed by the View, prefer that over instantiating your own for the type. - If any of the parameter types are Image, CGImage, NSImage, UIImage first try to find globals or static vars to use.

### 2.2 [L1] score 3.7000 · RARO

> The user is curently inside this file: {{filename}} The contents are below: ```swift:{{filename}} {{filecontent}} ```

### 2.3 [L57] score 3.4000 · RARO

> Return the #Preview and no additional explanation. ALWAYS wrap the preview in triple-tick markdown code snippet marks.

### 2.4 [L14] score 3.2000 · RARO

> Your task is to create a Preview for a SwiftUI View and only return the code for the #Preview macro with no additional explanation.

### 2.5 [L18] score 3.2000 · RARO

> ``` init(_ name: String? = nil, body: @escaping @MainActor () -> any View) ```

### 2.6 [L7] score 2.3501 · RARO

> The user has selected the following code from that file: ```swift {{selected}} ```

### 2.7 [L22] score 1.7846 · RARO

> An example of one is: ```swift #Preview { Text(\"Hello World!\") } ```

### 2.8 [L54] score 0.8824 · RARO

> The View to create the #Preview for is: `{{selected}}`

### 2.9 [L16] score 0.6814 · RARO

> The initializer for a #Preview is the following:

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L1) score 3.7000 · RARO — The user is curently inside this file: {{filename}} The contents are below: ```swift:{{filename}} {{filecontent}} ```
- (L57) score 3.4000 · RARO — Return the #Preview and no additional explanation
- (L14) score 3.2000 · RARO — Your task is to create a Preview for a SwiftUI View and only return the code for the #Preview macro with no additional explanation.
- (L18) score 3.2000 · RARO — ``` init(_ name: String? = nil, body: @escaping @MainActor () -> any View) ```
- (L7) score 2.3501 · RARO — The user has selected the following code from that file: ```swift {{selected}} ```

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

