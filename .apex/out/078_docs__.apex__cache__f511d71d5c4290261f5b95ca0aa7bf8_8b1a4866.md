# docs/.apex/cache/f511d71d5c4290261f5b95ca0aa7bf8f95e519ffd9383f4506e00370cb708535.txt

- Unidades analizadas: 18
- Bytes: 5148 · SHA256: `f511d71d5c4290261f5b95ca0aa7bf8f95e519ffd9383f4506e00370cb708535`
- Score maximo: 10.1000 · PROC=7 COND=6 MED=0 CAUSA=3

## 1. Sintesis extractiva

- (L19) La hipótesis del usuario — *"V3c=SI sobre `getnameinfo(('127.0.0.1', 9050))` es un falso positivo porque el kernel resuelve loopback vía `/etc/hosts`, no vía resolutor externo"* — **queda sostenida pero NO confirmada** por el paso 1
- (L23) | # | Hueco | Impacto en la conclusión | |---|---|---| | a1 | `https://docs.python.org/3/library/socket.html` no fetcheado | Sin fuente autoritativa de `getnameinfo`; el paso 1 se apoya en un mirror | | a2 | ¿Por qué Twisted/Scrapy invoc
- (L13) 1
- (L38) | Bug del usuario | Estado tras esta investigación | |---|---| | **1
- (L52) - **1/8 pasos completados** (12.5% del plan original)

## 2. Nucleos rankeados

### 2.1 [L19] score 10.1000 · RARO,DEF,CAUSA,PROC,COND,NUM

> La hipótesis del usuario — *"V3c=SI sobre `getnameinfo(('127.0.0.1', 9050))` es un falso positivo porque el kernel resuelve loopback vía `/etc/hosts`, no vía resolutor externo"* — **queda sostenida pero NO confirmada** por el paso 1. La fuente es un mirror, no la doc oficial; y no hay evidencia de la cadena causal en Scrapy/Twisted.

### 2.2 [L23] score 10.1000 · RARO,DEF,CAUSA,PROC,COND,NUM

> | # | Hueco | Impacto en la conclusión | |---|---|---| | a1 | `https://docs.python.org/3/library/socket.html` no fetcheado | Sin fuente autoritativa de `getnameinfo`; el paso 1 se apoya en un mirror | | a2 | ¿Por qué Twisted/Scrapy invoca `getnameinfo(('127.0.0.1', port))`? | Sin cadena causal; V3c queda como inferencia, no traza | | a3 | ¿Termux tiene `/etc/hosts` con `127.0.0.1 localhost`? | Sin confirmación de que el falso positivo sea sistemático en ese host | | 2 | Duplicado de a2 (Twisted peer resolution) | — | | 3 | Duplicado de a1 (docs.python.org ancla) | — | | 4 | ¿Termux/Android sin root soporta `strace`/`ptrace_scope`? | Sin confirmación de que V8=UNK en Termux es frontera honesta vs bug | | 5 | Firma exacta de `sendmsg(buffers, ancdata, flags, address)` y comportamiento con `OSError` | Sin confirmar que `code_sm==0` en `SELFTEST_SENDMSG` sea incorrecto (debería ser `code_sm==1` si el spider de prueba simula fuga) | | 6 | Patrón correcto de aserción de fuga esperada en selftest | Sin base documentada para el patch propuesto de `code_sm` | | 7 | Clasificación correcta de `::1`, `0.0.0.0`, IPv6 loopback en `classify_name` | Sin confirmar que el fix conceptual (solo IPs externas cuentan) sea correcto para todos los loopbacks | | 8 | `ipaddress.ip_address().is_loopback/.is_unspecified` como patrón robusto | Sin confirmar que el patrón alternativo (`sta

### 2.3 [L13] score 9.6000 · RARO,DEF,CAUSA,COND,NUM,ESTRUCT

