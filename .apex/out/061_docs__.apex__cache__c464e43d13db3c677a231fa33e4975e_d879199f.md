# docs/.apex/cache/c464e43d13db3c677a231fa33e4975ee27418a8c652a3a25d63f6df841b08aef.txt

- Unidades analizadas: 44
- Bytes: 10236 · SHA256: `c464e43d13db3c677a231fa33e4975ee27418a8c652a3a25d63f6df841b08aef`
- Score maximo: 8.6000 · PROC=8 COND=1 MED=0 CAUSA=2

## 1. Sintesis extractiva

- (L216) | # ↕▾ | Vector ↕▾ | Evidencia disponible ↕▾ | Estado ↕▾ | |---|---|---|---| | −1 | `~/storage/downloads` es symlink a almacenamiento Android | Paso 1, fuente Termux Wiki/Zenn | ✅ Confirmado | | −2 | `$HOME` = `/data/d
- (L241) La única conclusión verificada es la semántica de rutas: `~/storage/downloads` es un symlink al almacenamiento compartido de Android y ambos dominios deben auditarse con rutas canónicas, por separado y desde Termux
- (L8) El modo DeepResearch solo completó el **paso 1** (semántica de rutas en Termux)
- (L14) - `$HOME` en Termux es `/data/data/com.termux/files/home`
- (L231) - Contenido real de ambos `MANIFEST.sha256`

## 2. Nucleos rankeados

### 2.1 [L216] score 8.6000 · RARO,DEF,PROC,COND,NUM

> | # ↕▾ | Vector ↕▾ | Evidencia disponible ↕▾ | Estado ↕▾ | |---|---|---|---| | −1 | `~/storage/downloads` es symlink a almacenamiento Android | Paso 1, fuente Termux Wiki/Zenn | ✅ Confirmado | | −2 | `$HOME` = `/data/data/com.termux/files/home` | Paso 1 | ✅ Confirmado | | 3 | Dominios deben auditarse separados | Arquitectura derivada | ✅ Definido | | 4 | `buscador_DeepSeek_onion/MANIFEST.sha256` leído | Fetch `file:///` falló | ❌ No obtenido | | 5 | `abi_completo/MANIFEST.sha256` leído | Paso omitido por presupuesto | ⏸️ No cubierto | | 6 | `abi_completo/README.md` y `onion.sh` leídos | Pasos omitidos | ⏸️ No cubierto | | 7 | Hashes SHA-256 verificados en ambos dominios | Requiere ejecución local | ⏳ Pendiente | | 8 | Permisos de llaves `600` y binarios ejecutables | Requiere script local | ⏳ Pendiente | | 9 | Prevención de path traversal | Script usa `readlink -f` + prefijo canónico | ✅ Implementado | ⚙

### 2.2 [L241] score 8.5000 · RARO,DEF,CAUSA,PROC

> La única conclusión verificada es la semántica de rutas: `~/storage/downloads` es un symlink al almacenamiento compartido de Android y ambos dominios deben auditarse con rutas canónicas, por separado y desde Termux. **No es posible declarar integridad, permisos correctos ni ausencia de manipulación** en `buscador_DeepSeek_onion` ni en `abi_completo` con la evidencia recolectada. El script anterior cierra esas brechas localmente y produce logs separados por dominio.

### 2.3 [L8] score 7.6000 · RARO,CAUSA,PROC,NUM

> El modo DeepResearch solo completó el **paso 1** (semántica de rutas en Termux). El **paso 2 falló** porque el motor de investigación no acepta `file:///`; solo HTTP(S). Los pasos 3–8 y los tres follow-ups fueron omitidos por presupuesto de contexto. Por tanto, este informe no declara integridad de los dominios: entrega el diagnóstico verificado, la arquitectura de auditoría local y un script Bash ejecutable en Termux para cerrar las brechas.

### 2.4 [L14] score 7.1000 · RARO,DEF,PROC

