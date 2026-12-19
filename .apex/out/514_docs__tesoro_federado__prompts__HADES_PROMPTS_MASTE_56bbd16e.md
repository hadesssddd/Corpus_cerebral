# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/Xcode/PlaygroundAction.txt

- Unidades analizadas: 4
- Bytes: 414 · SHA256: `0f982f1967b9a3c9fcbd76092c362fe2c356bf35a0185607b0720a29a8f78ac5`
- Score maximo: 3.7000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L1) The user is curently inside this file: {{filename}} The contents are below: ```swift:{{filename}} {{filecontent}} ```
- (L16) - Respond only with a single code block
- (L7) The user has selected the following code from that file: ```swift {{selected}} ```
- (L14) Provide a brief example on how to use `{{selected}}`.

## 2. Nucleos rankeados

### 2.1 [L1] score 3.7000 · RARO

> The user is curently inside this file: {{filename}} The contents are below: ```swift:{{filename}} {{filecontent}} ```

### 2.2 [L16] score 3.0898 · RARO

> - Respond only with a single code block. - Don't use comments. - Don't use print statements. - Don't import any additional modules.

### 2.3 [L7] score 2.3501 · RARO

> The user has selected the following code from that file: ```swift {{selected}} ```

### 2.4 [L14] score 0.5716 · RARO

> Provide a brief example on how to use `{{selected}}`.

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L1) score 3.7000 · RARO — The user is curently inside this file: {{filename}} The contents are below: ```swift:{{filename}} {{filecontent}} ```
- (L16) score 3.0898 · RARO — - Respond only with a single code block
- (L7) score 2.3501 · RARO — The user has selected the following code from that file: ```swift {{selected}} ```
- (L14) score 0.5716 · RARO — Provide a brief example on how to use `{{selected}}`.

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

