# CHANGELOG — V17-APEX-SEALED-R8 → V17-APEX-SEALED-R8 + VIS (R8-VIS)

**Base**: 1783 líneas → **R8-VIS**: 1868 líneas (Δ=**+85 exacto**: menú 17→99 printf, cabecera +3).
`bash -n` rc=0 · shellcheck 6 warnings (R8) = 6 (VIS), cuerpos idénticos (el diff normalizado
sólo difiere en la ruta del archivo) · **2 hunks exactos** (`DIFF_R8_a_R8VIS.txt`):
`insert@7-9` (comentario de cabecera) + `replace@1615-1713` (bloque de despliegue del menú).

**Alcance**: 100% estético — personalización visual del menú interactivo (pedido del usuario:
"mejora sólo estética y visual, personalizada, sin romper nada, exacta como el ejemplo
FME_vΩ_MAXIMA"). Cero cambios de lógica: dispatcher (`case` 1-76/77-82/0), audio, sensores,
lock, cleanup y CLI intactos — verificado por hunk-diff (V4) + banco de combate 30/30 ×2.

## Paleta aplicada (según especificación del usuario)

| Elemento | Color | Código ANSI | Conteo verificado (V6) |
|----------|-------|-------------|------------------------|
| Marcos ═/─ (4), título + VOL (1), colas de frecuencia de los 76 ítems | 🟢 Verde | `\033[1;32m` | **81** (4+1+76) |
| Categorías/creadores: 13 categorías (SCHUMANN_PURO ×3) + [SISTEMA] + [NÚCLEO] | 🔵 Azul | `\033[1;34m` | **17** (15+2) |
| Números de selección 1-76 | 🟡 Amarillo | `\033[1;33m` | **76** |
| `0) SALIR` | 🔴 Rojo | `\033[1;31m` | **1** |
| Reset de color | — | `\033[0m` | **175** (81+17+76+1) |

## Cambios (2 hunks — nada más tocado)

| ID | Ubicación | Antes | Después | Verificación literal |
|----|-----------|-------|---------|----------------------|
| VIS-1 | Cabecera L7-9 | (sin nota R8-VIS) | 3 líneas de comentario: paleta + "Lógica y dispatcher INTACTOS" | V4 `insert@7-9` |
| VIS-2 | `main_menu()` L1615-1713 | Menú monocromo compacto (17 printf): lista corrida "1) EM I 2) EM II…", sin categorías, sin frecuencias; título `%s %s \| APEX-HARDENED` ($APP $VERSION) | Menú expandido (99 printf): título `🦅 DEPREDADOR⁹⁰ \| FME_vΩ_MAXIMA $VERSION \| VOL: $VOL`, 13 categorías en corchetes, 76 ítems `N) Nombre — Banda X Hz`, líneas [SISTEMA] 78/79/81/82 · [NÚCLEO] 80/77 · `0) SALIR`, marco ═ doble | V4 `replace@1615-1713`; V5 render rc=0; V6 conteos ANSI; V7 números 0-76 únicos; V8b/c mapeo dispatcher 76/76; V9 columna '—' única (col 36) |

## Decisiones de diseño (fieles al ejemplo + a la paleta textual del usuario)

1. **Título con `$VERSION` real** ("V17-APEX-SEALED-R8") — NO se inyectó el sufijo
   "-APEX-TONE-REAL-HARDENED" del script ajeno (FME v110.8): falsificar la cadena de versión
   rompería la trazabilidad con `--selftest` (banner) y el JSON (`"version"`). El branding
   `🦅 DEPREDADOR⁹⁰ | FME_vΩ_MAXIMA` se adopta del ejemplo, en verde (color principal).
2. **VOL en verde**: la especificación de paleta del usuario dice "Verde: bordes, frecuencias
   y estado VOL" (el borrador del parche lo ponía en amarillo — se corrigió según la
   especificación). `$VOL` sigue siendo `readonly` (NB4): el menú sólo lo lee.
