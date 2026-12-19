# PENDIENTES - Lo que no sirve o falta convertir

## BUGS DE CORRECCION

### 1. flat.awk en gawk 5.4.2
- Sintoma: invalid range endpoint /[\300-\377]/
- Estado: parcheado con loop sprintf (linea ~196)
- Pendiente: textos con emojis, arabe, cirilico se pierden
- Convertir: mapa UTF-8 mas amplio o preservar UTF-8 y solo minusculas

### 2. Deteccion de citas (mcit)
- Sintoma: index(txt, "\"") daba falso positivo masivo
- Estado: parcheado, solo detecta << >> y (autor, 2024)
- Pendiente: no detecta comillas rectas ni tipograficas si sobreviven
- Convertir: regex equilibrado para "..." con >=15 chars dentro

### 3. bridge.tsv con 1 solo documento
- Sintoma: vacio por diseno (requiere df>=2)
- Estado: OK, esperado
- Convertir: fallback con "candidatos a puente" (df=1, idf alto)

### 4. Deteccion de titulos (is_header)
- Sintoma: solo detecta #, 1., [A-Z]{8,}
- Pendiente: no detecta setext (===) ni "Capitulo N:"
- Convertir: agregar regex para setext y "Seccion N:"

### 5. APEX_MIN_SCORE y global_nucleos.tsv
- Sintoma: con MIN_SCORE=3.0, evidencia bajo a 4 pero global_nucleos tenia 5
- Estado: revisar
- Convertir: invalidar global_nucleos.tsv si el filtro cambia

## LIMITACIONES SEMANTICAS

### 6. Solo espanol
- Sintoma: DEF/PROC/CAUSA/COND son marcadores en espanol
- Pendiente: corpus en ingles puntua mal
- Convertir: marcadores bilingues o deteccion de idioma

### 7. Sin deteccion de contexto
- Sintoma: un texto con "es" o "porque" puntua aunque no sea definicion
- Convertir: exigir proximidad entre marcador y sujeto

### 8. Sin stemming
- Sintoma: "fotosintesis" y "sintesis fotosintetica" no se agrupan
- Convertir: stemmer ligero en espanol (sufijos -cion/-sion/-miento)

## FUNCIONALIDAD NO IMPLEMENTADA

### 9. llm (comando opcional)
- Estado: falla con key falsa (correcto), no probado con real
- Convertir: probar con OpenAI/Groq/Ollama, documentar

### 10. Sin busqueda ni filtros
- Pendiente: no hay comando search ni query
- Convertir: apex_corpus.sh search --root . --tag PROC --min-score 4

### 11. Sin exportacion consolidada
- Pendiente: hay 1 reporte por doc, no un libro unico
- Convertir: apex_corpus.sh compile --root . -> corpus_completo.md

### 12. Sin Obsidian/Logseq
- Pendiente: reportes son Markdown plano
- Convertir: frontmatter YAML + wikilinks [[doc]]

## COSAS MENORES

### 13. Version en headers
- Estado: parcheado a 2.2.1

### 14. cleanup() no borra .apex/tmp/map.prev
- Convertir: agregar rm en cleanup

### 15. verify no valida bridge.tsv
- Convertir: check de consistencia bridge.tsv vs df.tsv

### 16. bench mide RSS total, no por proceso
- Convertir: opcionalmente medir por gawk/sort

## PLAN DE CONVERSION POR PRIORIDAD

1. Semantica bilingue (6, 7) - maximo impacto
2. Search/filtros (10) - usabilidad diaria
3. Compile a Markdown unico (11) - output para leer/compartir
4. Setext + titulos avanzados (4) - precision estructural
5. Stemming espanol (8) - mejor dedup y bridge
6. Obsidian integration (12) - si vives en vault
7. Validaciones de consistencia (5, 15) - confianza
8. LLM real (9) - solo si decides pagar/Ollama

## ESTADO GENERAL

| Categoria | Estado |
|-----------|--------|
| Pipeline local | OK, VERIFY: OK |
| Extraccion nucleos | OK, 5/5 correctos |
| Clasificacion semantica | OK en doc1 |
| Incremental cache SHA-256 | OK |
| Filtros | OK |
| bridge.tsv con >=2 docs | No probado |
| Corpus no-espanol | Sin soporte |
| Search/compile/Obsidian | Sin implementar |
| LLM con key real | No probado |

Ver README.md para instrucciones.

### 21. Configuracion por carpeta (WISHLIST)
- Hoy: pesos y marcadores hardcodeados en score.awk (globales para todos los docs)
- Quiero: cada carpeta con su propio .apex/config (marcadores, pesos, tags, min_score propios)
- Ejemplo: docs_infra con marcadores tecnicos; docs_cerebral con marcadores filosoficos
- Convertir: score.awk lee .apex/config si existe y aplica override
- Impacto: alto, cada corpus con su propia logica
- Esfuerzo: medio (parser de config simple + override en score.awk)

### 21. Configuracion por carpeta
- Hoy: pesos y marcadores hardcodeados en score.awk (globales)
- Quiero: cada carpeta con su propio .apex/config (marcadores, pesos, tags propios)
- Convertir: score.awk lee .apex/config si existe y aplica override
- Impacto: alto, cada corpus con su propia logica
- Esfuerzo: medio
