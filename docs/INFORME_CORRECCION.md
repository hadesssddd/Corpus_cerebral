# INFORME DE CORRECCIÓN — MISIÓN Rev 9x.Ω-FIX

**Protocolo:** DEPREDADOR⁹⁰ / NÚCLEO HADES vΩ — APEX PREDATOR CONTRACT
**Alcance:** eliminación total y verificable de los 11 defectos catalogados (A-1…D-3)
**Método:** corrección mínima sobre bases byte-idénticas + batería T1–T6 de ejecución real
**Resultado:** **18/18 verificaciones en verde** — `[BATERÍA COMPLETA EN VERDE]`

---

## [6].1 ARTEFACTOS ENTREGADOS (completos y ejecutables)

| # | Artefacto | Ruta | Líneas | bash -n |
|---|-----------|------|--------|---------|
| A | echok.sh (R4 corregido) | `download/echok.sh` | 1223 | OK |
| B | echux2.sh (R2 corregido) | `download/echux2.sh` | 1163 | OK |
| C | Instalador regenerado (heredoc corregido + validador D-1/D-2/D-3) | `download/instalador_echok_corregido.sh` | 817 | OK |
| D | Embebido corregido extraído (inspección) | `download/embebido_extraido_corregido.sh` | 731 | OK |

Evidencia complementaria en `download/evidencia/`: diffs completos
(`evid_diff_R4.txt`, `evid_diff_R2.txt`, `evid_diff_embebido.txt`), log íntegro
de la batería (`bateria_salida.log`) y la batería reproducible
(`bateria_T1_T6.sh`).

**Sello de integridad D-3 (hash de referencia embebido en el instalador):**
`d28af03919743eac131db5875535f502c5f3c9258796098c1c8520b5341d2005`

---

## [6].2 INFORME DE CORRECCIÓN — tabla por defecto