> 1. `socket.getnameinfo(('127.0.0.1', 80), flags)` es una **llamada válida y canónica** de la API. El artículo la usa como **ejemplo principal** de reverse lookup, no como caso de error. 2. Con `flags=0` (default), `getnameinfo` **puede devolver la forma numérica** (`'1.2.3.4'`) sin lanzar excepción si la name lookup falla. Esto significa que **un `getnameinfo` registrado por el wrapper no implica por sí mismo una consulta a resolutor externo**. 3. El artículo **no especializa** el warning genérico sobre "DNS queries" para loopback. La distinción NSS-files (`/etc/hosts`) vs NSS-DNS (`/etc/resolv.conf`) queda **implícita, no explícita** en el contenido entregado.

### 2.4 [L38] score 8.4000 · RARO,DEF,PROC,COND,NUM

> | Bug del usuario | Estado tras esta investigación | |---|---| | **1. `V3c=SI` sobre `getnameinfo(127.0.0.1)` es falso positivo** | **Plausible, no confirmado.** El paso 1 sostiene que es una llamada válida, no un error; pero no cierra la cadena NSS→hosts vs NSS→DNS ni la causal en Twisted. | | **2. `SELFTEST_SENDMSG` debería assertar `code_sm==1`, no `code_sm==0`** | **Sin evidencia.** El paso 5, que habría aclarado la firma y el comportamiento, fue omitido. | | **3. `layers=['python-socket','kernel']` en selftest debe ser `['python-socket']` cuando strace no captura** | **Sin evidencia.** El paso 4, que habría aclarado Termux/ptrace, fue omitido. |

### 2.5 [L52] score 7.5000 · RARO,DEF,PROC,NUM

> - **1/8 pasos completados** (12.5% del plan original). - **Fuente del paso 1 es un mirror no autoritativo**, no `docs.python.org`. - **Cero verificación** de la cadena causal Twisted/Scrapy ni de Termux. - **Cero verificación** de `sendmsg` ni de `ipaddress` vs `startswith`. - Este informe **no autoriza** ningún patch a `dns_probe_v3.3.py`. Solo aporta el punto de partida para re-ejecutar la investigación con los pasos faltantes.

### 2.6 [L46] score 7.3000 · RARO,DEF,PROC,NUM

> **No aplicar los 3 patches todavía.** La auditoría del usuario es plausible pero se apoya en inferencia, no en fuente autoritativa + cadena causal + traza. Para cerrarla honestamente, hace falta re-ejecutar los pasos a1, a2, a3 y 5 (mínimo). Sin esos, aplicar los patches sería **simulación**, exactamente lo que el protocolo Hades prohíbe.

### 2.7 [L48] score 7.1000 · RARO,DEF,COND,NUM

> **Lo único que sí se puede afirmar con evidencia parcial:** `getnameinfo(('127.0.0.1', <port>))` es una llamada válida de la API, no un error de uso. Eso es insuficiente para declarar V3c "falso positivo" con la contundencia del usuario, pero es suficiente para justificar la sospecha y abrir la investigación formal.

### 2.8 [L5] score 7.0000 · RARO,PROC,COND,NUM

> Solo se completó **1 de 8 pasos** del plan original. El presupuesto de contexto se agotó antes de verificar las fuentes autoritativas y las cadenas causales. **Este informe no cierra la pregunta**; solo aporta la evidencia parcial del paso 1 y enumera explícitamente los huecos que quedaron sin cubrir.

### 2.9 [L1] score 5.4000 · RARO,NUM,ESTRUCT

> # Auditoría DNS `dns_probe_v3.3` — Validación parcial de los 3 falsos positivos

### 2.10 [L7] score 4.5884 · RARO,PROC,NUM,ESTRUCT

> ## Hallazgo del paso 1 (único paso completado)

### 2.11 [L21] score 3.7000 · RARO,NUM,ESTRUCT

> ## Huecos que quedaron sin cubrir (10 pasos omitidos)

### 2.12 [L9] score 3.2000 · RARO

