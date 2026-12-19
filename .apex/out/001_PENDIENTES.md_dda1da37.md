# PENDIENTES.md

- Unidades analizadas: 28
- Bytes: 4331 · SHA256: `073f31d0db60929f93bf603409b9cb7482a88833a6f7f9400bb7b4e55a71d2a8`
- Score maximo: 8.5000 · PROC=3 COND=6 MED=1 CAUSA=1

## 1. Sintesis extractiva

- (L39) ### 7
- (L106) ### 21
- (L114) ### 21
- (L76) ### 16
- (L11) ### 2

## 2. Nucleos rankeados

### 2.1 [L39] score 8.5000 · RARO,DEF,CAUSA,NUM,ESTRUCT

> ### 7. Sin deteccion de contexto - Sintoma: un texto con "es" o "porque" puntua aunque no sea definicion - Convertir: exigir proximidad entre marcador y sujeto

### 2.2 [L106] score 7.7000 · RARO,PROC,COND,NUM,ESTRUCT

> ### 21. Configuracion por carpeta (WISHLIST) - Hoy: pesos y marcadores hardcodeados en score.awk (globales para todos los docs) - Quiero: cada carpeta con su propio .apex/config (marcadores, pesos, tags, min_score propios) - Ejemplo: docs_infra con marcadores tecnicos; docs_cerebral con marcadores filosoficos - Convertir: score.awk lee .apex/config si existe y aplica override - Impacto: alto, cada corpus con su propia logica - Esfuerzo: medio (parser de config simple + override en score.awk)

### 2.3 [L114] score 7.7000 · RARO,PROC,COND,NUM,ESTRUCT

> ### 21. Configuracion por carpeta - Hoy: pesos y marcadores hardcodeados en score.awk (globales) - Quiero: cada carpeta con su propio .apex/config (marcadores, pesos, tags propios) - Convertir: score.awk lee .apex/config si existe y aplica override - Impacto: alto, cada corpus con su propia logica - Esfuerzo: medio

### 2.4 [L76] score 7.4000 · RARO,PROC,MED,NUM,ESTRUCT

> ### 16. bench mide RSS total, no por proceso - Convertir: opcionalmente medir por gawk/sort

### 2.5 [L11] score 6.8500 · RARO,COND,NUM,ESTRUCT,CITA

> ### 2. Deteccion de citas (mcit) - Sintoma: index(txt, "\"") daba falso positivo masivo - Estado: parcheado, solo detecta << >> y (autor, 2024) - Pendiente: no detecta comillas rectas ni tipograficas si sobreviven - Convertir: regex equilibrado para "..." con >=15 chars dentro

### 2.6 [L34] score 6.8000 · RARO,DEF,NUM,ESTRUCT

> ### 6. Solo espanol - Sintoma: DEF/PROC/CAUSA/COND son marcadores en espanol - Pendiente: corpus en ingles puntua mal - Convertir: marcadores bilingues o deteccion de idioma

### 2.7 [L61] score 6.8000 · RARO,DEF,NUM,ESTRUCT

> ### 12. Sin Obsidian/Logseq - Pendiente: reportes son Markdown plano - Convertir: frontmatter YAML + wikilinks [[doc]]

### 2.8 [L17] score 6.0000 · RARO,COND,NUM,ESTRUCT

> ### 3. bridge.tsv con 1 solo documento - Sintoma: vacio por diseno (requiere df>=2) - Estado: OK, esperado - Convertir: fallback con "candidatos a puente" (df=1, idf alto)

### 2.9 [L27] score 6.0000 · RARO,COND,NUM,ESTRUCT

> ### 5. APEX_MIN_SCORE y global_nucleos.tsv - Sintoma: con MIN_SCORE=3.0, evidencia bajo a 4 pero global_nucleos tenia 5 - Estado: revisar - Convertir: invalidar global_nucleos.tsv si el filtro cambia

### 2.10 [L81] score 6.0000 · RARO,COND,NUM,ESTRUCT

> 1. Semantica bilingue (6, 7) - maximo impacto 2. Search/filtros (10) - usabilidad diaria 3. Compile a Markdown unico (11) - output para leer/compartir 4. Setext + titulos avanzados (4) - precision estructural 5. Stemming espanol (8) - mejor dedup y bridge 6. Obsidian integration (12) - si vives en vault 7. Validaciones de consistencia (5, 15) - confianza 8. LLM real (9) - solo si decides pagar/Ollama

### 2.11 [L5] score 5.4000 · RARO,NUM,ESTRUCT

