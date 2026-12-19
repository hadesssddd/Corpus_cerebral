# QUIERO_QUE_HAGA.md

- Unidades analizadas: 25
- Bytes: 5051 · SHA256: `b0a9d6519588640061fc6295abf58685648a457969fce7f1375ee40157fac19e`
- Score maximo: 7.5000 · PROC=1 COND=20 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L22) ### 3
- (L10) ### 1
- (L16) ### 2
- (L144) 1
- (L28) ### 4

## 2. Nucleos rankeados

### 2.1 [L22] score 7.5000 · RARO,PROC,COND,NUM,ESTRUCT

> ### 3. Protocolos de réplica reales - **Hoy**: detecta marcadores `PROC`, lista "pasos" pero sin validar - **Quiero**: protocolo completo: precondiciones → pasos → verificaciones → resultado esperado → criterios de éxito - **Necesita**: parser estructural + ordenamiento - **Esfuerzo**: medio (se puede sin LLM)

### 2.2 [L10] score 6.5000 · RARO,COND,NUM,ESTRUCT

> ### 1. Chatear con mis documentos (chatbot) - **Hoy**: no hay forma de preguntar - **Quiero**: preguntar en lenguaje natural ("¿qué dice A1 sobre conciencia?") y recibir respuesta con cita - **Necesita**: LLM + RAG (retrieval-augmented generation) - **Esfuerzo**: alto (depende de API o modelo local)

### 2.3 [L16] score 6.5000 · RARO,COND,NUM,ESTRUCT

> ### 2. Resúmenes de verdad (en prosa) - **Hoy**: extractivo (copia párrafos por score, no redacta) - **Quiero**: resumen en mis palabras, no copia-pegar - **Necesita**: LLM (abstractivo) - **Esfuerzo**: alto

### 2.4 [L144] score 6.2000 · RARO,COND,NUM,ESTRUCT

> 1. **Config por carpeta** (#13) — bajo esfuerzo, alto impacto 2. **Jerarquía** (#12) — medio esfuerzo, arregla el bug #17 3. **Protocolos** (#3) — sin LLM, se puede 4. **Grafo** (#11) — bajo esfuerzo 5. **Timeline** (#9) — bajo esfuerzo 6. **Obsidian** (#17) — bajo esfuerzo 7. **Chat con docs** (#1) — alto esfuerzo, necesita LLM 8. **Resúmenes en prosa** (#2) — alto esfuerzo, necesita LLM 9. **Q&A** (#6) — alto esfuerzo, necesita LLM

### 2.5 [L28] score 6.0000 · RARO,COND,NUM,ESTRUCT

> ### 4. Análisis profundo - **Hoy**: solo ranking por score - **Quiero**: análisis de: qué dice el doc, qué NO dice, contradicciones, comparación entre docs, evolución de conceptos - **Necesita**: LLM + lógica - **Esfuerzo**: alto

### 2.6 [L38] score 6.0000 · RARO,COND,NUM,ESTRUCT

> ### 5. Búsqueda semántica - **Hoy**: búsqueda léxica (palabras exactas) - **Quiero**: "docs que hablen de X" aunque no tengan la palabra X - **Necesita**: embeddings (sentence-transformers, etc.) - **Esfuerzo**: alto

### 2.7 [L44] score 6.0000 · RARO,COND,NUM,ESTRUCT

> ### 6. Q&A - **Hoy**: no hay forma de preguntar - **Quiero**: "¿qué dice doc1 sobre fotosíntesis?" → respuesta citada - **Necesita**: LLM + retrieval - **Esfuerzo**: alto

### 2.8 [L50] score 6.0000 · RARO,COND,NUM,ESTRUCT

> ### 7. Traducción - **Hoy**: solo español - **Quiero**: procesar docs en inglés, francés, etc. - **Necesita**: detección de idioma + marcadores multi-idioma - **Esfuerzo**: medio

### 2.9 [L56] score 6.0000 · RARO,COND,NUM,ESTRUCT

> ### 8. Extracción de entidades (NER) - **Hoy**: solo keywords (palabras raras) - **Quiero**: personas, lugares, fechas, organizaciones, productos - **Necesita**: NER (spaCy, etc.) - **Esfuerzo**: alto

### 2.10 [L62] score 6.0000 · RARO,COND,NUM,ESTRUCT

> ### 9. Timeline / cronología - **Hoy**: no extrae fechas - **Quiero**: "eventos del corpus ordenados por fecha" - **Necesita**: parser de fechas (regex + librería) - **Esfuerzo**: bajo (sin LLM)

### 2.11 [L68] score 6.0000 · RARO,COND,NUM,ESTRUCT

> ### 10. Comparación entre docs - **Hoy**: solo bridge.tsv (conceptos compartidos) - **Quiero**: "diferencias entre doc1 y doc2", "evolución de X en el tiempo" - **Necesita**: diff semántico - **Esfuerzo**: medio

### 2.12 [L74] score 6.0000 · RARO,COND,NUM,ESTRUCT

> ### 11. Grafo de conceptos - **Hoy**: bridge.tsv (lista plana) - **Quiero**: grafo navegable (nodos = conceptos, aristas = co-ocurrencia) - **Necesita**: exportación a GEXF/GraphML - **Esfuerzo**: bajo

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L120) score 4.3000 · RARO,COND — | Feature | Necesita LLM | Sin LLM (solo código) | |---|---|---| | Chat con docs | ✅ sí | ❌ | | Resúmenes en prosa | ✅ sí | ⚠️ extractivo solo | | Protocolos | ❌ | ✅ sí | | Análisis profundo | ✅ sí | ❌ | | Búsqueda
- (L3) score 3.7000 · RARO — El sistema **hace**: extracción determinista de núcleos con scoring

