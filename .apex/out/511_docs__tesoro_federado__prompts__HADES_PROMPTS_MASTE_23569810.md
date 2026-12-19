# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/Xcode/DocumentAction.txt

- Unidades analizadas: 4
- Bytes: 374 · SHA256: `1193d0978788594be85a949923ac9af628380d20081b9a8f42c0dd48207f9db5`
- Score maximo: 3.7000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L1) The user is curently inside this file: {{filename}} The contents are below: ```swift:{{filename}} {{filecontent}} ```
- (L16) - Respond with a single code block
- (L7) The user has selected the following code from that file: ```swift {{selected_code}} ```
- (L14) Provide documentation for `{{selected_code}}`.

## 2. Nucleos rankeados

### 2.1 [L1] score 3.7000 · RARO

> The user is curently inside this file: {{filename}} The contents are below: ```swift:{{filename}} {{filecontent}} ```

### 2.2 [L16] score 3.4000 · RARO

> - Respond with a single code block. - Only include documentation comments. No other Swift code.

### 2.3 [L7] score 2.2646 · RARO

> The user has selected the following code from that file: ```swift {{selected_code}} ```

### 2.4 [L14] score 0.6710 · RARO

> Provide documentation for `{{selected_code}}`.

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L1) score 3.7000 · RARO — The user is curently inside this file: {{filename}} The contents are below: ```swift:{{filename}} {{filecontent}} ```
- (L16) score 3.4000 · RARO — - Respond with a single code block
- (L7) score 2.2646 · RARO — The user has selected the following code from that file: ```swift {{selected_code}} ```
- (L14) score 0.6710 · RARO — Provide documentation for `{{selected_code}}`.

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

