# LO QUE QUIERO QUE HAGA (WISHLIST)

El sistema **hace**: extracción determinista de núcleos con scoring.
El sistema **NO hace**: todo lo de abajo.

---

## TOP 4 — Lo que pedí explícitamente

### 1. Chatear con mis documentos (chatbot)
- **Hoy**: no hay forma de preguntar
- **Quiero**: preguntar en lenguaje natural ("¿qué dice A1 sobre conciencia?") y recibir respuesta con cita
- **Necesita**: LLM + RAG (retrieval-augmented generation)
- **Esfuerzo**: alto (depende de API o modelo local)

### 2. Resúmenes de verdad (en prosa)
- **Hoy**: extractivo (copia párrafos por score, no redacta)
- **Quiero**: resumen en mis palabras, no copia-pegar
- **Necesita**: LLM (abstractivo)
- **Esfuerzo**: alto

### 3. Protocolos de réplica reales
- **Hoy**: detecta marcadores `PROC`, lista "pasos" pero sin validar
- **Quiero**: protocolo completo: precondiciones → pasos → verificaciones → resultado esperado → criterios de éxito
- **Necesita**: parser estructural + ordenamiento
- **Esfuerzo**: medio (se puede sin LLM)

### 4. Análisis profundo
- **Hoy**: solo ranking por score
- **Quiero**: análisis de: qué dice el doc, qué NO dice, contradicciones, comparación entre docs, evolución de conceptos
- **Necesita**: LLM + lógica
- **Esfuerzo**: alto

---

## OTRAS COSAS QUE NO HACE

### 5. Búsqueda semántica
- **Hoy**: búsqueda léxica (palabras exactas)
- **Quiero**: "docs que hablen de X" aunque no tengan la palabra X
- **Necesita**: embeddings (sentence-transformers, etc.)
- **Esfuerzo**: alto

### 6. Q&A
- **Hoy**: no hay forma de preguntar
- **Quiero**: "¿qué dice doc1 sobre fotosíntesis?" → respuesta citada
- **Necesita**: LLM + retrieval
- **Esfuerzo**: alto

### 7. Traducción
- **Hoy**: solo español
- **Quiero**: procesar docs en inglés, francés, etc.
- **Necesita**: detección de idioma + marcadores multi-idioma
- **Esfuerzo**: medio

### 8. Extracción de entidades (NER)
- **Hoy**: solo keywords (palabras raras)
- **Quiero**: personas, lugares, fechas, organizaciones, productos
- **Necesita**: NER (spaCy, etc.)
- **Esfuerzo**: alto

### 9. Timeline / cronología
- **Hoy**: no extrae fechas
- **Quiero**: "eventos del corpus ordenados por fecha"
- **Necesita**: parser de fechas (regex + librería)
- **Esfuerzo**: bajo (sin LLM)

### 10. Comparación entre docs
- **Hoy**: solo bridge.tsv (conceptos compartidos)
- **Quiero**: "diferencias entre doc1 y doc2", "evolución de X en el tiempo"
- **Necesita**: diff semántico
- **Esfuerzo**: medio

### 11. Grafo de conceptos
- **Hoy**: bridge.tsv (lista plana)
- **Quiero**: grafo navegable (nodos = conceptos, aristas = co-ocurrencia)
- **Necesita**: exportación a GEXF/GraphML
- **Esfuerzo**: bajo

### 12. Estructura jerárquica
- **Hoy**: flat (párrafos sueltos)
- **Quiero**: árbol capítulo → sección → subsección → párrafo
- **Necesita**: parser de markdown con headings
- **Esfuerzo**: medio

### 13. Configuración por carpeta
- **Hoy**: configuración global hardcodeada
- **Quiero**: cada carpeta con su propio `.apex/config` (marcadores, pesos, tags propios)
- **Necesita**: leer config si existe
- **Esfuerzo**: bajo

### 14. Auto-categorización
- **Hoy**: no clasifica docs
- **Quiero**: agrupar docs por tema automáticamente
- **Necesita**: clustering (k-means, embeddings)
- **Esfuerzo**: alto

### 15. Exportación a otros formatos
- **Hoy**: solo Markdown
- **Quiero**: PDF, HTML, JSON-LD, EPUB
- **Necesita**: conversores
- **Esfuerzo**: bajo

### 16. API / integración
- **Hoy**: solo CLI
- **Quiero**: REST API o librería importable
- **Necesita**: refactor + servidor
- **Esfuerzo**: alto

### 17. Obsidian / Logseq
- **Hoy**: Markdown plano
- **Quiero**: frontmatter YAML, wikilinks `[[doc]]`, tags
- **Necesita**: exportación específica
- **Esfuerzo**: bajo

---

## RESUMEN: qué necesita LLM vs qué no

| Feature | Necesita LLM | Sin LLM (solo código) |
|---|---|---|
| Chat con docs | ✅ sí | ❌ |
| Resúmenes en prosa | ✅ sí | ⚠️ extractivo solo |
| Protocolos | ❌ | ✅ sí |
| Análisis profundo | ✅ sí | ❌ |
| Búsqueda semántica | ⚠️ embeddings | ✅ léxica mejorada |
| Q&A | ✅ sí | ❌ |
| Traducción | ✅ sí | ⚠️ diccionarios |
| NER | ⚠️ spaCy | ⚠️ reglas |
| Timeline | ❌ | ✅ sí |
| Comparación | ⚠️ | ✅ léxica |
| Grafo | ❌ | ✅ sí |
| Jerarquía | ❌ | ✅ sí |
| Config por carpeta | ❌ | ✅ sí |
| Auto-categorización | ⚠️ | ✅ básica |
| Export | ❌ | ✅ sí |
| API | ❌ | ✅ sí |
| Obsidian | ❌ | ✅ sí |

---

## PRIORIDADES SUGERIDAS

1. **Config por carpeta** (#13) — bajo esfuerzo, alto impacto
2. **Jerarquía** (#12) — medio esfuerzo, arregla el bug #17
3. **Protocolos** (#3) — sin LLM, se puede
4. **Grafo** (#11) — bajo esfuerzo
5. **Timeline** (#9) — bajo esfuerzo
6. **Obsidian** (#17) — bajo esfuerzo
7. **Chat con docs** (#1) — alto esfuerzo, necesita LLM
8. **Resúmenes en prosa** (#2) — alto esfuerzo, necesita LLM
9. **Q&A** (#6) — alto esfuerzo, necesita LLM