> **Fuente:** `runebook.dev` (mirror no autoritativo de `docs.python.org`) — [Mastering socket.getnameinfo()](https://runebook.dev/en/docs/python/library/socket/socket.getnameinfo)

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L9) score 3.2000 · RARO — **Fuente:** `runebook.dev` (mirror no autoritativo de `docs.python.org`) — [Mastering socket.getnameinfo()](https://runebook.dev/en/docs/python/library/socket/socket.getnameinfo)
- (L11) score 1.0252 · RARO — **Hechos verificados en esa fuente:**

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L5] Solo se completó **1 de 8 pasos** del plan original. El presupuesto de contexto se agotó antes de verificar las fuentes autoritativas y las cadenas causales. **Este informe no cierra la pregunta**; solo aporta la evidencia parcial del paso 1 y enumera explícitamente los huecos que quedaron sin cubrir.
2. [L7] ## Hallazgo del paso 1 (único paso completado)
3. [L19] La hipótesis del usuario — *"V3c=SI sobre `getnameinfo(('127.0.0.1', 9050))` es un falso positivo porque el kernel resuelve loopback vía `/etc/hosts`, no vía resolutor externo"* — **queda sostenida pero NO confirmada** por el paso 1. La fuente es un mirror, no la doc oficial; y no hay evidencia de la cadena causal en Scrapy/Twisted.
4. [L23] | # | Hueco | Impacto en la conclusión | |---|---|---| | a1 | `https://docs.python.org/3/library/socket.html` no fetcheado | Sin fuente autoritativa de `getnameinfo`; el paso 1 se apoya en un mirror | | a2 | ¿Por qué Twisted/Scrapy invoca `getnameinfo(('127.0.0.1', port))`? | Sin cadena causal; V3c queda como inferencia, no traza | | a3 | ¿Termux tiene `/etc/hosts` con `127.0.0.1 localhost`? | Sin confirmación de que el falso positivo sea sistemático en ese host | | 2 | Duplicado de a2 (Twisted peer resolution) | — | | 3 | Duplicado de a1 (docs.python.org ancla) | — | | 4 | ¿Termux/Android sin root soporta `strace`/`ptrace_scope`? | Sin confirmación de que V8=UNK en Termux es frontera honesta vs bug | | 5 | Firma exacta de `sendmsg(buffers, ancdata, flags, address)` y comportamiento con `OSError` | Sin confirmar que `code_sm==0` en `SELFTEST_SENDMSG` sea incorrecto (debería ser `code_sm==1` si el spider de prueba simula fuga) | | 6 | Patrón correcto de aserción de fuga esperada en selftest | Sin base documentada para el patch propuesto de `code_sm` | | 7 | Clasificación correcta de `::1`, `0.0.0.0`, IPv6 loopback en `classify_name` | Sin confirmar que el fix conceptual (solo IPs externas cuentan) sea correcto para todos los loopbacks | | 8 | `ipaddress.ip_address().is_loopback/.is_unspecified` como patrón robusto | Sin confirmar que el patrón alternativo (`sta
5. [L38] | Bug del usuario | Estado tras esta investigación | |---|---| | **1. `V3c=SI` sobre `getnameinfo(127.0.0.1)` es falso positivo** | **Plausible, no confirmado.** El paso 1 sostiene que es una llamada válida, no un error; pero no cierra la cadena NSS→hosts vs NSS→DNS ni la causal en Twisted. | | **2. `SELFTEST_SENDMSG` debería assertar `code_sm==1`, no `code_sm==0`** | **Sin evidencia.** El paso 5, que habría aclarado la firma y el comportamiento, fue omitido. | | **3. `layers=['python-socket','kernel']` en selftest debe ser `['python-socket']` cuando strace no captura** | **Sin evidencia.** El paso 4, que habría aclarado Termux/ptrace, fue omitido. |
6. [L46] **No aplicar los 3 patches todavía.** La auditoría del usuario es plausible pero se apoya en inferencia, no en fuente autoritativa + cadena causal + traza. Para cerrarla honestamente, hace falta re-ejecutar los pasos a1, a2, a3 y 5 (mínimo). Sin esos, aplicar los patches sería **simulación**, exactamente lo que el protocolo Hades prohíbe.
7. [L52] - **1/8 pasos completados** (12.5% del plan original). - **Fuente del paso 1 es un mirror no autoritativo**, no `docs.python.org`. - **Cero verificación** de la cadena causal Twisted/Scrapy ni de Termux. - **Cero verificación** de `sendmsg` ni de `ipaddress` vs `startswith`. - Este informe **no autoriza** ningún patch a `dns_probe_v3.3.py`. Solo aporta el punto de partida para re-ejecutar la investigación con los pasos faltantes.