## 4. Protocolo de replica

El material no contiene una secuencia procedimental suficiente (unidades PROC=1). No se sintetizan pasos ausentes.

### 4.1 Precondiciones

- [L10] ### 1. Chatear con mis documentos (chatbot) - **Hoy**: no hay forma de preguntar - **Quiero**: preguntar en lenguaje natural ("¿qué dice A1 sobre conciencia?") y recibir respuesta con cita - **Necesita**: LLM + RAG (retrieval-augmented generation) - **Esfuerzo**: alto (depende de API o modelo local)
- [L16] ### 2. Resúmenes de verdad (en prosa) - **Hoy**: extractivo (copia párrafos por score, no redacta) - **Quiero**: resumen en mis palabras, no copia-pegar - **Necesita**: LLM (abstractivo) - **Esfuerzo**: alto
- [L22] ### 3. Protocolos de réplica reales - **Hoy**: detecta marcadores `PROC`, lista "pasos" pero sin validar - **Quiero**: protocolo completo: precondiciones → pasos → verificaciones → resultado esperado → criterios de éxito - **Necesita**: parser estructural + ordenamiento - **Esfuerzo**: medio (se puede sin LLM)
- [L28] ### 4. Análisis profundo - **Hoy**: solo ranking por score - **Quiero**: análisis de: qué dice el doc, qué NO dice, contradicciones, comparación entre docs, evolución de conceptos - **Necesita**: LLM + lógica - **Esfuerzo**: alto
- [L38] ### 5. Búsqueda semántica - **Hoy**: búsqueda léxica (palabras exactas) - **Quiero**: "docs que hablen de X" aunque no tengan la palabra X - **Necesita**: embeddings (sentence-transformers, etc.) - **Esfuerzo**: alto
- [L44] ### 6. Q&A - **Hoy**: no hay forma de preguntar - **Quiero**: "¿qué dice doc1 sobre fotosíntesis?" → respuesta citada - **Necesita**: LLM + retrieval - **Esfuerzo**: alto
- [L50] ### 7. Traducción - **Hoy**: solo español - **Quiero**: procesar docs en inglés, francés, etc. - **Necesita**: detección de idioma + marcadores multi-idioma - **Esfuerzo**: medio
- [L56] ### 8. Extracción de entidades (NER) - **Hoy**: solo keywords (palabras raras) - **Quiero**: personas, lugares, fechas, organizaciones, productos - **Necesita**: NER (spaCy, etc.) - **Esfuerzo**: alto

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

El texto no expone relaciones causales explicitas.

## 5. Vacios declarados

- Sin secuencia replicable completa.
- Sin mecanismo causal declarado.
- Sin criterios de medicion.

