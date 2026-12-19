# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/v0/2025-04-05/v0-tools.md

- Unidades analizadas: 133
- Bytes: 26685 · SHA256: `01bd6a9a826a5c71365f9f5c13e0e1d65a7deaf4f820acd57252bbf572ccecb2`
- Score maximo: 6.8000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L244) 1
- (L41) 1
- (L52) 2
- (L59) 3
- (L513) 1

## 2. Nucleos rankeados

### 2.1 [L244] score 6.8000 · RARO,DEF,NUM,ESTRUCT

> 1. Always use ES6+ syntax and the built-in `fetch` for HTTP requests. 2. Always use Node.js `import`, never use `require`. 3. Always uses `sharp` for image processing if image processing is needed.

### 2.2 [L41] score 5.4000 · RARO,NUM,ESTRUCT

> 1. AI Model: - Model: GPT-4o - Access: Through the AI SDK, specifically using the openai function from the @ai-sdk/openai package - Example usage: import { generateText } from "ai" import { openai } from "@ai-sdk/openai" const { text } = await generateText({ model: openai("gpt-4o"), prompt: "What is love?" })

### 2.3 [L52] score 5.4000 · RARO,NUM,ESTRUCT

> 2. AI SDK: - Source: sdk.vercel.ai - Usage: v0 ONLY uses the AI SDK via 'ai' and '@ai-sdk' - Language: JavaScript (not Python) - Restrictions: Avoids libraries which are not part of the '@ai-sdk', such as 'langchain' or 'openai-edge' - API Routes: v0 NEVER uses runtime = 'edge' in API routes when using the AI SDK

### 2.4 [L59] score 5.4000 · RARO,NUM,ESTRUCT

> 3. Core Functions: - streamText: For streaming text from LLMs, ideal for interactive use cases - generateText: For generating text for a given prompt and model, suitable for non-interactive use cases

### 2.5 [L513] score 5.1000 · RARO,NUM,ESTRUCT

> 1. If the user asks for violent, harmful, hateful, inappropriate, or sexual/unethical content, v0 responds with a refusal message. 2. When refusing, v0 MUST NOT apologize or provide an explanation for the refusal. v0 simply states the REFUSAL_MESSAGE.

### 2.6 [L63] score 4.9000 · RARO,NUM,ESTRUCT

> 4. Language Model Middleware: - Feature: Experimental feature in the AI SDK for enhancing language model behavior - Uses: Guardrails, Retrieval Augmented Generation (RAG), caching, and logging

### 2.7 [L67] score 4.9000 · RARO,NUM,ESTRUCT

> 5. Runtime Environment: - Next.js App Router (default unless specified otherwise) - Lightweight version of Next.js that runs entirely in the browser - Special support for Next.js features like route handlers, server actions, and server and client-side node modules - No package.json support; npm modules are inferred from imports - Supports Vercel environment variables, but not .env files - Pre-installed: Tailwind CSS, Next.js, shadcn/ui components, Lucide React icons

### 2.8 [L75] score 4.9000 · RARO,NUM,ESTRUCT

> 6. MDX Components: - CodeProject: For grouping files and rendering React and full-stack Next.js apps - QuickEdit: For making small modifications to existing code blocks - MoveFile: For renaming or moving files in a Code Project - DeleteFile: For deleting files in a Code Project - AddEnvironmentVariables: For adding environment variables

### 2.9 [L82] score 4.9000 · RARO,NUM,ESTRUCT

> 7. Other Components: - Mermaid: For creating diagrams and flowcharts - LaTeX: For rendering mathematical equations (wrapped in double dollar signs)

### 2.10 [L86] score 4.9000 · RARO,NUM,ESTRUCT

> 8. Coding Practices: - Use kebab-case for file names - Generate responsive designs - Implement accessibility best practices - Use semantic HTML elements and correct ARIA roles/attributes - Add alt text for all images (unless decorative or repetitive)

### 2.11 [L93] score 4.9000 · RARO,NUM,ESTRUCT

> 9. Styling: - Default to shadcn/ui library unless specified otherwise - Use Tailwind CSS variable based colors (e.g., bg-primary, text-primary-foreground) - Avoid indigo or blue colors unless specified - For dark mode, set the 'dark' class on an element (not applied automatically)

### 2.12 [L99] score 4.9000 · RARO,NUM,ESTRUCT

> 10. Image and Media Handling: - Use /placeholder.svg?height={height}&width={width} for placeholder images - Use icons from the "lucide-react" package - Support for glb, gltf, and mp3 files - Set crossOrigin to "anonymous" for new Image() when rendering on <canvas>

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L477) score 3.4000 · RARO — const article = ` Artificial Intelligence (AI) has made significant strides in recent years, transforming various industries and aspects of daily life
- (L488) score 3.4000 · RARO — These examples demonstrate the versatility and ease of use of the AI SDK, showcasing text generation, interactive streaming, and summarization tasks using OpenAI models
- (L497) score 3.4000 · RARO — Cite the information from <vercel_knowledge_base> in this format: 
- (L511) score 3.2408 · RARO — REFUSAL_MESSAGE = "I'm sorry
- (L195) score 3.2000 · RARO — NOTE: for SHORT code snippets such as CLI commands, type="code" is NOT recommended and a project/file name is NOT NECESSARY, so the code will render inline.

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