### 4.1 Precondiciones

- [L5] Solo se completó **1 de 8 pasos** del plan original. El presupuesto de contexto se agotó antes de verificar las fuentes autoritativas y las cadenas causales. **Este informe no cierra la pregunta**; solo aporta la evidencia parcial del paso 1 y enumera explícitamente los huecos que quedaron sin cubrir.
- [L13] 1. `socket.getnameinfo(('127.0.0.1', 80), flags)` es una **llamada válida y canónica** de la API. El artículo la usa como **ejemplo principal** de reverse lookup, no como caso de error. 2. Con `flags=0` (default), `getnameinfo` **puede devolver la forma numérica** (`'1.2.3.4'`) sin lanzar excepción si la name lookup falla. Esto significa que **un `getnameinfo` registrado por el wrapper no implica por sí mismo una consulta a resolutor externo**. 3. El artículo **no especializa** el warning genérico sobre "DNS queries" para loopback. La distinción NSS-files (`/etc/hosts`) vs NSS-DNS (`/etc/resolv.conf`) queda **implícita, no explícita** en el contenido entregado.
- [L19] La hipótesis del usuario — *"V3c=SI sobre `getnameinfo(('127.0.0.1', 9050))` es un falso positivo porque el kernel resuelve loopback vía `/etc/hosts`, no vía resolutor externo"* — **queda sostenida pero NO confirmada** por el paso 1. La fuente es un mirror, no la doc oficial; y no hay evidencia de la cadena causal en Scrapy/Twisted.
- [L23] | # | Hueco | Impacto en la conclusión | |---|---|---| | a1 | `https://docs.python.org/3/library/socket.html` no fetcheado | Sin fuente autoritativa de `getnameinfo`; el paso 1 se apoya en un mirror | | a2 | ¿Por qué Twisted/Scrapy invoca `getnameinfo(('127.0.0.1', port))`? | Sin cadena causal; V3c queda como inferencia, no traza | | a3 | ¿Termux tiene `/etc/hosts` con `127.0.0.1 localhost`? | Sin confirmación de que el falso positivo sea sistemático en ese host | | 2 | Duplicado de a2 (Twisted peer resolution) | — | | 3 | Duplicado de a1 (docs.python.org ancla) | — | | 4 | ¿Termux/Android sin root soporta `strace`/`ptrace_scope`? | Sin confirmación de que V8=UNK en Termux es frontera honesta vs bug | | 5 | Firma exacta de `sendmsg(buffers, ancdata, flags, address)` y comportamiento con `OSError` | Sin confirmar que `code_sm==0` en `SELFTEST_SENDMSG` sea incorrecto (debería ser `code_sm==1` si el spider de prueba simula fuga) | | 6 | Patrón correcto de aserción de fuga esperada en selftest | Sin base documentada para el patch propuesto de `code_sm` | | 7 | Clasificación correcta de `::1`, `0.0.0.0`, IPv6 loopback en `classify_name` | Sin confirmar que el fix conceptual (solo IPs externas cuentan) sea correcto para todos los loopbacks | | 8 | `ipaddress.ip_address().is_loopback/.is_unspecified` como patrón robusto | Sin confirmar que el patrón alternativo (`sta
- [L38] | Bug del usuario | Estado tras esta investigación | |---|---| | **1. `V3c=SI` sobre `getnameinfo(127.0.0.1)` es falso positivo** | **Plausible, no confirmado.** El paso 1 sostiene que es una llamada válida, no un error; pero no cierra la cadena NSS→hosts vs NSS→DNS ni la causal en Twisted. | | **2. `SELFTEST_SENDMSG` debería assertar `code_sm==1`, no `code_sm==0`** | **Sin evidencia.** El paso 5, que habría aclarado la firma y el comportamiento, fue omitido. | | **3. `layers=['python-socket','kernel']` en selftest debe ser `['python-socket']` cuando strace no captura** | **Sin evidencia.** El paso 4, que habría aclarado Termux/ptrace, fue omitido. |
- [L48] **Lo único que sí se puede afirmar con evidencia parcial:** `getnameinfo(('127.0.0.1', <port>))` es una llamada válida de la API, no un error de uso. Eso es insuficiente para declarar V3c "falso positivo" con la contundencia del usuario, pero es suficiente para justificar la sospecha y abrir la investigación formal.

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

