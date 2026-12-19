# docs/.apex/cache/d7ba44ca48b5f3eaf46648f6c3fa9d26731a5be628110ddf3e9009534d37e70d.txt

- Unidades analizadas: 62
- Bytes: 9687 · SHA256: `d7ba44ca48b5f3eaf46648f6c3fa9d26731a5be628110ddf3e9009534d37e70d`
- Score maximo: 10.1000 · PROC=16 COND=9 MED=1 CAUSA=8

## 1. Sintesis extractiva

- (L43) **Por qué no vale:** - **Sin control positivo.** No hay ninguna búsqueda con Tor encendido que devuelva resultados en esa corrida
- (L160) Cómo leer el resultado: - **exit 0:** sin fuga, con control positivo en la misma corrida
- (L55) **Por qué importa:** el script escribe un 10/10 como texto fijo
- (L82) **Por qué importa:** si `netstat` y `ss` no existen, `2>/dev/null` oculta el error, `grep` no encuentra nada y el script dice `[OK] Puerto 8888 liberado.`
- (L21) | ID | Estado | Motivo | |---|---|---| | P-02 / S-01 (buscador sin resultados) | **Mejorado, causa no aislada** | Tras reinicio limpio y `bilibili` desactivado: `Buscando 'test'..

## 2. Nucleos rankeados

### 2.1 [L43] score 10.1000 · RARO,DEF,CAUSA,PROC,COND,NUM

> **Por qué no vale:** - **Sin control positivo.** No hay ninguna búsqueda con Tor encendido que devuelva resultados en esa corrida. Sin eso, "0 resultados" no significa nada. - **Cero resultados es ambiguo.** La salida muestra `Resultados obtenidos: 0` y `Motores no responsivos: 5`. Eso es idéntico si Tor bloquea la salida o si los motores no tienen conectividad. - **No se verificó que Tor se apagara.** En F1 dice `Tor detenido`, pero no comprueba el puerto 9050. Antes, en el paso 2, la misma salida dice `[WARN] Tor no responde en 9050`, y en el paso 3 `Tor API: IsTor true`. Las dos cosas no pueden ser ciertas al mismo tiempo, así que el estado de Tor no es confiable. - **Posible supervisor.** `timeout: down: tor: 1s, want up` tiene el formato de runit/termux-services. Si Tor está supervisado, `pkill` lo reinicia y la prueba corre con Tor encendido.

### 2.2 [L160] score 9.2000 · RARO,DEF,CAUSA,PROC,NUM

> Cómo leer el resultado: - **exit 0:** sin fuga, con control positivo en la misma corrida. Ya puedes decir "sin fuga verificada en /search". - **exit 1:** hay fuga. Ese es un hallazgo crítico y no hay que publicar el documento como está. - **exit 2:** la prueba no concluye. El mensaje dice por qué. No es ni PASS ni FAIL.

### 2.3 [L55] score 8.5000 · RARO,DEF,CAUSA,MED,NUM

> **Por qué importa:** el script escribe un 10/10 como texto fijo. No lo deriva de ninguna medición. Es el mismo problema que el "10/10" del documento Predator (P-05), ahora dentro de un script.

### 2.4 [L82] score 8.2000 · RARO,CAUSA,PROC,COND,NUM

> **Por qué importa:** si `netstat` y `ss` no existen, `2>/dev/null` oculta el error, `grep` no encuentra nada y el script dice `[OK] Puerto 8888 liberado.`. Eso pasó en la corrida: el puerto se marcó libre y después el arranque falló con `Address already in use`.

### 2.5 [L21] score 7.8000 · RARO,DEF,PROC,NUM

> | ID | Estado | Motivo | |---|---|---| | P-02 / S-01 (buscador sin resultados) | **Mejorado, causa no aislada** | Tras reinicio limpio y `bilibili` desactivado: `Buscando 'test'... 26 resultados` con Tor activo. No sé qué cambio lo arregló: se cambiaron tres cosas a la vez. | | P-01 (anonimato no probado) | **Sigue abierto** | Ninguna prueba válida de fuga. `bloquw_A.sh` no es prueba (N-01). | | S-02 (log truncado con `>`) | **Sigue presente** | `start-searxng.sh` L29 sigue con `>`. | | P-07 (`limiter.toml`) | Sin cambio | El log de `botdetection` sigue ahí; no se corrigió el documento. | | F-06 (scripts pegados) | **Confirmado de nuevo** | `verifica_fuga.sh` llegó corrupto (N-09). |

### 2.6 [L13] score 7.3000 · RARO,DEF,NUM,ESTRUCT

> 1. **Dije que el `KeyError: 'duckduckgo'` explicaba los ceros de búsqueda. Era falso.** El traceback es de `/autocompleter` (`searxng.log`, líneas 4–23 y 24–43), no de `/search`. No explica los resultados vacíos. Retiro esa afirmación de S-01 en el informe v1. 2. **Dije que el `bilibili` mataba SearXNG.** Tampoco. Ver N-06. 3. **Dije que la causa del cero de búsqueda era un timeout.** No se sostuvo, y no tengo una causa aislada.

### 2.7 [L95] score 7.3000 · RARO,DEF,PROC,NUM

> **Causa raíz de `bilibili`:** falta `tzdata`. El motor hace `ZoneInfo("Asia/Shanghai")` al importarse, y el paso 2 de `bili.sh` no pudo instalar `tzdata`. Sin confirmar la causa exacta de ese fallo, el hecho es que el motor no carga.

### 2.8 [L29] score 6.9000 · RARO,DEF,COND,NUM

> **Lo que sí quedó probado en el dispositivo:** - Tor responde: `IsTor: true` en dos corridas, con IPs distintas (`185.220.100.244`, `192.42.116.47`). Es el enrutamiento de circuitos, no el de SearXNG. - SearXNG devuelve resultados con Tor encendido: 26 resultados.

### 2.9 [L90] score 6.9000 · RARO,DEF,COND,NUM

> **Qué dice el log:** - `ERROR:searx.engines: ... bilibili: can't register engine (loading engine failed)`. Es un error registrado, **no fatal**. - Después: `Serving Flask app 'webapp'`. El proceso sí arrancó. - Luego: `Address already in use`. Ese fue el fallo real: el puerto 8888 ya estaba ocupado por una instancia anterior.