| ID | Ubicación original | Cambio realizado | Prueba validante (salida REAL) |
|----|--------------------|------------------|--------------------------------|
| **A-1** | echok.sh L1157: stub `[78] Analítica no implementada` | Función `analitica_v14()` (L1010–1064): recorre `$LOG_DIR/*/*.csv`, cuenta sesiones por estado de cierre real del esquema CSV (COMPLETED/EARLY_EXIT/AUDIO_ERROR en campo 4; ABORT en campo 7 de filas INTERRUPTED), indicador máximo (campo 3, ignora SIN_SENSOR), top-5 sesiones recientes con ruta completa, bucket "Sin cierre" si aplica. Opción 78 → `78) analitica_v14 ;;` (L1214). `return 0` garantizado incluso con 0 sesiones. | T2-R4 + prueba dedicada con script real en sandbox: **0 sesiones → `[i] Sin sesiones registradas.` RC 0**; **1 sesión → `Sesiones totales : 1 | COMPLETED: 1 | Indicador máximo : 91.0% → <ruta completa>` RC 0** |
| **A-2** | echok.sh L326 (CUSTOM/Tremolo) y L328-331 (bloque Schumann redundante) | Eliminadas las ramas inalcanzables; preservados firma `(l, r, declared)`, cálculo de offset, guard Out_of_Range, advertencia L332-333 y `return 0` final. | T3-R4: **`TOTAL llamadas simuladas: 76 | warnings incoherencia: 0`** |
| **B-1** | echux2.sh get_band L272-278 (H1 7.60–8.10, H2 14.00–14.50, … solapados) | 7 umbrales alineados al canon R4: H1 7.70–7.95, H2 14.20–14.40, H3 20.70–20.90, H4 27.20–27.40, H5 33.70–33.90, H6 38.90–39.10, H7 44.90–45.10. Bandas cerebrales intactas. | T3-R2: **76/76, 0 warnings** (8.0 Hz → Alpha; 14.0 Hz → Beta) |
| **B-2** | echux2.sh get_band imprimía `"Schumann"` genérico; check_band_coherence sin normalización | get_band → `Schumann_H1`; añadida `_normalize_declared_band()` (canon R4, L303–317); check_band_coherence reescrita con contraste real vs normalizado y `return 0` final. Dispatcher y TSV de R2 **sin tocar** (P3): la etiqueta `Schumann` declarada se normaliza en runtime. | T2-R2 + T3-R2: **0 menciones de la etiqueta genérica en get_band; 76/76, 0 warnings** |
| **B-3** | echux2.sh sin TSV_MANIFEST (grep TSV_MANIFEST = 0) | `readonly TSV_MANIFEST` (L32); sync_tsv con preservación por manifiesto (hash coincide → `return 0`) y sellado atómico `hash_tmp → mv -f` (L650–760), mecanismo R4 exacto. | T2-R2: **sello==real: SÍ**; T2-R2-bis: **mtime TSV antes=después, 0 regeneraciones** |
| **B-4** | echux2.sh fallback del sensor con `sleep 0.5` fijo (L337) | Backoff R4 replicado: contador, delay inicial 0.5, ×2 cada 10 ciclos, techo 8 s, awk `printf "%.1f"`; mensaje de log "fallback SIN_SENSOR con backoff" preservado. | T2-R2-ter: **10 líneas con delay=0.5s → 6 líneas con delay=1.0s** (duplicación exacta tras ciclo 10, timestamps en log) |
| **C-1** | Embebido L81, L97, L111 (patrón `(( n > 0 )) && …` terminal) **+ L483 hallado en auditoría de cierre: `auditar_vector`** | Regla de Retorno aplicada a TODA la base embebida: los 3 sitios catalogados + **la 4ª función letal** (`auditar_vector` retornaba 1 al ENCONTRAR el vector → mataba el shell en la opción 79 bajo `set -e`); todos reestructurados a `if/fi` + `return 0` explícito. | T4-a: **menú línea 3 < HALT línea 19, RC 0**; T4-b: **huérfano MUERTO (purgado), 1 mensaje de purga, 1 banner, cero muertes post-purga** |
| **C-2** | Embebido: check_band_coherence definida (L208) con 0 llamadas; 76 `run_audio` directas | 76 opciones cableadas: `check_band_coherence <l> <r> "<banda>";` inmediatamente antes de cada `run_audio`, bandas = canon R4. Constructor con validación cruzada frecuencia-por-frecuencia contra tabla sellada (drift → aborto). | `grep -cE 'check_band_coherence +[0-9.]+ +[0-9.]+ '` → **76**; T3-EMB: **76/76, 0 warnings**; T4: verificación visible en trace antes del vector |
| **D-1** | Instalador L721: grep `DEPREDADOR\|APEX PREDATOR HALT` (falso positivo estructural) | Validador certifica MENÚ REAL: marcador exclusivo del banner `APEX-HARDENED` (≥1 aparición exigida); `APEX PREDATOR HALT` BANEADO como criterio positivo; exit ≠ 0 si el menú no renderiza. | T5-positiva: **RC 0, `[✔] MENÚ VERIFICADO EN EJECUCIÓN REAL`**; T5-negativa-1 (patrón letal inyectado, hash propio): **RC 1, 0 mensajes de éxito, `el MENÚ no renderizó`** |
| **D-2** | Instalador L1: `cat > ~/storage/downloads/echok.sh` sin verificar destino | Verificación de existencia y escritura de `$HOME/storage/downloads` ANTES de escribir; diagnóstico específico ("permiso de almacenamiento Termux no concedido" + remedio `termux-setup-storage`) y exit 1 controlado. chmod 755 y bash -n permanecen tras la escritura. | T5-negativa-2: **RC 1, diagnóstico específico=1, stacktrace crudo=0**; T5-positiva: instalación en directorio válido → RC 0 |
| **D-3** | Instalador sin sello de integridad ni comprobación de herramientas | (i) SHA256 del instalado comparado contra referencia declarada `d28af039…d2005`; discrepancia → abortar con diagnóstico; (ii) `command -v` de chmod/bash/sha256sum/timeout/awk/grep antes de usarlos. | T5-positiva: **`[✔] Integridad verificada (SHA256): d28af039…`**; T5-negativa-3 (1 byte alterado en heredoc de prueba): **RC 1, `INTEGRIDAD COMPROMETIDA`, 0 éxitos** |

