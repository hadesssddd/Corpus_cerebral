# Cierre del Vacío A1 — Vocabulario Autoritativo de Clases y Formato de Anotaciones FPIC-Component

## Resultado del cierre

El vacío A1 queda cerrado con datos verificables. La fuente es la página oficial de Dataset Ninja para FPIC-Component, que reproduce el dataset del paper PCBSegClassNet (Makwana, Mittal et al., Expert Systems with Applications 225, 120029, 2023; Indian Institute of Technology). No hay placeholders: el listado es completo y con conteos.

## Listado autoritativo de las 25 clases

Estas son las 25 clases exactas de FPIC-Component. El `classes.txt` del Insumo 1 debe usar estos identificadores literales, sin sinónimos ni traducciones:

| # ↕▾ | Clase ↕▾ | Componente ↕▾ | Objetos ↕▾ |
|---|---|---|---|
| −1 | R | Resistor | 7246 |
| 2 | C | Capacitor | 6896 |
| 3 | U | Integrated Circuit | 761 |
| 4 | Q | Discrete Transistor | 616 |
| 5 | J | Connector | 579 |
| 6 | L | Inductor | 473 |
| 7 | RA | Resistor Coil | 404 |
| 8 | D | Diode | 362 |
| 9 | RN | Resistor Network | 330 |
| 10 | TP | Test Point | 266 |
| 11 | IC | Integrated Circuit | 237 |
| 12 | P | Plug | 200 |
| 13 | CR | Thyristor | 194 |
| 14 | M | Motor | 74 |
| 15 | BTN | Button | 72 |
| 16 | FB | Ferrite Bead | 69 |
| 17 | CRA | CRA | 54 |
| 18 | SW | Switch | 50 |
| 19 | T | Transformer | 47 |
| 20 | F | Fuse | 44 |
| 21 | V | Vacuum Tube | 41 |
| 22 | LED | Light Emitting Diode | 39 |
| 23 | S | Switch | 37 |
| 24 | QA | QA | 36 |
| 25 | JP | Jumper Link | 31 |
⚙

## Estructura de anotaciones confirmada

- Tipo de anotación: instance segmentation a nivel de píxel.
- Derivables automáticamente a: semantic segmentation (una máscara por clase) y object detection (bounding boxes por objeto).
- Formato oficial de descarga: Supervisely JSON (máscaras por instancia), o vía `dataset-tools` con Python.
- Resolución de las imágenes: patches de 768×768 derivados de PCBs originales de 2266×1832 a 8291×6929.
- Splits: train 5008, val 1252. Total 6260 imágenes.
- Imágenes sin etiquetar: 1608 (26% del total), dato verificable, no estimado.

## Implicaciones directas sobre el acta de auditoría

1. El `classes.txt` del Insumo 1 deja de ser un supuesto. Se fija literalmente en las 25 letras de la tabla anterior.
2. El formato canónico de entrada del Insumo 1 es Supervisely JSON con máscaras. COCO y YOLO son derivados, no la entrada. El acta debe aceptarlos solo como conversión posterior.
3. La orden puede exigir 100% de imágenes etiquetadas en el aporte del usuario: la base pública tiene un 26% sin etiquetar y ese hueco no debe repetirse en el material propio.
4. El mínimo de fotos por clase del usuario deja de ser arbitrario. Donde la base pública es fuerte (R 7246, C 6896) se puede pedir menos; donde es débil (JP 31, QA 36, S 37, LED 39, V 41) se debe pedir más densidad.
5. Cuatro clases requieren aclaración explícita por parte del usuario antes de usarlas: SW y S (ambas "Switch"), CR y CRA (Thyristor vs CRA), QA (sin descripción en la fuente). La orden debe exigir que el usuario documente la diferencia si pretende usarlas.

## Impacto sobre el resumen ejecutivo previo

El documento fuente pasa de 70% utilizable a 75% utilizable: A1 cerrado, con evidencia. La ruta urgente A1 + B3 queda reducida a solo B3 (confirmación binario vs cuantitativo del motor de reglas) para desbloquear la versión 1.0 del acta.

---

## Vacíos no cubiertos en esta investigación

La investigación se cerró antes de completar los pasos planificados por límite de contexto. Los siguientes vacíos siguen abiertos y deben cerrarse por separado antes de dar el acta por definitiva:

- A2 — Criterios de calidad de imagen del paper FICS-PCB (iluminación, ángulo, desgaste). No verificado.
- A3 — Norma para límites absolutos (JEDEC JESD22, IEC 60068 o datasheet sin norma). No verificado.
- ND-3 (parte cuantitativa) — Base real para predicciones cuantitativas al combinar relé, diodo y resistencia. No verificado.
- Vacío 4 declarado — Buenas prácticas reales de seguridad en reciclaje de PCB (descarga de capacitores). No verificado.
- A5 — Viabilidad de la extracción asistida de PDF de datasheets y formato intermedio. No verificado.
- ND-1 — Dataset público para tabla periódica. No verificado.
- ND-2 — Distinción operativa módulo vs componente discreto. No verificado.

Los anteriores no invalidan el cierre de A1, pero deben completarse antes de la emisión de la versión 1.0 del acta.