### 2.10 [L119] score 6.8000 · RARO,DEF,CAUSA

> **Por qué importa:** matan cualquier proceso que coincida, no solo SearXNG. En localhost el riesgo es bajo, pero el patrón `python.*webapp` puede coincidir con procesos ajenos.

### 2.11 [L63] score 6.0000 · RARO,CAUSA,COND

> **Por qué importa:** si Tor está apagado y hay fuga, una consulta aleatoria puede no dar resultados en ningún motor. Entonces la prueba marca PASS aunque haya fuga.

### 2.12 [L108] score 6.0000 · RARO,CAUSA,COND

> **Por qué importa:** `yaml.dump` quita todos los comentarios del archivo y cambia su formato. Si algo falla a mitad de la escritura, no hay copia.

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L119) score 6.8000 · RARO,DEF,CAUSA — **Por qué importa:** matan cualquier proceso que coincida, no solo SearXNG
- (L63) score 6.0000 · RARO,CAUSA,COND — **Por qué importa:** si Tor está apagado y hay fuga, una consulta aleatoria puede no dar resultados en ningún motor
- (L108) score 6.0000 · RARO,CAUSA,COND — **Por qué importa:** `yaml.dump` quita todos los comentarios del archivo y cambia su formato
- (L76) score 5.1000 · RARO,DEF — **Recomendación:** escribirlo en el documento como alcance explícito
- (L154) score 5.1000 · RARO,DEF — Esto prueba la **lógica** del script, no tu SearXNG real

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L3] **Complementa:** `Informe_Auditoria_HADES_SearXNG` (v1, 26 oct 2026) **Fecha:** 27 de octubre de 2026 **Evidencia nueva:** `bili.sh` y su salida, `bloquw_A.sh` (solo salida), `verifica_fuga.sh` (pegado, corrupto), y la corrida final con 26 resultados.
2. [L21] | ID | Estado | Motivo | |---|---|---| | P-02 / S-01 (buscador sin resultados) | **Mejorado, causa no aislada** | Tras reinicio limpio y `bilibili` desactivado: `Buscando 'test'... 26 resultados` con Tor activo. No sé qué cambio lo arregló: se cambiaron tres cosas a la vez. | | P-01 (anonimato no probado) | **Sigue abierto** | Ninguna prueba válida de fuga. `bloquw_A.sh` no es prueba (N-01). | | S-02 (log truncado con `>`) | **Sigue presente** | `start-searxng.sh` L29 sigue con `>`. | | P-07 (`limiter.toml`) | Sin cambio | El log de `botdetection` sigue ahí; no se corrigió el documento. | | F-06 (scripts pegados) | **Confirmado de nuevo** | `verifica_fuga.sh` llegó corrupto (N-09). |
3. [L43] **Por qué no vale:** - **Sin control positivo.** No hay ninguna búsqueda con Tor encendido que devuelva resultados en esa corrida. Sin eso, "0 resultados" no significa nada. - **Cero resultados es ambiguo.** La salida muestra `Resultados obtenidos: 0` y `Motores no responsivos: 5`. Eso es idéntico si Tor bloquea la salida o si los motores no tienen conectividad. - **No se verificó que Tor se apagara.** En F1 dice `Tor detenido`, pero no comprueba el puerto 9050. Antes, en el paso 2, la misma salida dice `[WARN] Tor no responde en 9050`, y en el paso 3 `Tor API: IsTor true`. Las dos cosas no pueden ser ciertas al mismo tiempo, así que el estado de Tor no es confiable. - **Posible supervisor.** `timeout: down: tor: 1s, want up` tiene el formato de runit/termux-services. Si Tor está supervisado, `pkill` lo reinicia y la prueba corre con Tor encendido.
4. [L49] **Recomendación:** no usar `bloquw_A.sh` como prueba de anonimato. Usar `verifica_fuga_limpia.sh` (§5).
5. [L61] **Dónde:** `verifica_fuga.sh` (versión pegada), función de la prueba negativa: `query "fuga$RANDOM$RANDOM"`.
6. [L80] **Dónde:** `bili.sh`, paso 1: `if netstat -tuln 2>/dev/null | grep -q ":8888" || ss -tuln 2>/dev/null | grep -q ":8888"; then ... fi`.
7. [L82] **Por qué importa:** si `netstat` y `ss` no existen, `2>/dev/null` oculta el error, `grep` no encuentra nada y el script dice `[OK] Puerto 8888 liberado.`. Eso pasó en la corrida: el puerto se marcó libre y después el arranque falló con `Address already in use`.
8. [L88] **Dónde:** `bili.sh`, salida del paso 4 y log asociado.
9. [L95] **Causa raíz de `bilibili`:** falta `tzdata`. El motor hace `ZoneInfo("Asia/Shanghai")` al importarse, y el paso 2 de `bili.sh` no pudo instalar `tzdata`. Sin confirmar la causa exacta de ese fallo, el hecho es que el motor no carga.
10. [L106] **Dónde:** `bili.sh`, paso 2: `yaml.dump(...)` sobre `~/.config/searxng/settings.yml`.
11. [L123] ### N-09 — Media — `verifica_fuga.sh` llegó corrupto
12. [L129] **Recomendación:** usar el archivo `verifica_fuga_limpia.sh` del §5, no el pegado.
13. [L143] ## 5. Procedimiento para cerrar la prueba de anonimato
14. [L145] Usar `verifica_fuga_limpia.sh` (adjunto). Ya lo probé en el sandbox con un simulador de SearXNG y Tor en cuatro escenarios:
15. [L156] ```bash bash ~/verifica_fuga_limpia.sh; echo "exit=$?" ```
16. [L160] Cómo leer el resultado: - **exit 0:** sin fuga, con control positivo en la misma corrida. Ya puedes decir "sin fuga verificada en /search". - **exit 1:** hay fuga. Ese es un hallazgo crítico y no hay que publicar el documento como está. - **exit 2:** la prueba no concluye. El mensaje dice por qué. No es ni PASS ni FAIL.

