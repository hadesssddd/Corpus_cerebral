# docs/tesoro_federado/prompts/prompts_extraidos/commit_message_prompt.txt

- Unidades analizadas: 6
- Bytes: 889 · SHA256: `ab1fce70653db7d34c9838fd08035f292abd2a2e9fa402db898e3d5764d596ec`
- Score maximo: 3.9000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L11) - Separate the subject from the body with a blank line - Try to limit the subject line to 50 characters - Capitalize the subject line - Do not end the subject line with any punctuation - Use the imperative mood in the subject line - Wrap th
- (L1) You are an expert at writing Git commits
- (L3) If you can accurately express the change in just the subject line, don't include anything in the message body
- (L7) Only return the commit message in your response
- (L5) Don't repeat information from the subject line in the message body.

## 2. Nucleos rankeados

### 2.1 [L11] score 3.9000 · RARO,NUM

> - Separate the subject from the body with a blank line - Try to limit the subject line to 50 characters - Capitalize the subject line - Do not end the subject line with any punctuation - Use the imperative mood in the subject line - Wrap the body at 72 characters - Keep the body short and concise (omit it entirely if not useful)

### 2.2 [L1] score 3.7000 · RARO

> You are an expert at writing Git commits. Your job is to write a short clear commit message that summarizes the changes.

### 2.3 [L3] score 3.2000 · RARO

> If you can accurately express the change in just the subject line, don't include anything in the message body. Only use the body when it is providing *useful* information.

### 2.4 [L7] score 3.0810 · RARO

> Only return the commit message in your response. Do not include any additional meta-commentary about the task. Do not include the raw diff output in the commit message.

### 2.5 [L5] score 2.5201 · RARO

> Don't repeat information from the subject line in the message body.

### 2.6 [L9] score 0.3020 · RARO

> Follow good Git style:

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L1) score 3.7000 · RARO — You are an expert at writing Git commits
- (L3) score 3.2000 · RARO — If you can accurately express the change in just the subject line, don't include anything in the message body
- (L7) score 3.0810 · RARO — Only return the commit message in your response
- (L5) score 2.5201 · RARO — Don't repeat information from the subject line in the message body.
- (L9) score 0.3020 · RARO — Follow good Git style:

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

