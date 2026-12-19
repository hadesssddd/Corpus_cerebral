# APEX Corpus Cerebral v2.2.1

Pipeline local de extraccion de nucleos conceptuales, procedimentales y causales.
100% offline, sin root, sin IA externa, deterministico, auditable.

## Requisitos (Termux)

    pkg update -y
    pkg install -y coreutils findutils gawk jq unzip curl poppler ldns

## Estructura

    corpus-cerebral/
      apex_corpus.sh       script principal
      docs/                tus documentos
      README.md            este archivo
      PENDIENTES.md        bugs y mejoras conocidas
      .apex/               workspace (se crea solo)
        out/               REPORTES FINALES AQUI

## Ejecutar pipeline completo (primera vez)

    cd ~/corpus-cerebral
    bash ./apex_corpus.sh run --root . --top 12

## Re-ejecutar solo lo nuevo/modificado

    cd ~/corpus-cerebral
    bash ./apex_corpus.sh run --root . --top 12 --incremental

## Comandos individuales

    bash ./apex_corpus.sh scan    --root .
    bash ./apex_corpus.sh extract --root .
    bash ./apex_corpus.sh rank    --root .
    bash ./apex_corpus.sh report  --root .
    bash ./apex_corpus.sh verify  --root .
    bash ./apex_corpus.sh bench   --root .

## Ajustar umbrales

    APEX_MIN_SCORE=3.0 APEX_TOP=20 APEX_DEDUP_JACCARD=0.85 \
      bash ./apex_corpus.sh run --root .

Variables:
- APEX_TOP: nucleos por documento (default 12)
- APEX_MIN_SCORE: score minimo para emitir (default 0)
- APEX_DEDUP_JACCARD: umbral dedup (default 0.78)
- APEX_MAX_UNIT_CHARS: chars por nucleo (default 1400)
- APEX_MAX_FILE_BYTES: tamano maximo (default 8 MiB)
- APEX_TIMEOUT: timeout conversion en segundos (default 120)

## Ver resultados

    cat ~/corpus-cerebral/.apex/out/_APEX_INDICE.md
    cat ~/corpus-cerebral/.apex/out/bridge.tsv
    head ~/corpus-cerebral/.apex/out/evidencia.jsonl

## Que produce

- _APEX_INDICE.md: indice maestro con top 20 nucleos globales
- NNN_doc_hash.md: un reporte por documento
- evidencia.jsonl: JSONL, uno por nucleo
- global_nucleos.tsv: ranking global
- bridge.tsv: conceptos puente (>=2 docs, idf>=1.2)

## Agregar documentos

    cp /ruta/a/tus/docs/*.md    ~/corpus-cerebral/docs/ 2>/dev/null
    cp /ruta/a/tus/docs/*.pdf   ~/corpus-cerebral/docs/ 2>/dev/null
    cp /ruta/a/tus/docs/*.docx  ~/corpus-cerebral/docs/ 2>/dev/null
    cp /ruta/a/tus/docs/*.html  ~/corpus-cerebral/docs/ 2>/dev/null
    cd ~/corpus-cerebral
    bash ./apex_corpus.sh run --root . --top 12 --incremental

## Restricciones

- Sin LLM por defecto (comando llm requiere API externa)
- Corpus pensado para espanol
- Determinista: mismo corpus, mismos resultados
- No ejecutar desde ~/storage/downloads (FUSE de Android no permite +x)

Ver PENDIENTES.md para lo que falta o no sirve todavia.
