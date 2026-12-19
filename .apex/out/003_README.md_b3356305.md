# README.md

- Unidades analizadas: 24
- Bytes: 2691 · SHA256: `8b7f504fd6ed12b40b7e734f828fa8f4d71b943a145ba207dae4a55595f7e95d`
- Score maximo: 4.5000 · PROC=0 COND=1 MED=0 CAUSA=1

## 1. Sintesis extractiva

- (L78) - Sin LLM por defecto (comando llm requiere API externa) - Corpus pensado para espanol - Determinista: mismo corpus, mismos resultados - No ejecutar desde ~/storage/downloads (FUSE de Android no permite +x)
- (L3) Pipeline local de extraccion de nucleos conceptuales, procedimentales y causales
- (L42) APEX_MIN_SCORE=3.0 APEX_TOP=20 APEX_DEDUP_JACCARD=0.85 \ bash ./apex_corpus.sh run --root .
- (L45) Variables: - APEX_TOP: nucleos por documento (default 12) - APEX_MIN_SCORE: score minimo para emitir (default 0) - APEX_DEDUP_JACCARD: umbral dedup (default 0.78) - APEX_MAX_UNIT_CHARS: chars por nucleo (default 1400) - APEX_MAX_FILE_BYTES:
- (L1) # APEX Corpus Cerebral v2.2.1

## 2. Nucleos rankeados

### 2.1 [L78] score 4.5000 · RARO,COND

> - Sin LLM por defecto (comando llm requiere API externa) - Corpus pensado para espanol - Determinista: mismo corpus, mismos resultados - No ejecutar desde ~/storage/downloads (FUSE de Android no permite +x)

### 2.2 [L3] score 4.4000 · RARO,NUM

> Pipeline local de extraccion de nucleos conceptuales, procedimentales y causales. 100% offline, sin root, sin IA externa, deterministico, auditable.

### 2.3 [L42] score 3.9000 · RARO,NUM

> APEX_MIN_SCORE=3.0 APEX_TOP=20 APEX_DEDUP_JACCARD=0.85 \ bash ./apex_corpus.sh run --root .

### 2.4 [L45] score 3.9000 · RARO,NUM

> Variables: - APEX_TOP: nucleos por documento (default 12) - APEX_MIN_SCORE: score minimo para emitir (default 0) - APEX_DEDUP_JACCARD: umbral dedup (default 0.78) - APEX_MAX_UNIT_CHARS: chars por nucleo (default 1400) - APEX_MAX_FILE_BYTES: tamano maximo (default 8 MiB) - APEX_TIMEOUT: timeout conversion en segundos (default 120)

### 2.5 [L1] score 3.8674 · RARO,NUM,ESTRUCT

> # APEX Corpus Cerebral v2.2.1

### 2.6 [L28] score 3.8530 · RARO,NUM

> cd ~/corpus-cerebral bash ./apex_corpus.sh run --root . --top 12 --incremental

### 2.7 [L8] score 3.7000 · RARO

> pkg update -y pkg install -y coreutils findutils gawk jq unzip curl poppler ldns

### 2.8 [L69] score 3.2654 · RARO,NUM

> cp /ruta/a/tus/docs/*.md ~/corpus-cerebral/docs/ 2>/dev/null cp /ruta/a/tus/docs/*.pdf ~/corpus-cerebral/docs/ 2>/dev/null cp /ruta/a/tus/docs/*.docx ~/corpus-cerebral/docs/ 2>/dev/null cp /ruta/a/tus/docs/*.html ~/corpus-cerebral/docs/ 2>/dev/null cd ~/corpus-cerebral bash ./apex_corpus.sh run --root . --top 12 --incremental

### 2.9 [L13] score 3.2000 · RARO

> corpus-cerebral/ apex_corpus.sh script principal docs/ tus documentos README.md este archivo PENDIENTES.md bugs y mejoras conocidas .apex/ workspace (se crea solo) out/ REPORTES FINALES AQUI

### 2.10 [L26] score 2.8314 · RARO,ESTRUCT

> ## Re-ejecutar solo lo nuevo/modificado

### 2.11 [L33] score 2.8212 · RARO

> bash ./apex_corpus.sh scan --root . bash ./apex_corpus.sh extract --root . bash ./apex_corpus.sh rank --root . bash ./apex_corpus.sh report --root . bash ./apex_corpus.sh verify --root . bash ./apex_corpus.sh bench --root .

### 2.12 [L67] score 2.5784 · RARO,ESTRUCT

> ## Agregar documentos

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L78) score 4.5000 · RARO,COND — - Sin LLM por defecto (comando llm requiere API externa) - Corpus pensado para espanol - Determinista: mismo corpus, mismos resultados - No ejecutar desde ~/storage/downloads (FUSE de Android no permite +x)
- (L8) score 3.7000 · RARO — pkg update -y pkg install -y coreutils findutils gawk jq unzip curl poppler ldns
- (L13) score 3.2000 · RARO — corpus-cerebral/ apex_corpus.sh script principal docs/ tus documentos README.md este archivo PENDIENTES.md bugs y mejoras conocidas .apex/ workspace (se crea solo) out/ REPORTES FINALES AQUI
- (L33) score 2.8212 · RARO — bash ./apex_corpus.sh scan --root 
- (L83) score 2.0356 · RARO — Ver PENDIENTES.md para lo que falta o no sirve todavia.

## 4. Protocolo de replica

El material no contiene una secuencia procedimental suficiente (unidades PROC=0). No se sintetizan pasos ausentes.

### 4.1 Precondiciones

- [L78] - Sin LLM por defecto (comando llm requiere API externa) - Corpus pensado para espanol - Determinista: mismo corpus, mismos resultados - No ejecutar desde ~/storage/downloads (FUSE de Android no permite +x)

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

- [L59] ## Que produce

## 5. Vacios declarados

- Sin secuencia replicable completa.
- Sin criterios de medicion.

