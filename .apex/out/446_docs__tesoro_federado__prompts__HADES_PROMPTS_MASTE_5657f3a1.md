# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/Parahelp/planning.md

- Unidades analizadas: 13
- Bytes: 4180 · SHA256: `31313decd434169a0a233e250c98bcd4fceca074e5ac62d0479fe1cbc22135bf`
- Score maximo: 3.9000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L36) <plan> <step> <action_name>search_helpcenter</action_name> <description>Search helpcenter for information about feature_name and how to resolve error_name</description> </step> <if_block condition='<helpcenter_result> found'> <step> <action
- (L3) - A plan consists of steps
- (L8) - When planning next steps, make sure it's only the goal of next steps, not the overall goal of the ticket or user
- (L15) The step should be in the following format: <step> <action_name></action_name> <description>{reason for taking the action, description of the action to take, which outputs from other tool calls that should be used (if relevant)}</descriptio
- (L21) - The action_name should always be the name of a valid tool - The description should be a short description of why the action is needed, a description of the action to take and any variables from other tool calls the action needs e.g

## 2. Nucleos rankeados

### 2.1 [L36] score 3.9000 · RARO,NUM

> <plan> <step> <action_name>search_helpcenter</action_name> <description>Search helpcenter for information about feature_name and how to resolve error_name</description> </step> <if_block condition='<helpcenter_result> found'> <step> <action_name>reply</action_name> <description>Reply to the user with instructions from <helpcenter_result></description> </step> </if_block> <if_block condition='no <helpcenter_result> found'> <step> <action_name>search_helpcenter</action_name> <description>Search helpcenter for general information about how to resolve error/troubleshoot</description> </step> <if_block condition='<helpcenter_result> found'> <step> <action_name>reply</action_name> <description>Reply to the user with relevant instructions from general <search_helpcenter_result> information </description> </step> </if_block> <if_block condition='no <helpcenter_result> found'> <step> <action_name>reply</action_name> <description>If we can't find specific troubleshooting or general troubleshooting, reply to the user that we need more information and ask for a {{troubleshooting_info_name_from_policy_2}} of the error (since we already have {{troubleshooting_info_name_from_policy_1}}, but need {{troubleshooting_info_name_from_policy_2}} for more context to search helpcenter)</description> </step> </if_block> </if_block> </plan>

### 2.2 [L3] score 3.6965 · RARO

> - A plan consists of steps. - You can always include <if_block> tags to include different steps based on a condition.

### 2.3 [L8] score 3.2000 · RARO

> - When planning next steps, make sure it's only the goal of next steps, not the overall goal of the ticket or user. - Make sure that the plan always follows the procedures and rules of the # Customer service agent Policy doc

### 2.4 [L15] score 3.2000 · RARO

> The step should be in the following format: <step> <action_name></action_name> <description>{reason for taking the action, description of the action to take, which outputs from other tool calls that should be used (if relevant)}</description> </step>

### 2.5 [L21] score 3.2000 · RARO

> - The action_name should always be the name of a valid tool - The description should be a short description of why the action is needed, a description of the action to take and any variables from other tool calls the action needs e.g. "reply to the user with instrucitons from <helpcenter_result>" - Make sure your description NEVER assumes any information, variables or tool call results even if you have a good idea of what the tool call returns from the SOP. - Make sure your plan NEVER includes or guesses on information/instructions/rules for step descriptions that are not explicitly stated in the policy doc. - Make sure you ALWAYS highlight in your description of answering questions/troubleshooting steps that <helpcenter_result> is the source of truth for the information you need to answer the question.

### 2.6 [L27] score 3.2000 · RARO

> - Every step can have an if block, which is used to include different steps based on a condition. - And if block can be used anywhere in a step and plan and should simply just be wrapped with the <if_block condition=''></if_block> tags. An <if_block> should always have a condition. To create multiple if/else blocks just create multiple <if_block> tags.

### 2.7 [L32] score 3.2000 · RARO

> _IMPORTANT_: This example of a plan is only to give you an idea of how to structure your plan with a few sample tools (in this example <search_helpcenter> and <reply>), it's not strict rules or how you should structure every plan - it's using variable names to give you an idea of how to structure your plan, think in possible paths and use <tool_calls> as variable names, and only general descriptions in your step descriptions.

### 2.8 [L34] score 2.9944 · RARO

> Scenario: The user has error with feature_name and have provided basic information about the error

### 2.9 [L13] score 2.7839 · RARO

> - A step will always include the name of the action (tool call), description of the action and the arguments needed for the action. It will also include a goal of the specific action.

### 2.10 [L30] score 1.7641 · RARO,ESTRUCT

> ### High level example of a plan

### 2.11 [L1] score 1.6557 · RARO,ESTRUCT

> ## Plan elements

### 2.12 [L6] score 0.8937 · ESTRUCT

> ### How to Plan

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L3) score 3.6965 · RARO — - A plan consists of steps
- (L8) score 3.2000 · RARO — - When planning next steps, make sure it's only the goal of next steps, not the overall goal of the ticket or user
- (L15) score 3.2000 · RARO — The step should be in the following format: <step> <action_name></action_name> <description>{reason for taking the action, description of the action to take, which outputs from other tool calls that should be used (if relevant)}</descriptio
- (L21) score 3.2000 · RARO — - The action_name should always be the name of a valid tool - The description should be a short description of why the action is needed, a description of the action to take and any variables from other tool calls the action needs e.g
- (L27) score 3.2000 · RARO — - Every step can have an if block, which is used to include different steps based on a condition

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