3. **[SISTEMA]/[NÚCLEO] en azul**: la especificación los lista bajo Azul ("Categorías/
   Creadores ([HYATT], [BOTIA], [SISTEMA]"); el borrador del parche usaba cian (1;36), color
   fuera de la paleta de 4. Corregido a 1;34.
4. **Ítem #7 "Alquimia Secuencia — Secuencia"**: la cola replica literalmente el ejemplo del
   usuario (el vector real es Delta 3 Hz binaural 396→399 — intacto en el dispatcher y
   verificable con `--audit 7`). Exención documentada en V8c.
5. **Solfeggio 61-67 → "— Out_of_Range 0 Hz"**: es el band real del TSV (modo `pure`, L=R);
   idéntico al ejemplo.
6. **Sin línea [DOSSIER]**: en el script ajeno son opciones 41-46; aquí 41-46 son programas
   cerebrales (Theta/Alpha Tremolo). Añadirla mostraría opciones inexistentes. Sistema/Núcleo
   = 77-82 reales de este script (Tono Libre, Analítica, Auditar, Constructor, Reanudar,
   Playlist).
7. **Números de sistema (77-82) sin color**, como en el ejemplo: el amarillo queda reservado
   a la selección 1-76 (especificación: "Amarillo: Números de selección (1-76)").

## No-bugs preservados (prohibido tocar — verificado intacto)

- `readonly VOL` (NB4) — el título sólo lo lee; sin `set -e` issues (printf protegido).
- Dispatcher `case` 1-76 con `check_band_coherence`/`run_audio` — líneas idénticas
  (V4: cero hunks fuera de cabecera/menú).
- `SOX_VERSION_OK` 14.4.1 (NB3), LFO cuadrado (M1), B3, umbral EARLY_EXIT realtime —
  intactos (banco 30/30 ×2, incl. T-Q DSP real).
- Versión `V17-APEX-SEALED-R8` sin cambio: banner de selftest, JSON y grep del checklist
  (Bloque H) siguen cuadrando — el VIS se documenta en cabecera y en este archivo.

## Outputs literales (re-ejecutados en esta entrega)

1. `python3 scripts/verify_menu_vis.py` → **21 checks, 0 FAIL → APTO**
   (`VERIFY_MENU_VIS_output.txt`):
   - V1 `bash -n` rc=0 · V2 1783→1868 (Δ=85) · V3 prompt intacto y único.
   - V4 hunks `[insert@7-9, replace@1615-1713]`, `fuera=[]` (cero toques de lógica).
   - V5 render real (`./echok.sh` con stdin "0") rc=0.
   - V6 verde=81 · azul=17 · amarillo=76 · rojo=1 · reset=175.
   - V7 números 0-76, cada uno exactamente 1 vez.
   - V8a [SISTEMA]/[NÚCLEO]/0) SALIR/[SALIDA — APEX PREDATOR HALT] presentes.
   - V8b dispatcher=76 entradas · V8c colas del menú == dispatcher (banda y offset R-L) 76/76.
   - V9 '—' en columna única [36] (las 76 entradas alineadas).
   - V10a `--list | wc -l` = 77 · V10b `--audit 1` sin LIMPIEZA + "432→454" ·
     V10c `--selftest` 7 PASS / 0 FAIL en **7.73s** (<20s).
2. Checklist A-H re-ejecutado post-VIS: **35 PASS / 0 FAIL** (`CHECKLIST_R8_VIS_output.txt`).
3. Banco de combate: **30 PASS / 0 FAIL × 2 corridas estables, RC=0 ambas**
   (`bank_vis_run1.txt` / `bank_vis_run2.txt`; líneas PASS idénticas entre corridas).
4. shellcheck `-S warning`: R8=6 → VIS=6 (SC2034×3 SC2128×4 SC2154×2 SC2178×1, idénticos;
   el diff normalizado difiere sólo en la ruta del archivo) — **0 warnings nuevos**.
5. Render real del menú: `MENU_VISUAL_preview.txt` (7414 bytes, ANSI incluidos).

## Declaración final

```
Script V17-APEX-SEALED-R8 + VIS (menú colorizado). Cambio 100% estético:
2 hunks (cabecera + despliegue del menú), Δ=+85 líneas, cero toques de
lógica. Funcional intacto: selftest 7/7 en <20s, --list=77, --audit limpio,
banco de combate 30/30 ×2, shellcheck 0 nuevos. Paleta: verde (marcos,
frecuencias, VOL) · azul (categorías) · amarillo (números 1-76) · rojo
(SALIR). Bugs conocidos: 0. Vulnerabilidades conocidas: 0. Listo para
producción.
```