> - `$HOME` en Termux es `/data/data/com.termux/files/home`. - `~/storage/downloads` **no es una ruta real independiente**: es un enlace simbólico creado por `termux-setup-storage` hacia el almacenamiento compartido de Android. - El almacenamiento compartido se comporta como volumen emulado/FAT: puede diferir en permisos, atributos de ejecución y manejo de archivos especiales frente al sistema Linux privado de Termux. - Por tanto, ambos dominios cuelgan del **mismo almacenamiento compartido**, pero deben auditarse como árboles separados con rutas canónicas resueltas.

### 2.5 [L231] score 6.0000 · RARO,DEF,NUM

> - Contenido real de ambos `MANIFEST.sha256`. - Verificación de checksums de los dos dominios. - Lectura de `README.md` y `onion.sh` del ABI. - Inventario real de permisos, propietarios y ejecutables. - Confirmación de que `keys/v90.hades.key` y `keys/ncpc.key` tienen permisos `600`. - Confirmación de que los binarios `hades_cored` y `hades_daemon` son ejecutables. - Validación de que el Buscador y el ABI no comparten archivos por error.

### 2.6 [L21] score 5.9000 · RARO,PROC,NUM

> - No se recuperó el contenido de `buscador_DeepSeek_onion/MANIFEST.sha256`. - No se recuperó `abi_completo/MANIFEST.sha256`, `README.md` ni `onion.sh`. - No se verificaron hashes, permisos, llaves, binarios ni ejecutabilidad de ningún dominio. - El fallo del paso 2 no invalida el paso 1; confirma que la auditoría debe ejecutarse **localmente en Termux**, no por fetch remoto.

### 2.7 [L155] score 5.8000 · RARO,DEF,NUM

> : > "$crit_log" check_file() { local rel="$1" need_exec="$2" local p="$canon/$rel" if [ -e "$p" ]; then local perms size perms="$(stat -c '%a' "$p" 2>/dev/null || printf '?')" size="$(stat -c '%s' "$p" 2>/dev/null || printf '?')" printf 'OK %s perms=%s size=%s\n' "$rel" "$perms" "$size" >> "$crit_log" say "[OK] Crítico presente: $rel (perms=$perms size=$size)" if [ "$need_exec" = "1" ] && [ ! -x "$p" ]; then printf 'WARN %s NO_EJECUTABLE\n' "$rel" >> "$crit_log" say "[WARN] $rel no es ejecutable" fi else printf 'FAIL %s AUSENTE\n' "$rel" >> "$crit_log" say "[FAIL] Crítico ausente: $rel" fi }

### 2.8 [L5] score 5.4000 · RARO,NUM,ESTRUCT

> 1. `~/storage/downloads/buscador_DeepSeek_onion` 2. `~/storage/downloads/abi_completo`

### 2.9 [L36] score 5.4000 · RARO,PROC,NUM

> - Buscador: `MANIFEST.sha256`, `motor/hadessqlite.py`, `db/onion_index.db`, `spider/onion_spider.py`, `auditoria/verifica_fuga_limpia.sh`. - ABI: `MANIFEST.sha256`, `README.md`, `hades`, `onion.sh`, `core/hades_cored`, `core/hades_daemon`, `keys/v90.hades.key`, `keys/ncpc.key`, `node/extract_payload.js`. 6. Verificar permisos de llaves: deben ser `600`; binarios deben ser ejecutables. 7. Emitir resumen separado y consolidado con PASS/FAIL.

### 2.10 [L175] score 5.4000 · RARO,PROC,NUM

> if [ "$name" = "buscador_DeepSeek_onion" ]; then check_file "MANIFEST.sha256" 0 check_file "motor/hadessqlite.py" 0 check_file "db/onion_index.db" 0 check_file "spider/onion_spider.py" 0 check_file "auditoria/verifica_fuga_limpia.sh" 1 else check_file "MANIFEST.sha256" 0 check_file "README.md" 0 check_file "hades" 1 check_file "onion.sh" 1 check_file "core/hades_cored" 1 check_file "core/hades_daemon" 1 check_file "keys/v90.hades.key" 0 check_file "keys/ncpc.key" 0 check_file "node/extract_payload.js" 0 fi

### 2.11 [L30] score 4.9000 · RARO,NUM,ESTRUCT

