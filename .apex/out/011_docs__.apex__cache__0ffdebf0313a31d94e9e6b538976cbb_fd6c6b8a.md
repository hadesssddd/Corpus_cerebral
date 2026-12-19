# docs/.apex/cache/0ffdebf0313a31d94e9e6b538976cbb5ae99b47a77ac5c465a13413d8f744175.txt

- Unidades analizadas: 16
- Bytes: 4478 · SHA256: `0ffdebf0313a31d94e9e6b538976cbb5ae99b47a77ac5c465a13413d8f744175`
- Score maximo: 9.4000 · PROC=4 COND=4 MED=1 CAUSA=0

## 1. Sintesis extractiva

- (L51) 1
- (L9) Estas son las 25 clases exactas de FPIC-Component
- (L75) Los anteriores no invalidan el cierre de A1, pero deben completarse antes de la emisión de la versión 1.0 del acta.
- (L5) El vacío A1 queda cerrado con datos verificables
- (L65) La investigación se cerró antes de completar los pasos planificados por límite de contexto

## 2. Nucleos rankeados

### 2.1 [L51] score 9.4000 · RARO,DEF,PROC,COND,NUM,ESTRUCT

> 1. El `classes.txt` del Insumo 1 deja de ser un supuesto. Se fija literalmente en las 25 letras de la tabla anterior. 2. El formato canónico de entrada del Insumo 1 es Supervisely JSON con máscaras. COCO y YOLO son derivados, no la entrada. El acta debe aceptarlos solo como conversión posterior. 3. La orden puede exigir 100% de imágenes etiquetadas en el aporte del usuario: la base pública tiene un 26% sin etiquetar y ese hueco no debe repetirse en el material propio. 4. El mínimo de fotos por clase del usuario deja de ser arbitrario. Donde la base pública es fuerte (R 7246, C 6896) se puede pedir menos; donde es débil (JP 31, QA 36, S 37, LED 39, V 41) se debe pedir más densidad. 5. Cuatro clases requieren aclaración explícita por parte del usuario antes de usarlas: SW y S (ambas "Switch"), CR y CRA (Thyristor vs CRA), QA (sin descripción en la fuente). La orden debe exigir que el usuario documente la diferencia si pretende usarlas.

### 2.2 [L9] score 7.8000 · RARO,DEF,PROC,NUM

> Estas son las 25 clases exactas de FPIC-Component. El `classes.txt` del Insumo 1 debe usar estos identificadores literales, sin sinónimos ni traducciones:

### 2.3 [L75] score 6.7000 · RARO,PROC,COND,NUM

> Los anteriores no invalidan el cierre de A1, pero deben completarse antes de la emisión de la versión 1.0 del acta.

### 2.4 [L5] score 6.3000 · RARO,DEF,NUM

> El vacío A1 queda cerrado con datos verificables. La fuente es la página oficial de Dataset Ninja para FPIC-Component, que reproduce el dataset del paper PCBSegClassNet (Makwana, Mittal et al., Expert Systems with Applications 225, 120029, 2023; Indian Institute of Technology). No hay placeholders: el listado es completo y con conteos.

### 2.5 [L65] score 6.0000 · RARO,PROC,COND

> La investigación se cerró antes de completar los pasos planificados por límite de contexto. Los siguientes vacíos siguen abiertos y deben cerrarse por separado antes de dar el acta por definitiva:

### 2.6 [L1] score 5.4000 · RARO,NUM,ESTRUCT

> # Cierre del Vacío A1 — Vocabulario Autoritativo de Clases y Formato de Anotaciones FPIC-Component

### 2.7 [L67] score 5.1000 · RARO,MED,NUM

> - A2 — Criterios de calidad de imagen del paper FICS-PCB (iluminación, ángulo, desgaste). No verificado. - A3 — Norma para límites absolutos (JEDEC JESD22, IEC 60068 o datasheet sin norma). No verificado. - ND-3 (parte cuantitativa) — Base real para predicciones cuantitativas al combinar relé, diodo y resistencia. No verificado. - Vacío 4 declarado — Buenas prácticas reales de seguridad en reciclaje de PCB (descarga de capacitores). No verificado. - A5 — Viabilidad de la extracción asistida de PDF de datasheets y formato intermedio. No verificado. - ND-1 — Dataset público para tabla periódica. No verificado. - ND-2 — Distinción operativa módulo vs componente discreto. No verificado.

### 2.8 [L7] score 4.1506 · RARO,NUM,ESTRUCT

> ## Listado autoritativo de las 25 clases

### 2.9 [L57] score 4.1000 · RARO,COND,ESTRUCT

> ## Impacto sobre el resumen ejecutivo previo

### 2.10 [L11] score 3.9000 · RARO,NUM

> | # ↕▾ | Clase ↕▾ | Componente ↕▾ | Objetos ↕▾ | |---|---|---|---| | −1 | R | Resistor | 7246 | | 2 | C | Capacitor | 6896 | | 3 | U | Integrated Circuit | 761 | | 4 | Q | Discrete Transistor | 616 | | 5 | J | Connector | 579 | | 6 | L | Inductor | 473 | | 7 | RA | Resistor Coil | 404 | | 8 | D | Diode | 362 | | 9 | RN | Resistor Network | 330 | | 10 | TP | Test Point | 266 | | 11 | IC | Integrated Circuit | 237 | | 12 | P | Plug | 200 | | 13 | CR | Thyristor | 194 | | 14 | M | Motor | 74 | | 15 | BTN | Button | 72 | | 16 | FB | Ferrite Bead | 69 | | 17 | CRA | CRA | 54 | | 18 | SW | Switch | 50 | | 19 | T | Transformer | 47 | | 20 | F | Fuse | 44 | | 21 | V | Vacuum Tube | 41 | | 22 | LED | Light Emitting Diode | 39 | | 23 | S | Switch | 37 | | 24 | QA | QA | 36 | | 25 | JP | Jumper Link | 31 | ⚙

