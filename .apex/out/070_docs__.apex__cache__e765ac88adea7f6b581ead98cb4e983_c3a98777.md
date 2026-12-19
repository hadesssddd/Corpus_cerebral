# docs/.apex/cache/e765ac88adea7f6b581ead98cb4e983f6c234977d0c619153f4a8d1ff70033dc.txt

- Unidades analizadas: 22
- Bytes: 5775 · SHA256: `e765ac88adea7f6b581ead98cb4e983f6c234977d0c619153f4a8d1ff70033dc`
- Score maximo: 8.6000 · PROC=0 COND=2 MED=0 CAUSA=2

## 1. Sintesis extractiva

- (L33) - Instalador ejecutado de principio a fin en un directorio HOME de prueba: escribe 44 archivos idénticos byte a byte al árbol de desarrollo y termina con el selftest
- (L71) - `afice`, `facería` y `tenería` se marcan y no son formas verbales reales
- (L81) 1
- (L102) La regeneración de `verbs.txt` y `verb_hiato.txt` además necesita los paquetes hunspell-es y hunspell en `work/pkgs/` (no incluidos en la instantánea).
- (L3) Fecha: 2026-12-10

## 2. Nucleos rankeados

### 2.1 [L33] score 8.6000 · RARO,DEF,CAUSA,COND,NUM

> - Instalador ejecutado de principio a fin en un directorio HOME de prueba: escribe 44 archivos idénticos byte a byte al árbol de desarrollo y termina con el selftest. - Suite de regresión `tests/run_all.sh`: 90 casos, 90 correctos, invocada también mediante `atemporal-es -m selftest`. Son pruebas de caja negra por línea de comandos; no miden cobertura de reglas ni aplican comprobación de mutación. - Regeneración de diccionarios: rc=0; los 954 términos que marcaba la v1.0 están cubiertos (0 faltantes); 12 923 términos en total; `verbs.txt` 10 188 lemas; `verb_hiato.txt` 136. - `grep -c 'split('` sobre el programa, las bibliotecas y la suite: 0 coincidencias. - Oráculo de vocabulario: 95 889 palabras, 844 marcadas por el clasificador v2, 17 579 de ellas formas que hunspell genera por conjugación. Antes de la última corrección eran 834. No se comparó palabra a palabra con la lista anterior: el aumento se atribuye a la corrección de la tercera persona de plural del pretérito de verbos en -ir (`vivieron`, `escribieron`), que antes no se detectaba. - Formatos comprobados con jq: la salida JSON es válida.

### 2.2 [L71] score 7.5000 · RARO,DEF,CAUSA,NUM

> - `afice`, `facería` y `tenería` se marcan y no son formas verbales reales. - La lista de palabras marcadas que hunspell no genera no se ha revisado entera después de la última corrección; la revisión manual se hizo sobre la lista previa. - `-m explain` sin texto de entrada informa `OCURRENCIAS=0` para el token pedido. - El modo `bench` no está implementado: responde `ERROR_INSTALACION: falta lib/bench.sh`. - El texto con todas las palabras filtradas como no prosa devuelve el código 65 (entrada vacía) y `PALABRAS_ANALIZADAS=0`.

### 2.3 [L81] score 6.8000 · RARO,DEF,NUM,ESTRUCT

> 1. Instrucción 4: pruebas unitarias por regla, cobertura ≥ 95 %, comprobación de mutación, `tests/README.md`, gancho de integración previa al cambio. 2. Instrucción 10: corpus de 20 textos etiquetados, corpus limpio de 8 000 palabras, `bench/run.sh`, resultados v1/v2. Los objetivos ≥ 99,8 % de coherencia y ≤ 2 % de falsos positivos NO están medidos. 3. Instrucción 9: README, MANUAL, CHANGELOG, `docs/FILTRO_PROSA.md`, `docs/SCHEMA.md`, `docs/AMBIGUEDADES.md`, `docs/COMO_CONTRIBUIR.md`, `dict/README.md`, `tools/gen_lexicons.sh`. 4. Modo `bench`; pulido del renderizador (URI `file://` en SARIF, salida JSON/SARIF con varios archivos); pruebas de 11 MiB y de línea de 70 KiB. 5. Repositorio Git etiquetado `v2.0.0`. El instalador escribe `commit instantanea-FECHA` en `--version`; no es una versión publicada.