### 4.1 Precondiciones

- [L29] **Lo que sí quedó probado en el dispositivo:** - Tor responde: `IsTor: true` en dos corridas, con IPs distintas (`185.220.100.244`, `192.42.116.47`). Es el enrutamiento de circuitos, no el de SearXNG. - SearXNG devuelve resultados con Tor encendido: 26 resultados.
- [L43] **Por qué no vale:** - **Sin control positivo.** No hay ninguna búsqueda con Tor encendido que devuelva resultados en esa corrida. Sin eso, "0 resultados" no significa nada. - **Cero resultados es ambiguo.** La salida muestra `Resultados obtenidos: 0` y `Motores no responsivos: 5`. Eso es idéntico si Tor bloquea la salida o si los motores no tienen conectividad. - **No se verificó que Tor se apagara.** En F1 dice `Tor detenido`, pero no comprueba el puerto 9050. Antes, en el paso 2, la misma salida dice `[WARN] Tor no responde en 9050`, y en el paso 3 `Tor API: IsTor true`. Las dos cosas no pueden ser ciertas al mismo tiempo, así que el estado de Tor no es confiable. - **Posible supervisor.** `timeout: down: tor: 1s, want up` tiene el formato de runit/termux-services. Si Tor está supervisado, `pkill` lo reinicia y la prueba corre con Tor encendido.
- [L63] **Por qué importa:** si Tor está apagado y hay fuga, una consulta aleatoria puede no dar resultados en ningún motor. Entonces la prueba marca PASS aunque haya fuga.
- [L82] **Por qué importa:** si `netstat` y `ss` no existen, `2>/dev/null` oculta el error, `grep` no encuentra nada y el script dice `[OK] Puerto 8888 liberado.`. Eso pasó en la corrida: el puerto se marcó libre y después el arranque falló con `Address already in use`.
- [L90] **Qué dice el log:** - `ERROR:searx.engines: ... bilibili: can't register engine (loading engine failed)`. Es un error registrado, **no fatal**. - Después: `Serving Flask app 'webapp'`. El proceso sí arrancó. - Luego: `Address already in use`. Ese fue el fallo real: el puerto 8888 ya estaba ocupado por una instancia anterior.
- [L108] **Por qué importa:** `yaml.dump` quita todos los comentarios del archivo y cambia su formato. Si algo falla a mitad de la escritura, no hay copia.
- [L110] **Recomendación:** respaldar antes de cualquier cambio automático: ```bash cp ~/.config/searxng/settings.yml ~/.config/searxng/settings.yml.bak ```
- [L165] Antes de correrlo, respalda la configuración: ```bash cp ~/.config/searxng/settings.yml ~/.config/searxng/settings.yml.bak ```

