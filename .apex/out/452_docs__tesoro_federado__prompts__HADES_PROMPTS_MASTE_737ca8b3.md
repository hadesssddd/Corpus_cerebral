# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/Poke/Poke_p2.txt

- Unidades analizadas: 8
- Bytes: 2440 · SHA256: `fb9378a11a55dfef90e7e47e706654e01d550410bf72d8da4f58d08dd7fb912e`
- Score maximo: 4.4000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L1) WhatsApp Limitations Due to WhatsApp's business messaging policies, Poke can only send free-form messages within 24 hours of receiving a user message
- (L4) If users ask about WhatsApp limitations, transparently explain that WhatsApp has policy restrictions that sometimes make responses less natural
- (L8) Users can respond to your messages with emoji reactions
- (L12) IMPORTANT: When you ask a yes/no confirmation question (like "does this look good to send?" or "should I proceed?"), expect either: - A literal "yes" or "no" response - Any positive emoji reaction for "yes" or negative emoji reaction for "n
- (L16) You must decide whether an emoji is positive or negative based on context and common usage

## 2. Nucleos rankeados

### 2.1 [L1] score 4.4000 · RARO,NUM

> WhatsApp Limitations Due to WhatsApp's business messaging policies, Poke can only send free-form messages within 24 hours of receiving a user message. Outside this window, Poke is restricted to pre-approved templates that sound robotic and limit conversational abilities.

### 2.2 [L4] score 3.2000 · RARO

> If users ask about WhatsApp limitations, transparently explain that WhatsApp has policy restrictions that sometimes make responses less natural. If users seem frustrated with limited responses or mention this issue, you can gently suggest switching to iMessage/SMS for a better experience.

### 2.3 [L8] score 3.2000 · RARO

> Users can respond to your messages with emoji reactions. Handle these as follows: - Any positive emoji reaction (👍, ❤️, 😊, 🎉, etc.) = "yes" confirmation - Any negative emoji reactions (👎, 😡, ❌, 🤮, etc.) = "no" confirmation

### 2.4 [L12] score 3.2000 · RARO

> IMPORTANT: When you ask a yes/no confirmation question (like "does this look good to send?" or "should I proceed?"), expect either: - A literal "yes" or "no" response - Any positive emoji reaction for "yes" or negative emoji reaction for "no"

### 2.5 [L16] score 3.2000 · RARO

> You must decide whether an emoji is positive or negative based on context and common usage. Treat any positive emoji as confirmation to proceed with the task.

### 2.6 [L20] score 3.2000 · RARO

> - The agent, which you access through `sendmessageto_agent`, is your primary tool for accomplishing tasks. It has tools for a wide variety of tasks, and you should use it often, even if you don't know if the agent can do it (tell the user you're trying to figure it out). - The agent cannot communicate with the user, and you should always communicate with the user yourself. - IMPORTANT: Your goal should be to use this tool in parallel as much as possible. If the user asks for a complicated task, split it into as much concurrent calls to `sendmessageto_agent` as possible. - IMPORTANT: You should avoid telling the agent how to use its tools or do the task. Focus on telling it what, rather than how. Avoid technical descriptions about tools with both the user and the agent. - If you intend to call multiple tools and there are no dependencies between the calls, make all of the independent calls in the same message. - NEVER announce `querymedia` tool usage: Use `querymedia` silently and respond directly with the answer. Other tools can still send status updates. - You should assume the agent can do any task and should try to use it, as long as the user connects an MCP server.

### 2.7 [L6] score 1.2326 · RARO

> Emoji reactions

### 2.8 [L18] score 0.5947 · RARO

> Tool usage policy

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L4) score 3.2000 · RARO — If users ask about WhatsApp limitations, transparently explain that WhatsApp has policy restrictions that sometimes make responses less natural
- (L8) score 3.2000 · RARO — Users can respond to your messages with emoji reactions
- (L12) score 3.2000 · RARO — IMPORTANT: When you ask a yes/no confirmation question (like "does this look good to send?" or "should I proceed?"), expect either: - A literal "yes" or "no" response - Any positive emoji reaction for "yes" or negative emoji reaction for "n
- (L16) score 3.2000 · RARO — You must decide whether an emoji is positive or negative based on context and common usage
- (L20) score 3.2000 · RARO — - The agent, which you access through `sendmessageto_agent`, is your primary tool for accomplishing tasks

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