### 2.4 [L102] score 6.4000 · RARO,DEF,COND

> La regeneración de `verbs.txt` y `verb_hiato.txt` además necesita los paquetes hunspell-es y hunspell en `work/pkgs/` (no incluidos en la instantánea).

### 2.5 [L3] score 6.3000 · RARO,DEF,NUM

> Fecha: 2026-12-10. Este documento describe lo que existe y lo que no. NO es la entrega final pedida: el instalador instala una instantánea de desarrollo, y el benchmark, la documentación y la suite unitaria por regla no están hechos.

### 2.6 [L9] score 6.3000 · RARO,DEF,NUM

> - `bin_atemporal.sh` — instalador autocontenido en Bash puro (244 KB, 44 archivos embebidos). Instala el motor, las bibliotecas, los diccionarios y la suite de regresión en `$HOME/.config/atemporal-es` y crea los lanzadores `$HOME/bin/atemporal-es` y `$HOME/bin/atemporal-es.sh`. No modifica `.bashrc`. - `atemporal-es-v2_WIP_src.tar.gz` — el mismo código en forma de árbol (`src/`) más las herramientas de desarrollo (`scripts/`). - `oracolex_out.txt` — salida del oráculo léxico: clasificador v2 frente al diccionario hunspell-es 25.2.3 sobre un vocabulario de 95 889 palabras.

### 2.7 [L1] score 6.1000 · RARO,DEF,NUM,ESTRUCT

> # atemporal-es 2.0.0 — estado real del trabajo (instantánea de desarrollo)

### 2.8 [L20] score 5.8000 · RARO,DEF,NUM

> Debian 13 x86_64, Bash 5.2.37, gawk 5.2.1 instalado localmente en el entorno de trabajo. Termux no es ejecutable en este entorno: el instalador NO se ha ejecutado en Termux.

### 2.9 [L50] score 5.8000 · RARO,DEF,NUM

> - Asignación de nivel superior en `30_classify.awk` que actuaba como patrón con `print` implícito (volcaba cada línea de entrada): movida a una función. - Temas de verbos en -ir: faltaba la clase de `-ieron` (`vivieron`, `escribieron`, `partieron`, `recibieron` no se marcaban). - Primera persona de plural con pretérito fuerte o tema vocálico (`tuvimos`, `quisimos`, `dijimos`, `leímos`, `oímos`): etiquetadas como pasado, antes como presente. - Homógrafos `vino`, `traje`, `era`: con artículo o preposición delante (`el vino`, `del traje`, `la era`) quedan neutros; solos o tras clitico siguen siendo verbo. - `run_selftest` buscaba el binario con `BASH_SOURCE[0]`, que dentro de una función es `cli_engine.sh`; corregido al nombre fijo. - Morfología por tema verbal: pretérito fuerte y sus compuestos (`tuve`, `contuvo`, `condujo`, `trajeron`), futuros irregulares en compuestos (`tendría`, `dispondré`, `harán`), temas vocálicos (`leyó`, `oíste`, `leímos`). - Homógrafos y lemas: `sen`, `paste` en `nonverb_form.txt`; `pian`, `ruan`, `otan` en `noun_an_en.txt`; `entrevía`, `ferrería`, `pesquería` en `noun_ia.txt`; `dé` en `nonverb_accent.txt`; retirados los lemas que no son verbos `dir`, `fer`, `her`, `mar`, `ter`. - Detección de hiato mediante el analizador de hunspell.

### 2.10 [L96] score 4.1000 · RARO,NUM

> Descomprimir la instantánea en `/home/z/my-project/work/` (restaura `work/v2/src` y `scripts/`), disponer de gawk en el PATH y ejecutar:

### 2.11 [L99] score 3.4000 · RARO

> bash scripts/with-gawk.sh bash scripts/build_dicts.sh bash scripts/make_installer.sh

### 2.12 [L25] score 3.2000 · RARO

