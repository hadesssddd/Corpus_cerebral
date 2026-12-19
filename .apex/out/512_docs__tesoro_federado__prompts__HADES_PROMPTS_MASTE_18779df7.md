# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/Xcode/ExplainAction.txt

- Unidades analizadas: 3
- Bytes: 245 · SHA256: `ee4aa3a933139e184c5190027b3095f02ae08b59f2e98deedb5f3e6c1495e72a`
- Score maximo: 3.7000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L1) The user is curently inside this file: {{filename}} The contents are below: ```swift:{{filename}} {{filecontent}} ```
- (L7) The user has selected the following code from that file: ```swift {{selected}} ```
- (L14) Explain this to me.

## 2. Nucleos rankeados

### 2.1 [L1] score 3.7000 · RARO

> The user is curently inside this file: {{filename}} The contents are below: ```swift:{{filename}} {{filecontent}} ```

### 2.2 [L7] score 2.3501 · RARO

> The user has selected the following code from that file: ```swift {{selected}} ```

### 2.3 [L14] score 0.1709 · RARO

> Explain this to me.

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L1) score 3.7000 · RARO — The user is curently inside this file: {{filename}} The contents are below: ```swift:{{filename}} {{filecontent}} ```
- (L7) score 2.3501 · RARO — The user has selected the following code from that file: ```swift {{selected}} ```
- (L14) score 0.1709 · RARO — Explain this to me.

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

