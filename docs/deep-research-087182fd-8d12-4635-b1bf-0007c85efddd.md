# EVIDENCE — HARVIS MOBILE

## 1. Metadatos

Fecha de investigación: 2026-12-15 | Fuentes consultadas: 2 primarias leídas ([github.com/termux/termux-api](https://github.com/termux/termux-api); intento fallido wiki.termux.com) | Filas: CONFIRMADO 3 / INFERIDO 3 / NO CONFIRMADO 6 / NO EJECUTADO 3

## 2. Entorno declarado

Dispositivo/arquitectura asumidos: Android ARM64, sin root | Versión Android asumida: 12–15 (no verificada) | Termux asumido: app principal + Termux:API | NO se pudo verificar: versión exacta de Python en Termux, sintaxis de comandos termux-api, restricciones Android de micrófono/background, rutas y scoped storage, comportamiento SQLite WAL en almacenamiento Termux, herramientas de análisis, medición RSS.

## 3. Tabla de evidencia

| ID ↕▾ | Pregunta ↕▾ | Hallazgo ↕▾ | Fuente (URL) ↕▾ | Fecha ↕▾ | Cita ↕▾ | Estado ↕▾ |
|---|---|---|---|---|---|---|
| −E1 | Versión de Python en Termux hoy y baseline RSS de `python3 -c pass` en ARM64 | No obtenido. La página del Wiki está protegida por Anubis 1.25.0 (desafío anti-bot) y no sirvió contenido. El repo termux-packages no se consultó por agotamiento de presupuesto. | https://wiki.termux.com/wiki/Python (solo challenge) | 2026-12-15 | "Making sure you're not a bot! ... This website is running Anubis version `1.25.0`." | NO CONFIRMADO |
| E2 | Sintaxis y flags de `termux-microphone-record`: inicio, parada, formato, duración máxima, bloqueo | No obtenido. El README de termux/termux-api no documenta sintaxis por comando; los scripts cliente viven en termux/termux-api-package, no consultado. | https://github.com/termux/termux-api | 2026-12-15 | "Client scripts which processes command line arguments before calling the `termux-api` helper binary are available in the [termux-api package](https://github.com/termux/termux-api-package)." | NO CONFIRMADO |
| E3 | Sintaxis de `termux-tts-speak`: rate, pitch, stream, lenguaje, retorno, bloqueo | No obtenido. Misma razón que E2. | https://github.com/termux/termux-api | 2026-12-15 | (ver cita E2) | NO CONFIRMADO |
| E4 | Sintaxis de `termux-battery-status`, `termux-notification`, `termux-toast` | No obtenido. Misma razón que E2. | https://github.com/termux/termux-api | 2026-12-15 | (ver cita E2) | NO CONFIRMADO |
| E5 | Paquetes exactos de Termux y si requieren la app Termux:API instalada aparte | Confirmado que Termux:API se compone de (a) app Android `com.termux.api` desde F-Droid, (b) paquete `termux-api` con el binario cliente y scripts. La app debe firmarse con la misma clave que la app principal Termux. Versión upstream del proyecto: v0.54.1. | https://github.com/termux/termux-api | 2026-12-15 | "Latest version is `v0.54.1`. Termux:API application can be obtained from F-Droid... this app needs to be signed with the same key as the main Termux app for permissions to work." | CONFIRMADO (parcial: falta nombre exacto del paquete `termux-api` en repo apt) |
| E6 | Restricciones reales de micrófono y ejecución en segundo plano en Android 12–15 sin root | No obtenido. developer.android.com no consultado (pasos 8–9 omitidos por presupuesto). | — | 2026-12-15 | — | NO CONFIRMADO |
| E7 | Rutas accesibles: `$PREFIX`, `$HOME`, `/sdcard` bajo scoped storage; symlinks | No obtenido. Wiki Termux bloqueado por Anubis; Termux-setup-storage no consultado (pasos 10–11 omitidos). | — | 2026-12-15 | — | NO CONFIRMADO |
| E8 | `sqlite3` + WAL en almacenamiento Termux: disponibilidad, bloqueos, durabilidad | No obtenido. sqlite.org y docs.python.org no consultados (pasos 12–13, 16 omitidos). | — | 2026-12-15 | — | NO CONFIRMADO |
| E9 | Herramientas de análisis disponibles en Termux: `shellcheck`, `bash -n`, linters | No obtenido. Paso 14 omitido. | — | 2026-12-15 | — | NO CONFIRMADO |
| E10 | Medición de RSS sin root: `/proc/<pid>/status`, `ps -o rss`, unidades y precisión | No obtenido. Paso 15 omitido. | — | 2026-12-15 | — | NO CONFIRMADO |
⚙

## 4. Conflictos detectados

- Supuesto del contrato §2 ("wiki.termux.com — Termux Wiki: paquetes, termux-api, rutas, $PREFIX, limitaciones") contradicho por evidencia: wiki.termux.com sirve un desafío Anubis 1.25.0 y no entrega contenido a fetches automatizados. Impacto: E1, E5 (parte wiki), E7, E9, E10 no pueden cerrarse vía Wiki; deben obtenerse de repositorios upstream o salida en dispositivo.
- Supuesto implícito de que el README de termux/termux-api documenta la sintaxis de cada comando: contradicho; el propio README remite a termux/termux-api-package. Impacto: E2, E3, E4 requieren fetch de ese segundo repositorio.
- Objetivo de diseño 15 MiB RSS no evaluable: no se midió baseline (E1). Impacto: §4 del protocolo exige declarar conflicto y reformular como delta sobre baseline; no hay dato para hacerlo.

## 5. DECISIONES

- Versión objetivo de Python: NO CONFIRMADO — sin fuente primaria; no se puede fijar sintaxis mínima. Alternativa conservadora provisional: sintaxis Python 3.8+ (solo stdlib), sujeta a revisión cuando E1 se cierre.
- Modo de audio: NO CONFIRMADO — sin sintaxis de `termux-microphone-record`; no se puede decidir bloqueante vs no bloqueante ni timeout. Alternativa conservadora: asumir invocación con timeout externo y sin flags no verificados.
- Estrategia de concurrencia: INFERIDO — un solo usuario/dispositivo y stdlib permiten un solo hilo de audio con cola acotada; no verificable contra comportamiento real de Termux:API.
- Persistencia: NO CONFIRMADO — WAL y `busy_timeout` no verificados en almacenamiento Termux. Alternativa conservadora: sqlite3 stdlib con `PRAGMA journal_mode` consultado en tiempo de ejecución y `busy_timeout` fijado empíricamente en dispositivo.
- Alcance degradado: quedan fuera por falta de evidencia las integraciones que dependan de flags no confirmados de Termux:API (E2–E4) y cualquier promesa de ejecución en segundo plano en Android 12–15 (E6).
- Integración de dispositivo: CONFIRMADO que requiere app Termux:API (F-Droid) + paquete `termux-api`, misma clave de firma; el mecanismo es `termux-api` binario → `am broadcast` → `TermuxApiReceiver` con `socket_input`/`socket_output`.

## 6. Alternativas descartadas

1. Usar wiki.termux.com como fuente primaria de versiones/rutas — descartada: Anubis 1.25.0 bloquea el fetch (evidencia directa del paso 2).
2. Obtener sintaxis de comandos desde el README de termux/termux-api — descartada: el README no la contiene y remite a termux-api-package.
3. Buscar vía DuckDuckGo/Bing para localizar fuentes — descartada en esta ejecución: proveedores devolvieron anti-bot challenge o cero resultados (pasos 5 y 6).

## 7. Pendientes que requieren dispositivo

- `python3 --version` → versión exacta de Python en Termux → desbloquea E1 (sintaxis permitida).
- `python3 -c pass & pid=$!; sleep 1; grep VmRSS /proc/$pid/status; wait $pid` → baseline RSS en KiB → desbloquea reformulación del objetivo de memoria (§4).
- `termux-microphone-record -h` (o lectura de `$PREFIX/bin/termux-microphone-record`) → flags vigentes → desbloquea E2 y el adaptador STT/timeouts.
- `termux-tts-speak -h` → flags rate/pitch/stream/language y comportamiento de retorno → desbloquea E3.
- `termux-battery-status; termux-notification -h; termux-toast -h` → sintaxis y salida → desbloquea E4.
- `pkg show termux-api` y `pkg show python` → versiones de paquete instalables → complementa E5/E1.
- `echo $PREFIX; echo $HOME; ls -ld /sdcard; readlink -f /sdcard` → rutas reales y symlinks → desbloquea E7.
- `sqlite3 --version` y prueba `PRAGMA journal_mode=WAL; PRAGMA busy_timeout;` en `$HOME` y en `/sdcard` → desbloquea E8.
- `command -v shellcheck; bash -n --version` → herramientas de análisis → desbloquea E9.
- `ps -o rss,pid,comm -p $$; grep VmRSS /proc/$$/status` → unidades y precisión de RSS → desbloquea E10.

## 8. Riesgos residuales

- Ninguna cifra de memoria puede publicarse: no hay baseline medido ni comandos ejecutados.
- La compatibilidad con Android 12–15 sin root no puede afirmarse ni negarse con la evidencia disponible (E6 sin fuente).
- La contención de rutas (`security.py`) no puede diseñarse contra rutas reales hasta cerrar E7.
- La durabilidad de SQLite en almacenamiento Termux (posible FUSE/scoped storage) no está verificada; WAL podría degradarse.
- El uso de Termux:API depende de que la app y el paquete estén correctamente firmados e instalados; no se verificó el nombre exacto del paquete en el repo apt.
- Quedaron sin cubrir por presupuesto: E1 (fuente alternativa), E6, E7, E8, E9, E10 y la verificación de versión de releases de termux-api.