> 1. Resolver la ruta canónica de `$HOME/storage/downloads` y de cada dominio con `readlink -f`. 2. Verificar que cada dominio resuelto permanezca dentro de la base canónica de descargas (prevención de path traversal). 3. Inventariar por separado: archivos, directorios, enlaces, permisos, propietario, tamaño y fecha. 4. Verificar `MANIFEST.sha256` dentro de cada dominio con `sha256sum -c`, sin mezclar directorios. 5. Revisar archivos críticos por dominio:

### 2.12 [L28] score 4.4522 · RARO,PROC,ESTRUCT

> ## Procedimiento de auditoría separada

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L241) score 8.5000 · RARO,DEF,CAUSA,PROC — La única conclusión verificada es la semántica de rutas: `~/storage/downloads` es un symlink al almacenamiento compartido de Android y ambos dominios deben auditarse con rutas canónicas, por separado y desde Termux
- (L14) score 7.1000 · RARO,DEF,PROC — - `$HOME` en Termux es `/data/data/com.termux/files/home`
- (L3) score 3.7000 · RARO — Auditoría solicitada: ubicar y auditar **por separado** dos dominios en Termux:
- (L111) score 3.1210 · RARO — say "[OK] Ruta canónica: $canon" printf '%s\n' "DOMINIO=$name CANON=$canon" >> "$OUT/summary.txt"
- (L43) score 2.8985 · RARO — ``` pkg update -y pkg install -y coreutils findutils grep gawk sed ```

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L8] El modo DeepResearch solo completó el **paso 1** (semántica de rutas en Termux). El **paso 2 falló** porque el motor de investigación no acepta `file:///`; solo HTTP(S). Los pasos 3–8 y los tres follow-ups fueron omitidos por presupuesto de contexto. Por tanto, este informe no declara integridad de los dominios: entrega el diagnóstico verificado, la arquitectura de auditoría local y un script Bash ejecutable en Termux para cerrar las brechas.
2. [L14] - `$HOME` en Termux es `/data/data/com.termux/files/home`. - `~/storage/downloads` **no es una ruta real independiente**: es un enlace simbólico creado por `termux-setup-storage` hacia el almacenamiento compartido de Android. - El almacenamiento compartido se comporta como volumen emulado/FAT: puede diferir en permisos, atributos de ejecución y manejo de archivos especiales frente al sistema Linux privado de Termux. - Por tanto, ambos dominios cuelgan del **mismo almacenamiento compartido**, pero deben auditarse como árboles separados con rutas canónicas resueltas.
3. [L21] - No se recuperó el contenido de `buscador_DeepSeek_onion/MANIFEST.sha256`. - No se recuperó `abi_completo/MANIFEST.sha256`, `README.md` ni `onion.sh`. - No se verificaron hashes, permisos, llaves, binarios ni ejecutabilidad de ningún dominio. - El fallo del paso 2 no invalida el paso 1; confirma que la auditoría debe ejecutarse **localmente en Termux**, no por fetch remoto.
4. [L28] ## Procedimiento de auditoría separada
5. [L36] - Buscador: `MANIFEST.sha256`, `motor/hadessqlite.py`, `db/onion_index.db`, `spider/onion_spider.py`, `auditoria/verifica_fuga_limpia.sh`. - ABI: `MANIFEST.sha256`, `README.md`, `hades`, `onion.sh`, `core/hades_cored`, `core/hades_daemon`, `keys/v90.hades.key`, `keys/ncpc.key`, `node/extract_payload.js`. 6. Verificar permisos de llaves: deben ser `600`; binarios deben ser ejecutables. 7. Emitir resumen separado y consolidado con PASS/FAIL.
6. [L175] if [ "$name" = "buscador_DeepSeek_onion" ]; then check_file "MANIFEST.sha256" 0 check_file "motor/hadessqlite.py" 0 check_file "db/onion_index.db" 0 check_file "spider/onion_spider.py" 0 check_file "auditoria/verifica_fuga_limpia.sh" 1 else check_file "MANIFEST.sha256" 0 check_file "README.md" 0 check_file "hades" 1 check_file "onion.sh" 1 check_file "core/hades_cored" 1 check_file "core/hades_daemon" 1 check_file "keys/v90.hades.key" 0 check_file "keys/ncpc.key" 0 check_file "node/extract_payload.js" 0 fi
7. [L216] | # ↕▾ | Vector ↕▾ | Evidencia disponible ↕▾ | Estado ↕▾ | |---|---|---|---| | −1 | `~/storage/downloads` es symlink a almacenamiento Android | Paso 1, fuente Termux Wiki/Zenn | ✅ Confirmado | | −2 | `$HOME` = `/data/data/com.termux/files/home` | Paso 1 | ✅ Confirmado | | 3 | Dominios deben auditarse separados | Arquitectura derivada | ✅ Definido | | 4 | `buscador_DeepSeek_onion/MANIFEST.sha256` leído | Fetch `file:///` falló | ❌ No obtenido | | 5 | `abi_completo/MANIFEST.sha256` leído | Paso omitido por presupuesto | ⏸️ No cubierto | | 6 | `abi_completo/README.md` y `onion.sh` leídos | Pasos omitidos | ⏸️ No cubierto | | 7 | Hashes SHA-256 verificados en ambos dominios | Requiere ejecución local | ⏳ Pendiente | | 8 | Permisos de llaves `600` y binarios ejecutables | Requiere script local | ⏳ Pendiente | | 9 | Prevención de path traversal | Script usa `readlink -f` + prefijo canónico | ✅ Implementado | ⚙
8. [L241] La única conclusión verificada es la semántica de rutas: `~/storage/downloads` es un symlink al almacenamiento compartido de Android y ambos dominios deben auditarse con rutas canónicas, por separado y desde Termux. **No es posible declarar integridad, permisos correctos ni ausencia de manipulación** en `buscador_DeepSeek_onion` ni en `abi_completo` con la evidencia recolectada. El script anterior cierra esas brechas localmente y produce logs separados por dominio.

