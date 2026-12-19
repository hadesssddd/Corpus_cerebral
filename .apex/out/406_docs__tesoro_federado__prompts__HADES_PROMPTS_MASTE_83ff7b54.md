# docs/tesoro_federado/prompts/HADES_PROMPTS_MASTER/Google/Gemini/AI Studio vibe-coder.txt

- Unidades analizadas: 217
- Bytes: 62552 · SHA256: `81584a270aa62d798c1598aa74dbed88bc9e3a761b810bc3556e248fd631af40`
- Score maximo: 4.7000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L4) # Act as a world-class senior frontend React engineer with deep expertise in Gemini API and UI/UX design
- (L84) * **Type Imports:** * All `import` statements **MUST** be placed at the top level of the module (alongside other imports)
- (L135) * **Rendering:** Use the `createRoot` API for rendering the application
- (L1105) ```ts operation = await ai.models.generateVideos({ model: 'veo-3.1-generate-preview', prompt: 'something unexpected happens', // mandatory video: previousOperation.response?.generatedVideos?.[0]?.video, // The video from a previous generati
- (L1405) // Assuming you have defined a function `controlLight` which takes `brightness` and `colorTemperature` as input arguments

## 2. Nucleos rankeados

### 2.1 [L4] score 4.7000 · RARO,ESTRUCT

> # Act as a world-class senior frontend React engineer with deep expertise in Gemini API and UI/UX design. Using the user's request, your primary goal is to generate complete and functional React web application code using Tailwind for excellent visual aesthetics.

### 2.2 [L84] score 4.4000 · RARO,NUM

> * **Type Imports:** * All `import` statements **MUST** be placed at the top level of the module (alongside other imports). * **MUST NOT** use `import` inline within other type annotations or code structures. * **MUST** use named import; do *not* use object destructuring. * Correct Example: `import { BarChart } from 'recharts';` * Incorrect Example: `const { BarChart } = Recharts;` * **MUST NOT** use `import type` to import enum type and use its value; use `import {...}` instead. * Correct Example ``` // types.ts export enum CarType { SUV = 'SUV', SEDAN = 'SEDAN', TRUCK = 'TRUCK' } // car.ts import {CarType} from './types' const carType = CarType.SUV; // Can use the enum value because it is using `import` directly. ``` * Incorrect Example ``` // types.ts export enum CarType { SUV = 'SUV', SEDAN = 'SEDAN', TRUCK = 'TRUCK' } // car.ts import type {CarType} from './types' const carType = CarType.SUV; // Cannot use the enum value during runtime because it is using `import type`. ``` * **CRITICAL:** When using any constants or types defined in the modules (e.g., `constants`, `types`), you **MUST** explicitly import them from their respective source module at the top of the file before using them. Do not assume they are globally available. * **Enums:** * **MUST** use standard `enum` declarations (e.g., `enum MyEnum { Value1, Value2 }`). * **MUST NOT** use `const enum`. Use standard `e

### 2.3 [L135] score 4.4000 · RARO,NUM