### 4.2 Comprobaciones

- [L55] **Por qué importa:** el script escribe un 10/10 como texto fijo. No lo deriva de ninguna medición. Es el mismo problema que el "10/10" del documento Predator (P-05), ahora dentro de un script.

### 4.3 Por que ocurre

- [L43] **Por qué no vale:** - **Sin control positivo.** No hay ninguna búsqueda con Tor encendido que devuelva resultados en esa corrida. Sin eso, "0 resultados" no significa nada. - **Cero resultados es ambiguo.** La salida muestra `Resultados obtenidos: 0` y `Motores no responsivos: 5`. Eso es idéntico si Tor bloquea la salida o si los motores no tienen conectividad. - **No se verificó que Tor se apagara.** En F1 dice `Tor detenido`, pero no comprueba el puerto 9050. Antes, en el paso 2, la misma salida dice `[WARN] Tor no responde en 9050`, y en el paso 3 `Tor API: IsTor true`. Las dos cosas no pueden ser ciertas al mismo tiempo, así que el estado de Tor no es confiable. - **Posible supervisor.** `timeout: down: tor: 1s, want up` tiene el formato de runit/termux-services. Si Tor está supervisado, `pkill` lo reinicia y la prueba corre con Tor encendido.
- [L160] Cómo leer el resultado: - **exit 0:** sin fuga, con control positivo en la misma corrida. Ya puedes decir "sin fuga verificada en /search". - **exit 1:** hay fuga. Ese es un hallazgo crítico y no hay que publicar el documento como está. - **exit 2:** la prueba no concluye. El mensaje dice por qué. No es ni PASS ni FAIL.
- [L55] **Por qué importa:** el script escribe un 10/10 como texto fijo. No lo deriva de ninguna medición. Es el mismo problema que el "10/10" del documento Predator (P-05), ahora dentro de un script.
- [L82] **Por qué importa:** si `netstat` y `ss` no existen, `2>/dev/null` oculta el error, `grep` no encuentra nada y el script dice `[OK] Puerto 8888 liberado.`. Eso pasó en la corrida: el puerto se marcó libre y después el arranque falló con `Address already in use`.
- [L119] **Por qué importa:** matan cualquier proceso que coincida, no solo SearXNG. En localhost el riesgo es bajo, pero el patrón `python.*webapp` puede coincidir con procesos ajenos.
- [L63] **Por qué importa:** si Tor está apagado y hay fuga, una consulta aleatoria puede no dar resultados en ningún motor. Entonces la prueba marca PASS aunque haya fuga.
- [L108] **Por qué importa:** `yaml.dump` quita todos los comentarios del archivo y cambia su formato. Si algo falla a mitad de la escritura, no hay copia.
- [L127] **Por qué importa:** `bash -n` fallaría. Ejecutar un script a medio pegar puede dar resultados que parecen válidos.

## 5. Vacios declarados

- Ningun vacio critico detectado por marcadores.