> ### 1. flat.awk en gawk 5.4.2 - Sintoma: invalid range endpoint /[\300-\377]/ - Estado: parcheado con loop sprintf (linea ~196) - Pendiente: textos con emojis, arabe, cirilico se pierden - Convertir: mapa UTF-8 mas amplio o preservar UTF-8 y solo minusculas

### 2.12 [L22] score 4.9000 · RARO,NUM,ESTRUCT

> ### 4. Deteccion de titulos (is_header) - Sintoma: solo detecta #, 1., [A-Z]{8,} - Pendiente: no detecta setext (===) ni "Capitulo N:" - Convertir: agregar regex para setext y "Seccion N:"

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L104) score 0.8209 · RARO — Ver README.md para instrucciones.

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L76] ### 16. bench mide RSS total, no por proceso - Convertir: opcionalmente medir por gawk/sort
2. [L106] ### 21. Configuracion por carpeta (WISHLIST) - Hoy: pesos y marcadores hardcodeados en score.awk (globales para todos los docs) - Quiero: cada carpeta con su propio .apex/config (marcadores, pesos, tags, min_score propios) - Ejemplo: docs_infra con marcadores tecnicos; docs_cerebral con marcadores filosoficos - Convertir: score.awk lee .apex/config si existe y aplica override - Impacto: alto, cada corpus con su propia logica - Esfuerzo: medio (parser de config simple + override en score.awk)
3. [L114] ### 21. Configuracion por carpeta - Hoy: pesos y marcadores hardcodeados en score.awk (globales) - Quiero: cada carpeta con su propio .apex/config (marcadores, pesos, tags propios) - Convertir: score.awk lee .apex/config si existe y aplica override - Impacto: alto, cada corpus con su propia logica - Esfuerzo: medio

### 4.1 Precondiciones

- [L11] ### 2. Deteccion de citas (mcit) - Sintoma: index(txt, "\"") daba falso positivo masivo - Estado: parcheado, solo detecta << >> y (autor, 2024) - Pendiente: no detecta comillas rectas ni tipograficas si sobreviven - Convertir: regex equilibrado para "..." con >=15 chars dentro
- [L17] ### 3. bridge.tsv con 1 solo documento - Sintoma: vacio por diseno (requiere df>=2) - Estado: OK, esperado - Convertir: fallback con "candidatos a puente" (df=1, idf alto)
- [L27] ### 5. APEX_MIN_SCORE y global_nucleos.tsv - Sintoma: con MIN_SCORE=3.0, evidencia bajo a 4 pero global_nucleos tenia 5 - Estado: revisar - Convertir: invalidar global_nucleos.tsv si el filtro cambia
- [L81] 1. Semantica bilingue (6, 7) - maximo impacto 2. Search/filtros (10) - usabilidad diaria 3. Compile a Markdown unico (11) - output para leer/compartir 4. Setext + titulos avanzados (4) - precision estructural 5. Stemming espanol (8) - mejor dedup y bridge 6. Obsidian integration (12) - si vives en vault 7. Validaciones de consistencia (5, 15) - confianza 8. LLM real (9) - solo si decides pagar/Ollama
- [L106] ### 21. Configuracion por carpeta (WISHLIST) - Hoy: pesos y marcadores hardcodeados en score.awk (globales para todos los docs) - Quiero: cada carpeta con su propio .apex/config (marcadores, pesos, tags, min_score propios) - Ejemplo: docs_infra con marcadores tecnicos; docs_cerebral con marcadores filosoficos - Convertir: score.awk lee .apex/config si existe y aplica override - Impacto: alto, cada corpus con su propia logica - Esfuerzo: medio (parser de config simple + override en score.awk)
- [L114] ### 21. Configuracion por carpeta - Hoy: pesos y marcadores hardcodeados en score.awk (globales) - Quiero: cada carpeta con su propio .apex/config (marcadores, pesos, tags propios) - Convertir: score.awk lee .apex/config si existe y aplica override - Impacto: alto, cada corpus con su propia logica - Esfuerzo: medio

### 4.2 Comprobaciones

- [L76] ### 16. bench mide RSS total, no por proceso - Convertir: opcionalmente medir por gawk/sort

### 4.3 Por que ocurre

- [L39] ### 7. Sin deteccion de contexto - Sintoma: un texto con "es" o "porque" puntua aunque no sea definicion - Convertir: exigir proximidad entre marcador y sujeto

## 5. Vacios declarados

- Ningun vacio critico detectado por marcadores.