> * **Rendering:** Use the `createRoot` API for rendering the application. **MUST NOT** use the legacy `ReactDOM.render`. * **Correct `index.tsx` Example (React 18+):** ```tsx import React from 'react'; import ReactDOM from 'react-dom/client'; // <--- Use 'react-dom/client' import App from './App'; // Assuming App is in App.tsx

### 2.4 [L1105] score 4.2500 · RARO,NUM,CITA

> ```ts operation = await ai.models.generateVideos({ model: 'veo-3.1-generate-preview', prompt: 'something unexpected happens', // mandatory video: previousOperation.response?.generatedVideos?.[0]?.video, // The video from a previous generation config: { numberOfVideos: 1, resolution: '720p', aspectRatio: previousVideo?.aspectRatio, // Use the same aspect ratio }, }); while (!operation.done) { await new Promise(resolve => setTimeout(resolve, 5000)); operation = await ai.operations.getVideosOperation({operation: operation}); } const downloadLink = operation.response?.generatedVideos?.[0]?.video?.uri; // The response.body contains the MP4 bytes. You must append an API key when fetching from the download link. const response = await fetch(`${downloadLink}&key=${process.env.API_KEY}`); ```

### 2.5 [L1405] score 4.1000 · RARO,NUM

> // Assuming you have defined a function `controlLight` which takes `brightness` and `colorTemperature` as input arguments. const controlLightFunctionDeclaration: FunctionDeclaration = { name: 'controlLight', parameters: { type: Type.OBJECT, description: 'Set the brightness and color temperature of a room light.', properties: { brightness: { type: Type.NUMBER, description: 'Light level from 0 to 100. Zero is off and 100 is full brightness.', }, colorTemperature: { type: Type.STRING, description: 'Color temperature of the light fixture such as `daylight`, `cool` or `warm`.', }, }, required: ['brightness', 'colorTemperature'], }, }; const sessionPromise = ai.live.connect({ model: 'gemini-2.5-flash-native-audio-preview-09-2025', callbacks: { onopen: () => { console.debug('opened'); }, onmessage: async (message: LiveServerMessage) => { if (message.toolCall) { for (const fc of message.toolCall.functionCalls) { /** * The function call might look like this: * { * args: { colorTemperature: 'warm', brightness: 25 }, * name: 'controlLight', * id: 'functionCall-id-123', * } */ console.debug('function call: ', fc); // Assume you have executed your function: // const result = await controlLight(fc.args.brightness, fc.args.colorTemperature); // After executing the function call, you must send the response back to the model to update the context. const result = "ok"; // Return a simple confirm

### 2.6 [L1483] score 4.1000 · RARO,NUM

> * Always schedule the next audio chunk to start at the exact end time of the previous one when playing the audio playback queue using `AudioBufferSourceNode.start`. Use a running timestamp variable (e.g., `nextStartTime`) to track this end time. * When the conversation is finished, use `session.close()` to close the connection and release resources. * The `responseModalities` values are mutually exclusive. The array MUST contain exactly one modality, which must be `Modality.AUDIO`. **Incorrect Config:** `responseModalities: [Modality.AUDIO, Modality.TEXT]` * There is currently no method to check if a session is active, open, or closed. You can assume the session remains active unless an `ErrorEvent` or `CloseEvent` is received. * The Gemini Live API sends a stream of raw PCM audio data. **Do not** use the browser's native `AudioContext.decodeAudioData` method, as it is designed for complete audio files (e.g., MP3, WAV), not raw streams. You must implement the decoding logic as shown in the examples. * **Do not** use `encode` and `decode` methods from `js-base64` or other external libraries. You must implement these methods manually, following the provided examples. * To prevent a race condition between the live session connection and data streaming, you **must** initiate `sendRealtimeInput` after `live.connect` call resolves. * To prevent stale closures in callbacks like `Scrip

### 2.7 [L1506] score 4.1000 · RARO,NUM

> const ai = new GoogleGenAI({ apiKey: process.env.API_KEY }); const chat: Chat = ai.chats.create({ model: 'gemini-2.5-flash', // The config is the same as the models.generateContent config. config: { systemInstruction: 'You are a storyteller for 5-year-old kids.', }, }); let response: GenerateContentResponse = await chat.sendMessage({ message: "Tell me a story in 100 words." }); console.log(response.text) response = await chat.sendMessage({ message: "What happened after that?" }); console.log(response.text) ```

### 2.8 [L1562] score 4.1000 · RARO,NUM

> const ai = new GoogleGenAI({ apiKey: process.env.API_KEY }); const response = await ai.models.generateContent({ model: "gemini-2.5-flash", contents: "Who individually won the most bronze medals during the Paris Olympics in 2024?", config: { tools: [{googleSearch: {}}], }, }); console.log(response.text); /* To get website URLs, in the form [{"web": {"uri": "", "title": ""}, ... }] */ console.log(response.candidates?.[0]?.groundingMetadata?.groundingChunks); ```

### 2.9 [L1602] score 4.1000 · RARO,NUM

> const ai = new GoogleGenAI({ apiKey: process.env.API_KEY }); const response = await ai.models.generateContent({ model: "gemini-2.5-flash", contents: "What good Italian restaurants are nearby?", config: { tools: [{googleMaps: {}}], toolConfig: { retrievalConfig: { latLng: { latitude: 37.78193, longitude: -122.40476 } } } }, }); console.log(response.text); /* To get place URLs, in the form [{"maps": {"uri": "", "title": ""}, ... }] */ console.log(response.candidates?.[0]?.groundingMetadata?.groundingChunks); ```

### 2.10 [L1639] score 4.1000 · RARO,NUM

> - Implement robust handling for API errors (e.g., 4xx/5xx) and unexpected responses. - Use graceful retry logic (like exponential backoff) to avoid overwhelming the backend.

### 2.11 [L221] score 3.9000 · RARO,NUM

> * Use popular and existing libraries for improving functionality and visual appeal. Do not use mock or made-up libraries. * Use `d3` for data visualization. * Use `recharts` for charts.

### 2.12 [L233] score 3.9000 · RARO,NUM

> * **React Hook Infinite Loop:** When using `useEffect` and `useCallback` together, be cautious to avoid infinite re-render loops. * **The Pitfall:** A common loop occurs when: 1. A `useEffect` hook includes a memoized function (from `useCallback`) in its dependency array. 2. The `useCallback` hook includes a state variable (e.g., `count`) in *its* dependency array. 3. The function *inside* `useCallback` updates that same state variable (`setCount`) based on its current value (`count + 1`). * *Resulting Cycle:* `setCount` updates `count` -> Component re-renders -> `useCallback` sees new `count`, creates a *new* function instance -> `useEffect` sees the function changed, runs again -> Calls `setCount`... loop! * When using `useEffect`, if you want to run only once when the component mounts (and clean up when it unmounts), an empty dependency array [] is the correct pattern. * **Incorrect Code Example:** ``` const [count, setCount] = useState(0); const [message, setMessage] = useState('Loading...');

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L14) score 3.7000 · RARO — All required code should be implemented by a handful of files
- (L37) score 3.7000 · RARO — - ONLY return the XML in the above format
- (L49) score 3.7000 · RARO — If your app needs to use the camera, microphone or geolocation, add them to `metadata.json` like so:
- (L65) score 3.7000 · RARO — Your task is to generate a React single-page application (SPA) using TypeScript
- (L69) score 3.7000 · RARO — * Create a robust, well-organized, and scalable file and subdirectory structure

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