> pkg install -y bash coreutils gawk grep sed util-linux git curl bind-tools

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L102) score 6.4000 · RARO,DEF,COND — La regeneración de `verbs.txt` y `verb_hiato.txt` además necesita los paquetes hunspell-es y hunspell en `work/pkgs/` (no incluidos en la instantánea).
- (L99) score 3.4000 · RARO — bash scripts/with-gawk.sh bash scripts/build_dicts.sh bash scripts/make_installer.sh
- (L25) score 3.2000 · RARO — pkg install -y bash coreutils gawk grep sed util-linux git curl bind-tools
- (L23) score 2.0000 · RARO — Dependencias en Termux (no comprobadas aquí):
- (L27) score 1.0706 · RARO — Instalación (una vez instaladas las dependencias):

## 4. Protocolo de replica

El material no contiene una secuencia procedimental suficiente (unidades PROC=0). No se sintetizan pasos ausentes.

### 4.1 Precondiciones

- [L33] - Instalador ejecutado de principio a fin en un directorio HOME de prueba: escribe 44 archivos idénticos byte a byte al árbol de desarrollo y termina con el selftest. - Suite de regresión `tests/run_all.sh`: 90 casos, 90 correctos, invocada también mediante `atemporal-es -m selftest`. Son pruebas de caja negra por línea de comandos; no miden cobertura de reglas ni aplican comprobación de mutación. - Regeneración de diccionarios: rc=0; los 954 términos que marcaba la v1.0 están cubiertos (0 faltantes); 12 923 términos en total; `verbs.txt` 10 188 lemas; `verb_hiato.txt` 136. - `grep -c 'split('` sobre el programa, las bibliotecas y la suite: 0 coincidencias. - Oráculo de vocabulario: 95 889 palabras, 844 marcadas por el clasificador v2, 17 579 de ellas formas que hunspell genera por conjugación. Antes de la última corrección eran 834. No se comparó palabra a palabra con la lista anterior: el aumento se atribuye a la corrección de la tercera persona de plural del pretérito de verbos en -ir (`vivieron`, `escribieron`), que antes no se detectaba. - Formatos comprobados con jq: la salida JSON es válida.
- [L102] La regeneración de `verbs.txt` y `verb_hiato.txt` además necesita los paquetes hunspell-es y hunspell en `work/pkgs/` (no incluidos en la instantánea).

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

- [L33] - Instalador ejecutado de principio a fin en un directorio HOME de prueba: escribe 44 archivos idénticos byte a byte al árbol de desarrollo y termina con el selftest. - Suite de regresión `tests/run_all.sh`: 90 casos, 90 correctos, invocada también mediante `atemporal-es -m selftest`. Son pruebas de caja negra por línea de comandos; no miden cobertura de reglas ni aplican comprobación de mutación. - Regeneración de diccionarios: rc=0; los 954 términos que marcaba la v1.0 están cubiertos (0 faltantes); 12 923 términos en total; `verbs.txt` 10 188 lemas; `verb_hiato.txt` 136. - `grep -c 'split('` sobre el programa, las bibliotecas y la suite: 0 coincidencias. - Oráculo de vocabulario: 95 889 palabras, 844 marcadas por el clasificador v2, 17 579 de ellas formas que hunspell genera por conjugación. Antes de la última corrección eran 834. No se comparó palabra a palabra con la lista anterior: el aumento se atribuye a la corrección de la tercera persona de plural del pretérito de verbos en -ir (`vivieron`, `escribieron`), que antes no se detectaba. - Formatos comprobados con jq: la salida JSON es válida.
- [L71] - `afice`, `facería` y `tenería` se marcan y no son formas verbales reales. - La lista de palabras marcadas que hunspell no genera no se ha revisado entera después de la última corrección; la revisión manual se hizo sobre la lista previa. - `-m explain` sin texto de entrada informa `OCURRENCIAS=0` para el token pedido. - El modo `bench` no está implementado: responde `ERROR_INSTALACION: falta lib/bench.sh`. - El texto con todas las palabras filtradas como no prosa devuelve el código 65 (entrada vacía) y `PALABRAS_ANALIZADAS=0`.

## 5. Vacios declarados

- Sin secuencia replicable completa.
- Sin criterios de medicion.

