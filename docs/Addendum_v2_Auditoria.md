# Addendum v2 — Auditoría Predator-SearXNG

**Complementa:** `Informe_Auditoria_HADES_SearXNG` (v1, 26 oct 2026)
**Fecha:** 27 de octubre de 2026
**Evidencia nueva:** `bili.sh` y su salida, `bloquw_A.sh` (solo salida), `verifica_fuga.sh` (pegado, corrupto), y la corrida final con 26 resultados.

**Limitación:** de `bloquw_A.sh` solo tengo la salida, no el script. Las causas que doy abajo se infieren de esa salida.

---

## 1. Correcciones a mi análisis anterior

1. **Dije que el `KeyError: 'duckduckgo'` explicaba los ceros de búsqueda. Era falso.** El traceback es de `/autocompleter` (`searxng.log`, líneas 4–23 y 24–43), no de `/search`. No explica los resultados vacíos. Retiro esa afirmación de S-01 en el informe v1.
2. **Dije que el `bilibili` mataba SearXNG.** Tampoco. Ver N-06.
3. **Dije que la causa del cero de búsqueda era un timeout.** No se sostuvo, y no tengo una causa aislada.

---

## 2. Estado de hallazgos v1

| ID | Estado | Motivo |
|---|---|---|
| P-02 / S-01 (buscador sin resultados) | **Mejorado, causa no aislada** | Tras reinicio limpio y `bilibili` desactivado: `Buscando 'test'... 26 resultados` con Tor activo. No sé qué cambio lo arregló: se cambiaron tres cosas a la vez. |
| P-01 (anonimato no probado) | **Sigue abierto** | Ninguna prueba válida de fuga. `bloquw_A.sh` no es prueba (N-01). |
| S-02 (log truncado con `>`) | **Sigue presente** | `start-searxng.sh` L29 sigue con `>`. |
| P-07 (`limiter.toml`) | Sin cambio | El log de `botdetection` sigue ahí; no se corrigió el documento. |
| F-06 (scripts pegados) | **Confirmado de nuevo** | `verifica_fuga.sh` llegó corrupto (N-09). |

**Lo que sí quedó probado en el dispositivo:**
- Tor responde: `IsTor: true` en dos corridas, con IPs distintas (`185.220.100.244`, `192.42.116.47`). Es el enrutamiento de circuitos, no el de SearXNG.
- SearXNG devuelve resultados con Tor encendido: 26 resultados.

**Lo que no está probado:** que con Tor apagado SearXNG no sale en claro.

---

## 3. Hallazgos nuevos

### N-01 — Alta — "PASS ANONIMATO CERTIFICADO" no es válido

**Dónde:** salida de `bloquw_A.sh`, bloque `PRUEBA DE FUGA` (F1–F2).

**Por qué no vale:**
- **Sin control positivo.** No hay ninguna búsqueda con Tor encendido que devuelva resultados en esa corrida. Sin eso, "0 resultados" no significa nada.
- **Cero resultados es ambiguo.** La salida muestra `Resultados obtenidos: 0` y `Motores no responsivos: 5`. Eso es idéntico si Tor bloquea la salida o si los motores no tienen conectividad.
- **No se verificó que Tor se apagara.** En F1 dice `Tor detenido`, pero no comprueba el puerto 9050. Antes, en el paso 2, la misma salida dice `[WARN] Tor no responde en 9050`, y en el paso 3 `Tor API: IsTor true`. Las dos cosas no pueden ser ciertas al mismo tiempo, así que el estado de Tor no es confiable.
- **Posible supervisor.** `timeout: down: tor: 1s, want up` tiene el formato de runit/termux-services. Si Tor está supervisado, `pkill` lo reinicia y la prueba corre con Tor encendido.

**Recomendación:** no usar `bloquw_A.sh` como prueba de anonimato. Usar `verifica_fuga_limpia.sh` (§5).

### N-02 — Alta — El script imprime una calificación que no calculó

**Dónde:** salida de `bloquw_A.sh`, última línea: `Configuración: 10/10 · Anonimato: 10/10`.

**Por qué importa:** el script escribe un 10/10 como texto fijo. No lo deriva de ninguna medición. Es el mismo problema que el "10/10" del documento Predator (P-05), ahora dentro de un script.

**Recomendación:** eliminar esa línea. Un script de prueba devuelve PASS, FAIL o INCONCLUSO, y la calificación sale de esos resultados, nunca al revés.

### N-03 — Media — La prueba negativa usaba una consulta aleatoria

**Dónde:** `verifica_fuga.sh` (versión pegada), función de la prueba negativa: `query "fuga$RANDOM$RANDOM"`.

**Por qué importa:** si Tor está apagado y hay fuga, una consulta aleatoria puede no dar resultados en ningún motor. Entonces la prueba marca PASS aunque haya fuga.

**Corregido en la versión limpia:** la misma consulta (`wikipedia`) para el control y para la prueba negativa.

### N-04 — Media — El alcance de la prueba es solo `/search`

**Dónde:** toda la prueba de fuga consulta `/search?format=json`.

**Qué no cubre:**
- `/autocompleter`, que ya tiene un `KeyError` (`searxng.log`).
- `image_proxy: true` (`settings.yml`, sección `server`).
- Las rutas de resolución de DOI.

**Recomendación:** escribirlo en el documento como alcance explícito. "Sin fuga verificada en /search" es distinto de "sin fuga en SearXNG".

### N-05 — Media — La comprobación del puerto falso-positiva

**Dónde:** `bili.sh`, paso 1: `if netstat -tuln 2>/dev/null | grep -q ":8888" || ss -tuln 2>/dev/null | grep -q ":8888"; then ... fi`.

