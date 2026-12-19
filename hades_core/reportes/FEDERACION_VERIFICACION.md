# FEDERACION_VERIFICACION — HADES Tesoro -> Corpus Cerebral (v2.0)

- Snapshot UTC: `2026-12-19T00:13:47Z`
- Respuesta A/B: `install_hades_v52.sh` = **A (endurecimiento)**; `hades_federar_tesoro.sh` = **B (federacion)**

## 1. Inventario
- Directorios escaneados (-maxdepth 1): **125** (`/data/data/com.termux/files/home/HADES_TOTAL/reportes/TESORO_INVENTORY.tsv`)
- Hashes SHA-256 (empty_dir aislado): `/data/data/com.termux/files/home/HADES_TOTAL/reportes/TESORO_SHA256.tsv`

## 2. Duplicados
- Grupos reales con hash identico: **0** (`/data/data/com.termux/files/home/HADES_TOTAL/reportes/TESORO_DUPLICADOS.tsv`)

## 3. Codigo fuente unico consolidado
- Archivos unicos en `/data/data/com.termux/files/home/HADES_TOTAL/federacion`: **21**
- Referencias de origen en `/data/data/com.termux/files/home/HADES_TOTAL/federacion/FEDERACION_MANIFEST.tsv`: **26**

## 4. Corpus Cerebral (`apex_corpus.sh`)
- Prompts/skills materializados (-maxdepth 4): **429**
- Docs antes: **1216** | Docs despues: **1216**
- Estado indexacion: `BLOQUEADO_CLI_DESCONOCIDA`
- Sonda real de CLI: `/data/data/com.termux/files/home/HADES_TOTAL/reportes/APEX_CLI_PROBE.txt`

## 5. DAG Criptografico (`hades_dag.json`)
- Bloques antes: **750 876** | Bloques despues: ****
- Backup rotativo: ultimos 5 `hades_dag.json.bak.*`
- Verificacion (`hades_dag_verify.py`): `[876 bloques] 619 roturas`
- DAGs secundarios detectados: `/data/data/com.termux/files/home/HADES_TOTAL/reportes/DAGS_SECUNDARIOS.txt`

## 6. runsv (12 servicios) y puertos
- Reporte: `/data/data/com.termux/files/home/HADES_TOTAL/reportes/RUNSV_INVENTORY.txt`
- Mitigacion de colision: HADES v92 usa socket Unix `/data/data/com.termux/files/usr/tmp/hades_run/hades_c2.sock` (0 puertos TCP abiertos).

## 7. Tunel (`tunel_hades.sh`)
- Reporte: `/data/data/com.termux/files/home/HADES_TOTAL/reportes/TUNEL_AUDIT.txt`
- Decision operativa: **DORMIR** hasta WireGuard P2P o auth HMAC verificada.

## 8. Sincronia ABI
- Header: `/data/data/com.termux/files/home/HADES_TOTAL/HADES_ABI_v52.h`
- Verificacion y link test real: `OK_CLANG+LINK_OK`