---

## [6].3 EVIDENCIA DE EJECUCIÓN (literal — log íntegro en `evidencia/bateria_salida.log`)

```
T1 · SINTAXIS — bash -n sobre los 4 artefactos corregidos
[T1-PASS] bash -n OK: echok.sh
[T1-PASS] bash -n OK: echux2.sh
[T1-PASS] bash -n OK: embebido_extraido_corregido.sh
[T1-PASS] bash -n OK: instalador_echok_corregido.sh

T2 · SMOKE SANDBOX
[T2-R4] RC=0 | banners(BLINDAJE APEX-HARDENED)=3 (min 2) | TSV=76 líneas | 9-campos-tab=76 | sello==real: SÍ | procesos residuales=0
[T2-R2] RC=0 | banners(BLINDAJE APEX-HARDENED)=3 (min 2) | TSV=76 líneas | 9-campos-tab=76 | sello==real: SÍ | procesos residuales=0
[T2-EMB] RC=0 | banners(APEX-HARDENED)=1 (min 1) | TSV=76 líneas | 9-campos-tab=76 | sello==real: SÍ | procesos residuales=0
[T2-R2-bis] RC=0 | mtime TSV antes=1792232935 después=1792232935 | mensajes de regeneración=0
[T2-R2-ter] líneas con delay=0.5s: 10 | con delay=1.0s: 6 (duplicación tras ciclo 10)

T3 · COHERENCIA — 76 llamadas reales × 3 núcleos
[T3] echok.sh → == TOTAL llamadas simuladas: 76 | warnings incoherencia: 0 ==
[T3] echux2.sh → == TOTAL llamadas simuladas: 76 | warnings incoherencia: 0 ==
[T3] embebido_extraido_corregido.sh → == TOTAL llamadas simuladas: 76 | warnings incoherencia: 0 ==

T4 · ARRANQUE EMBEBIDO
[T4-a] RC=0 | línea del menú=3 | línea del HALT=19 | llamadas a cleanup en trace=1
[T4-a-PASS] el menú renderiza ANTES de cualquier salida/cleanup
[T4-b] RC=0 | huérfano: MUERTO (purgado) | mensajes de purga en stderr: 1 | banners de menú: 1
[T4-b-PASS] purga ejecutada y menú operativo después — cero muertes post-purga

T5 · VALIDADOR DEL INSTALADOR (positiva + 3 negativas)
[T5-positiva] RC=0
    [✔] Integridad verificada (SHA256): d28af03919743eac131db5875535f502c5f3c9258796098c1c8520b5341d2005
    [✔] MENÚ VERIFICADO EN EJECUCIÓN REAL (marcador "APEX-HARDENED").
    [✔] INSTALACIÓN COMPLETA: …/home/storage/downloads/echok.sh
[T5-negativa-1] RC=1 | mensajes de éxito=0 | rechazo de menú ausente=1  ← patrón letal C-1 inyectado
[T5-negativa-2 (D-2)] RC=1 | diagnóstico específico=1 | stacktrace crudo=0
[T5-negativa-3 (D-3)] RC=1 | alerta de integridad=1 | éxito=0           ← 1 byte alterado

T6 · BLINDAJE ANSI
[T6] echok.sh | bytes ESC crudos=0 | \033[!=0 | resets \033[0m=48
[T6] echux2.sh | bytes ESC crudos=0 | \033[!=0 | resets \033[0m=47
[T6] embebido_extraido_corregido.sh | bytes ESC crudos=0 | \033[!=0 | resets \033[0m=7
[T6] instalador_echok_corregido.sh | bytes ESC crudos=0 | \033[!=0 | resets \033[0m=17
muestra od -c (COHERENCIA R4): p r i n t f ' \ 0 3 3 [ 1 ; 3 3 m [ ! ]  C O H E R E N C I A : …

RESUMEN: T2 5/5 · T3 3/3 · T4 2/2 · T5 4/4 · T6 4/4 → TOTAL 18/18
[BATERÍA COMPLETA EN VERDE]
```