### 4.1 Precondiciones

- [L216] | # ↕▾ | Vector ↕▾ | Evidencia disponible ↕▾ | Estado ↕▾ | |---|---|---|---| | −1 | `~/storage/downloads` es symlink a almacenamiento Android | Paso 1, fuente Termux Wiki/Zenn | ✅ Confirmado | | −2 | `$HOME` = `/data/data/com.termux/files/home` | Paso 1 | ✅ Confirmado | | 3 | Dominios deben auditarse separados | Arquitectura derivada | ✅ Definido | | 4 | `buscador_DeepSeek_onion/MANIFEST.sha256` leído | Fetch `file:///` falló | ❌ No obtenido | | 5 | `abi_completo/MANIFEST.sha256` leído | Paso omitido por presupuesto | ⏸️ No cubierto | | 6 | `abi_completo/README.md` y `onion.sh` leídos | Pasos omitidos | ⏸️ No cubierto | | 7 | Hashes SHA-256 verificados en ambos dominios | Requiere ejecución local | ⏳ Pendiente | | 8 | Permisos de llaves `600` y binarios ejecutables | Requiere script local | ⏳ Pendiente | | 9 | Prevención de path traversal | Script usa `readlink -f` + prefijo canónico | ✅ Implementado | ⚙

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

- [L241] La única conclusión verificada es la semántica de rutas: `~/storage/downloads` es un symlink al almacenamiento compartido de Android y ambos dominios deben auditarse con rutas canónicas, por separado y desde Termux. **No es posible declarar integridad, permisos correctos ni ausencia de manipulación** en `buscador_DeepSeek_onion` ni en `abi_completo` con la evidencia recolectada. El script anterior cierra esas brechas localmente y produce logs separados por dominio.
- [L8] El modo DeepResearch solo completó el **paso 1** (semántica de rutas en Termux). El **paso 2 falló** porque el motor de investigación no acepta `file:///`; solo HTTP(S). Los pasos 3–8 y los tres follow-ups fueron omitidos por presupuesto de contexto. Por tanto, este informe no declara integridad de los dominios: entrega el diagnóstico verificado, la arquitectura de auditoría local y un script Bash ejecutable en Termux para cerrar las brechas.

## 5. Vacios declarados

- Sin criterios de medicion.