- [L19] La hipótesis del usuario — *"V3c=SI sobre `getnameinfo(('127.0.0.1', 9050))` es un falso positivo porque el kernel resuelve loopback vía `/etc/hosts`, no vía resolutor externo"* — **queda sostenida pero NO confirmada** por el paso 1. La fuente es un mirror, no la doc oficial; y no hay evidencia de la cadena causal en Scrapy/Twisted.
- [L23] | # | Hueco | Impacto en la conclusión | |---|---|---| | a1 | `https://docs.python.org/3/library/socket.html` no fetcheado | Sin fuente autoritativa de `getnameinfo`; el paso 1 se apoya en un mirror | | a2 | ¿Por qué Twisted/Scrapy invoca `getnameinfo(('127.0.0.1', port))`? | Sin cadena causal; V3c queda como inferencia, no traza | | a3 | ¿Termux tiene `/etc/hosts` con `127.0.0.1 localhost`? | Sin confirmación de que el falso positivo sea sistemático en ese host | | 2 | Duplicado de a2 (Twisted peer resolution) | — | | 3 | Duplicado de a1 (docs.python.org ancla) | — | | 4 | ¿Termux/Android sin root soporta `strace`/`ptrace_scope`? | Sin confirmación de que V8=UNK en Termux es frontera honesta vs bug | | 5 | Firma exacta de `sendmsg(buffers, ancdata, flags, address)` y comportamiento con `OSError` | Sin confirmar que `code_sm==0` en `SELFTEST_SENDMSG` sea incorrecto (debería ser `code_sm==1` si el spider de prueba simula fuga) | | 6 | Patrón correcto de aserción de fuga esperada en selftest | Sin base documentada para el patch propuesto de `code_sm` | | 7 | Clasificación correcta de `::1`, `0.0.0.0`, IPv6 loopback en `classify_name` | Sin confirmar que el fix conceptual (solo IPs externas cuentan) sea correcto para todos los loopbacks | | 8 | `ipaddress.ip_address().is_loopback/.is_unspecified` como patrón robusto | Sin confirmar que el patrón alternativo (`sta
- [L13] 1. `socket.getnameinfo(('127.0.0.1', 80), flags)` es una **llamada válida y canónica** de la API. El artículo la usa como **ejemplo principal** de reverse lookup, no como caso de error. 2. Con `flags=0` (default), `getnameinfo` **puede devolver la forma numérica** (`'1.2.3.4'`) sin lanzar excepción si la name lookup falla. Esto significa que **un `getnameinfo` registrado por el wrapper no implica por sí mismo una consulta a resolutor externo**. 3. El artículo **no especializa** el warning genérico sobre "DNS queries" para loopback. La distinción NSS-files (`/etc/hosts`) vs NSS-DNS (`/etc/resolv.conf`) queda **implícita, no explícita** en el contenido entregado.

## 5. Vacios declarados

- Sin criterios de medicion.