### 2.11 [L42] score 3.9000 · RARO,NUM

> - Tipo de anotación: instance segmentation a nivel de píxel. - Derivables automáticamente a: semantic segmentation (una máscara por clase) y object detection (bounding boxes por objeto). - Formato oficial de descarga: Supervisely JSON (máscaras por instancia), o vía `dataset-tools` con Python. - Resolución de las imágenes: patches de 768×768 derivados de PCBs originales de 2266×1832 a 8291×6929. - Splits: train 5008, val 1252. Total 6260 imágenes. - Imágenes sin etiquetar: 1608 (26% del total), dato verificable, no estimado.

### 2.12 [L59] score 3.9000 · RARO,NUM

> El documento fuente pasa de 70% utilizable a 75% utilizable: A1 cerrado, con evidencia. La ruta urgente A1 + B3 queda reducida a solo B3 (confirmación binario vs cuantitativo del motor de reglas) para desbloquear la versión 1.0 del acta.

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L65) score 6.0000 · RARO,PROC,COND — La investigación se cerró antes de completar los pasos planificados por límite de contexto

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L9] Estas son las 25 clases exactas de FPIC-Component. El `classes.txt` del Insumo 1 debe usar estos identificadores literales, sin sinónimos ni traducciones:
2. [L51] 1. El `classes.txt` del Insumo 1 deja de ser un supuesto. Se fija literalmente en las 25 letras de la tabla anterior. 2. El formato canónico de entrada del Insumo 1 es Supervisely JSON con máscaras. COCO y YOLO son derivados, no la entrada. El acta debe aceptarlos solo como conversión posterior. 3. La orden puede exigir 100% de imágenes etiquetadas en el aporte del usuario: la base pública tiene un 26% sin etiquetar y ese hueco no debe repetirse en el material propio. 4. El mínimo de fotos por clase del usuario deja de ser arbitrario. Donde la base pública es fuerte (R 7246, C 6896) se puede pedir menos; donde es débil (JP 31, QA 36, S 37, LED 39, V 41) se debe pedir más densidad. 5. Cuatro clases requieren aclaración explícita por parte del usuario antes de usarlas: SW y S (ambas "Switch"), CR y CRA (Thyristor vs CRA), QA (sin descripción en la fuente). La orden debe exigir que el usuario documente la diferencia si pretende usarlas.
3. [L65] La investigación se cerró antes de completar los pasos planificados por límite de contexto. Los siguientes vacíos siguen abiertos y deben cerrarse por separado antes de dar el acta por definitiva:
4. [L75] Los anteriores no invalidan el cierre de A1, pero deben completarse antes de la emisión de la versión 1.0 del acta.

### 4.1 Precondiciones

- [L51] 1. El `classes.txt` del Insumo 1 deja de ser un supuesto. Se fija literalmente en las 25 letras de la tabla anterior. 2. El formato canónico de entrada del Insumo 1 es Supervisely JSON con máscaras. COCO y YOLO son derivados, no la entrada. El acta debe aceptarlos solo como conversión posterior. 3. La orden puede exigir 100% de imágenes etiquetadas en el aporte del usuario: la base pública tiene un 26% sin etiquetar y ese hueco no debe repetirse en el material propio. 4. El mínimo de fotos por clase del usuario deja de ser arbitrario. Donde la base pública es fuerte (R 7246, C 6896) se puede pedir menos; donde es débil (JP 31, QA 36, S 37, LED 39, V 41) se debe pedir más densidad. 5. Cuatro clases requieren aclaración explícita por parte del usuario antes de usarlas: SW y S (ambas "Switch"), CR y CRA (Thyristor vs CRA), QA (sin descripción en la fuente). La orden debe exigir que el usuario documente la diferencia si pretende usarlas.
- [L57] ## Impacto sobre el resumen ejecutivo previo
- [L65] La investigación se cerró antes de completar los pasos planificados por límite de contexto. Los siguientes vacíos siguen abiertos y deben cerrarse por separado antes de dar el acta por definitiva:
- [L75] Los anteriores no invalidan el cierre de A1, pero deben completarse antes de la emisión de la versión 1.0 del acta.

### 4.2 Comprobaciones

- [L67] - A2 — Criterios de calidad de imagen del paper FICS-PCB (iluminación, ángulo, desgaste). No verificado. - A3 — Norma para límites absolutos (JEDEC JESD22, IEC 60068 o datasheet sin norma). No verificado. - ND-3 (parte cuantitativa) — Base real para predicciones cuantitativas al combinar relé, diodo y resistencia. No verificado. - Vacío 4 declarado — Buenas prácticas reales de seguridad en reciclaje de PCB (descarga de capacitores). No verificado. - A5 — Viabilidad de la extracción asistida de PDF de datasheets y formato intermedio. No verificado. - ND-1 — Dataset público para tabla periódica. No verificado. - ND-2 — Distinción operativa módulo vs componente discreto. No verificado.

### 4.3 Por que ocurre

El texto no expone relaciones causales explicitas.

## 5. Vacios declarados

- Sin mecanismo causal declarado.