**Pureza P2/P3 verificada sobre los diffs completos:** 0 líneas del TSV
tocadas en R4 y R2 (tabs 76→76 preservados byte a byte), 0 líneas del
dispatcher de R2 tocadas, único cambio con "run_audio" en el diff de R4 =
comentario documental de la función nueva; escritura atómica, FIFOs, mktemp,
umask 077, traps, terminate_pid, pgrep de usuario, guard de directorio, canon
del daemon y VOL/COH_TH/SAMPLE_RATE/MAX_MODULATION_HZ: **intactos**.

---

## [6].4 TRAZABILIDAD EPISTÉMICA

**[HECHO]**
- Los 11 defectos catalogados fueron corregidos y cada uno queda cubierto por
  al menos una prueba T1–T6 con salida literal (tabla [6].2).
- La auditoría de cierre de C-1 ("TODA la base embebida, no muestras") reveló
  una **4ª función letal no catalogada**: `auditar_vector` terminaba en
  `(( f == 0 )) && printf` → retornaba 1 al ENCONTRAR el vector → bajo
  `set -e` mataba el shell al usar la opción 79 con ID válido. Corregida bajo
  el mandato expreso de C-1.
- Incidente de proceso detectado y corregido: una primera ronda de edición
  expandió tabs→espacios en archivos completos (regresión P3 latente: el TSV
  habría materializado con campos separados por espacios y `auditar_vector`
  con `IFS=$'\t'` habría fallado). La batería lo cazó (`9-campos-tab=0` en la
  primera corrida) y toda la construcción fue rehecha con un aplicador Python
  byte-exacto con verificación `tabs antes == tabs después` por artefacto.
  Lección archivada en el cuaderno: verificar pestañeo de bytes tras cada
  reescritura de archivo, no solo tras ediciones dirigidas.
- Los `printfs` ANSI de los 4 artefactos están bien formados (T6, od -c):
  cero bytes ESC crudos, cero `\033[!`, resets presentes.
- R2 opción 78 y embebido opción 78 continúan como stub de diseño: **no** están
  en los 11 defectos catalogados de [3]; corregirlos habría sido exceder órdenes
  (disciplina de alcance del contrato).
- Hash de referencia D-3 sellado en el instalador:
  `d28af03919743eac131db5875535f502c5f3c9258796098c1c8520b5341d2005`.

**[INFERENCIA]**
- A-1: el contrato decía "campo 8 del CSV" para el estado de sesión; el esquema
  real sellado del CSV pone el cierre en **campo 4** (y ABORT en campo 7 de las
  filas INTERRUPTED que escribe el cleanup). Se implementó la lectura del
  esquema REAL para no inventar métricas — el intento del contrato (categorías
  COMPLETED/EARLY_EXIT/AUDIO_ERROR/ABORT) se respeta al 100%.
- B-4: se añadió una línea de log por ciclo con `ts + delay + ciclo` (R4 solo
  registra el colapso una vez) porque el criterio de aceptación exige "el
  intervalo crece observando los timestamps del log de fallback" — sin ese
  registro la observación sería imposible; el mecanismo de backoff es
  idéntico a R4.
- A-2: el guard `Out_of_Range` de L327 es igualmente inalcanzable (implícito en
  la igualdad de L325) pero **no** fue ordenado eliminarlo: se preservó.
- Instalador: se añadió shebang Termux (el original carecía de él); exigido por
  el diseño D-2/D-3, que require código de verificación ANTES del heredoc.
- Marcador de menú D-1: `APEX-HARDENED` fue verificado como cadena presente
  SOLO en el banner del menú del núcleo embebido (1 ocurrencia en fuente, 0 en
  cleanup).

**[HIPÓTESIS]** — ninguna abierta.

---

## [6].5 CIERRE

[CONFIANZA: alta — 18/18 pruebas de ejecución real en verde, diffs mínimos verificados contra las prohibiciones P1–P7, y la batería cazó y corrigió una regresión latente antes de la entrega; el auditor humano conserva la última palabra.]