**Por qué importa:** si `netstat` y `ss` no existen, `2>/dev/null` oculta el error, `grep` no encuentra nada y el script dice `[OK] Puerto 8888 liberado.`. Eso pasó en la corrida: el puerto se marcó libre y después el arranque falló con `Address already in use`.

**Recomendación:** comprobar con `(exec 3<>/dev/tcp/127.0.0.1/8888)`, como en la versión limpia. No depende de herramientas externas.

### N-06 — Media — Diagnóstico equivocado del fallo de arranque

**Dónde:** `bili.sh`, salida del paso 4 y log asociado.

**Qué dice el log:**
- `ERROR:searx.engines: ... bilibili: can't register engine (loading engine failed)`. Es un error registrado, **no fatal**.
- Después: `Serving Flask app 'webapp'`. El proceso sí arrancó.
- Luego: `Address already in use`. Ese fue el fallo real: el puerto 8888 ya estaba ocupado por una instancia anterior.

**Causa raíz de `bilibili`:** falta `tzdata`. El motor hace `ZoneInfo("Asia/Shanghai")` al importarse, y el paso 2 de `bili.sh` no pudo instalar `tzdata`. Sin confirmar la causa exacta de ese fallo, el hecho es que el motor no carga.

**Recomendación:**
```bash
pkg install -y tzdata
python3 -c "from zoneinfo import ZoneInfo; ZoneInfo('Asia/Shanghai'); print('zona OK')"
```
Mantener `bilibili` desactivado es decisión tuya. No afecta la búsqueda.

### N-07 — Media — `bili.sh` reescribe `settings.yml` sin respaldo

**Dónde:** `bili.sh`, paso 2: `yaml.dump(...)` sobre `~/.config/searxng/settings.yml`.

**Por qué importa:** `yaml.dump` quita todos los comentarios del archivo y cambia su formato. Si algo falla a mitad de la escritura, no hay copia.

**Recomendación:** respaldar antes de cualquier cambio automático:
```bash
cp ~/.config/searxng/settings.yml ~/.config/searxng/settings.yml.bak
```

### N-08 — Baja — `fuser -k` y `pkill -9` con patrones amplios

**Dónde:** `bili.sh`: `fuser -k 8888/tcp`, `pkill -9 -f "python.*webapp"`.

**Por qué importa:** matan cualquier proceso que coincida, no solo SearXNG. En localhost el riesgo es bajo, pero el patrón `python.*webapp` puede coincidir con procesos ajenos.

**Recomendación:** matar por PID guardado al arrancar, no por patrón.

### N-09 — Media — `verifica_fuga.sh` llegó corrupto

**Dónde:** el texto pegado en el mensaje: líneas entremezcladas (por ejemplo `echo "== 0. SearX> PORT=9050"` y `"[✓] puerto $PORT cerrado"` dentro de otra línea).

**Por qué importa:** `bash -n` fallaría. Ejecutar un script a medio pegar puede dar resultados que parecen válidos.

**Recomendación:** usar el archivo `verifica_fuga_limpia.sh` del §5, no el pegado.

### N-10 — Informativa — La corrida de 26 resultados prueba funcionamiento, no anonimato

Confirma que el buscador responde con Tor activo. No dice nada sobre lo que pasa con Tor apagado.

---

## 4. Riesgo que no ataqué todavía

`start-searxng.sh` sigue usando `>` en el log (S-02). Cada reinicio borra la evidencia anterior, así que cualquier error de hoy desaparecerá en el siguiente arranque. Es el motivo por el que la primera revisión del log no encontró nada.

---

## 5. Procedimiento para cerrar la prueba de anonimato

Usar `verifica_fuga_limpia.sh` (adjunto). Ya lo probé en el sandbox con un simulador de SearXNG y Tor en cuatro escenarios:

| Escenario simulado | Resultado | Exit |
|---|---|---|
| E1 · Tor se apaga, SearXNG no sale en claro | `PASS` | 0 |
| E2 · Fuga simulada (resultados con Tor apagado) | `FAIL` | 1 |
| E3 · Tor reaparece tras `pkill` (supervisor) | `INCONCLUSO` | 2 |
| E4 · Tor nunca encendido | `INCONCLUSO` | 2 |

Esto prueba la **lógica** del script, no tu SearXNG real. La prueba real es correrlo en tu Termux:

```bash
bash ~/verifica_fuga_limpia.sh; echo "exit=$?"
```

Cómo leer el resultado:
- **exit 0:** sin fuga, con control positivo en la misma corrida. Ya puedes decir "sin fuga verificada en /search".
- **exit 1:** hay fuga. Ese es un hallazgo crítico y no hay que publicar el documento como está.
- **exit 2:** la prueba no concluye. El mensaje dice por qué. No es ni PASS ni FAIL.

Antes de correrlo, respalda la configuración:
```bash
cp ~/.config/searxng/settings.yml ~/.config/searxng/settings.yml.bak
```

---

## 6. Calificación actualizada

| Componente | v1 | v2 | Motivo |
|---|---|---|---|
| Skill DOCX | 8/10 | 8/10 | Sin cambios. |
| Compendio | 3/10 | 3/10 | Sin cambios. |
| Documento Predator | 5/10 | 5/10 | Sigue afirmando anonimato no probado. |
| Despliegue SearXNG | 4/10 | 6/10 | Buscador responde con Tor (26 resultados). Anonimato sigue sin prueba válida. |

**[CALIFICACIÓN FINAL: 6/10]** — Mejoró el buscador. El anonimato sigue sin prueba válida, y el script `bloquw_A.sh` imprime un PASS y un 10/10 que no se calcularon.

**[LECCIÓN CLAVE: un PASS sin control positivo en la misma corrida no prueba nada; si un script escribe una calificación fija, no está midiendo.]**
