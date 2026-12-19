# docs/.apex/cache/e77afcee75fcf46933060f33d85ea61a2a3233e5d17cba237076e4bc7604bcb5.txt

- Unidades analizadas: 65
- Bytes: 12839 · SHA256: `e77afcee75fcf46933060f33d85ea61a2a3233e5d17cba237076e4bc7604bcb5`
- Score maximo: 8.1000 · PROC=12 COND=10 MED=6 CAUSA=2

## 1. Sintesis extractiva

- (L219) - El vocabulario completo y autoritativo de las 25 clases de FPIC-Component no se pudo extraer del README de GitHub; solo se confirmaron las tareas soportadas (segmentación de instancias, segmentación semántica y detección de objetos) y
- (L9) Base pública verificada que ancla el Insumo 1: FICS-PCB (University of Florida) aporta 9,912 imágenes de 31 PCBs con 77,347 componentes anotados; FPIC-Component deriva de FICS y etiqueta 25 familias de componentes (C, R, U, J, L, Q, P y o
- (L162) | Capacidad | Insumo 1 (visión) | Insumo 2 (conocimiento) | Insumo 3 (reglas) | |---|---|---|---| | 1
- (L32) **Formato de entrega aceptado.** COCO JSON o YOLO txt, con soporte obligatorio de cajas orientadas (OBB) además de cajas axis-aligned
- (L149) ``` { "id": "SEG-001", "condicion": "capacitor electrolítico desconectado de la fuente", "consecuencia": "puede retener carga; descargar con resistencia de 1 kOhm antes de manipular", "referencia": "procedimiento interno de reciclaje" } ``

## 2. Nucleos rankeados

### 2.1 [L219] score 8.1000 · RARO,DEF,COND,MED,NUM

> - El vocabulario completo y autoritativo de las 25 clases de FPIC-Component no se pudo extraer del README de GitHub; solo se confirmaron las tareas soportadas (segmentación de instancias, segmentación semántica y detección de objetos) y algunos nombres parciales (C, R, U, J, L, Q, P). Falta el listado completo. - No se verificaron los criterios de calidad de imagen del paper FICS-PCB (iluminación, ángulo, desgaste) que la orden pide replicar. - No se verificaron los campos estándar JEDEC/IEC de límites absolutos que respaldan el esquema del Insumo 2. - No se verificaron las reglas eléctricas reales ni las buenas prácticas de seguridad en reciclaje de PCB más allá de lo declarado en la orden. - No se verificó el estado del arte reciente en detección de componentes sobre PCB para reciclaje. - No se verificó si la extracción asistida de PDF de datasheets es una vía aceptable y qué formato intermedio conviene pedir.

### 2.2 [L9] score 8.0000 · RARO,DEF,CAUSA,NUM

> Base pública verificada que ancla el Insumo 1: FICS-PCB (University of Florida) aporta 9,912 imágenes de 31 PCBs con 77,347 componentes anotados; FPIC-Component deriva de FICS y etiqueta 25 familias de componentes (C, R, U, J, L, Q, P y otras) sobre 6,260 imágenes con 29,639 objetos, sirviendo para segmentación de instancias, segmentación semántica y detección de objetos. Existe además una versión consolidada en Kaggle en formato YOLO y modelos YOLOv11 con cajas orientadas (OBB) que superan el 99% de mAP50 en segmentación. Esto significa que el usuario no parte de cero: parte de un vocabulario de clases y de un formato ya probados, y solo tiene que aportar su propio inventario.

### 2.3 [L162] score 6.9000 · RARO,DEF,COND,NUM

> | Capacidad | Insumo 1 (visión) | Insumo 2 (conocimiento) | Insumo 3 (reglas) | |---|---|---|---| | 1. Tabla periódica | Clases de elementos en el vocabulario | Propiedades por elemento | Reglas de reactividad básica | | 2. Componentes electrónicos | Clases R, C, D, Q, K, T y las 25 de FPIC-Component | Valores, patillaje y límites por componente | Reglas eléctricas de operación | | 3. Dominio funcional | No habilita por sí solo | Habilita directamente: función lógica y límites | Complementa con condiciones de uso | | 4. PCB y reciclaje | Detección de componentes sobre PCB | Identificación de qué componente es aprovechable | Reglas de seguridad de reciclaje | | 5. Anticipación de reacciones | No habilita por sí solo | Aporta los límites que definen qué combinación es válida | Habilita directamente la predicción de consecuencias |

### 2.4 [L32] score 6.8000 · RARO,DEF,CAUSA

> **Formato de entrega aceptado.** COCO JSON o YOLO txt, con soporte obligatorio de cajas orientadas (OBB) además de cajas axis-aligned. Las máscaras de segmentación son deseables porque FPIC-Component las incluye. Estructura mínima por imagen:

### 2.5 [L149] score 6.5000 · RARO,PROC,COND,NUM

> ``` { "id": "SEG-001", "condicion": "capacitor electrolítico desconectado de la fuente", "consecuencia": "puede retener carga; descargar con resistencia de 1 kOhm antes de manipular", "referencia": "procedimiento interno de reciclaje" } ```

### 2.6 [L137] score 6.2000 · RARO,DEF,COND

> - Cada regla tiene condición explícita y consecuencia observable. - Las reglas de seguridad cubren descarga de capacitores y componentes con carga residual. - La lista de componentes a aprovechar es explícita.

### 2.7 [L217] score 6.0000 · RARO,PROC,COND

> La investigación se cerró antes de completar todos los pasos planificados por límite de contexto. Los siguientes puntos quedaron sin verificar y deben revisarse antes de dar la orden por cerrada:

### 2.8 [L226] score 6.0000 · RARO,PROC,COND

> Los puntos anteriores no invalidan la orden, pero deben confirmarse antes de usarla como especificación definitiva.

### 2.9 [L127] score 5.8000 · RARO,PROC,COND

> **Formato de entrega aceptado.** Documento Markdown o JSON estructurado, con una regla por bloque. Cada regla debe incluir condición, consecuencia y referencia.

### 2.10 [L170] score 5.8000 · RARO,DEF,NUM

> Lectura directa: el Insumo 1 sin el 2 solo reconoce formas; el Insumo 2 sin el 3 solo describe componentes; el Insumo 3 sin el 2 no tiene sobre qué aplicar las reglas. Los tres son necesarios para los puntos 3 y 5.

### 2.11 [L182] score 5.4000 · RARO,PROC,NUM

> Esta fase habilita los puntos 2, 3 y 5 del alcance sobre un subconjunto reducido.

### 2.12 [L190] score 5.4000 · RARO,PROC,NUM

> Esta fase habilita el punto 4 del alcance (PCB y reciclaje) y amplía el punto 2.

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L32) score 6.8000 · RARO,DEF,CAUSA — **Formato de entrega aceptado.** COCO JSON o YOLO txt, con soporte obligatorio de cajas orientadas (OBB) además de cajas axis-aligned
- (L137) score 6.2000 · RARO,DEF,COND — - Cada regla tiene condición explícita y consecuencia observable
- (L217) score 6.0000 · RARO,PROC,COND — La investigación se cerró antes de completar todos los pasos planificados por límite de contexto
- (L226) score 6.0000 · RARO,PROC,COND — Los puntos anteriores no invalidan la orden, pero deben confirmarse antes de usarla como especificación definitiva.
- (L127) score 5.8000 · RARO,PROC,COND — **Formato de entrega aceptado.** Documento Markdown o JSON estructurado, con una regla por bloque

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L13] Redactar la orden de entrega que el usuario debe ejecutar para habilitar la construcción. La orden se estructura en tres insumos obligatorios, un mapeo de cada insumo a las cinco capacidades, criterios de aceptación y rechazo, y un orden de entrega por fases.
2. [L17] Que el usuario, al leer esta orden, sepa sin ambigüedad qué material del dominio debe preparar, en qué formato, con qué contenido mínimo y en qué orden, de modo que el sistema pueda diseñar la arquitectura, generar el código base del detector, crear la lógica de consulta y programar las alertas de seguridad.
3. [L127] **Formato de entrega aceptado.** Documento Markdown o JSON estructurado, con una regla por bloque. Cada regla debe incluir condición, consecuencia y referencia.
4. [L149] ``` { "id": "SEG-001", "condicion": "capacitor electrolítico desconectado de la fuente", "consecuencia": "puede retener carga; descargar con resistencia de 1 kOhm antes de manipular", "referencia": "procedimiento interno de reciclaje" } ```
5. [L176] **Fase 1 — Mínimo viable.**
6. [L182] Esta fase habilita los puntos 2, 3 y 5 del alcance sobre un subconjunto reducido.
7. [L184] **Fase 2 — Ampliación.**
8. [L190] Esta fase habilita el punto 4 del alcance (PCB y reciclaje) y amplía el punto 2.
9. [L192] **Fase 3 — Tabla periódica.**
10. [L198] Esta fase habilita el punto 1 del alcance.
11. [L217] La investigación se cerró antes de completar todos los pasos planificados por límite de contexto. Los siguientes puntos quedaron sin verificar y deben revisarse antes de dar la orden por cerrada:
12. [L226] Los puntos anteriores no invalidan la orden, pero deben confirmarse antes de usarla como especificación definitiva.

### 4.1 Precondiciones

- [L76] - `id` único. - `tipo` (resistencia, capacitor, diodo, transistor, relé, transformador). - `subtipo` cuando aplique (electrolítico, cerámico, Schottky, etc.). - `fabricante` y `referencia`. - `voltaje_maximo`. - `corriente_maxima`. - `potencia_maxima`. - `funcion_logica`. - `patillaje` (número de pines y función de cada uno). - `limites_absolutos` (temperatura, disipación, tensión inversa). - `fuente` (ruta o URL del datasheet original).
- [L127] **Formato de entrega aceptado.** Documento Markdown o JSON estructurado, con una regla por bloque. Cada regla debe incluir condición, consecuencia y referencia.
- [L131] - Reglas eléctricas básicas: diodo en polarización directa conduce; resistencia limita corriente según V=IR; relé necesita diodo de rueda libre; capacitor retiene carga tras desconexión. - Reglas de seguridad para reciclaje: descarga obligatoria de capacitores antes de manipular; no manipular componentes con carga residual; aislar la PCB de la fuente antes de desoldar. - Definición de componentes que el usuario desea aprovechar y de los que descarta.
- [L137] - Cada regla tiene condición explícita y consecuencia observable. - Las reglas de seguridad cubren descarga de capacitores y componentes con carga residual. - La lista de componentes a aprovechar es explícita.
- [L143] - Reglas vagas sin condición ni consecuencia. - Ausencia de reglas de seguridad en reciclaje. - Reglas inventadas sin respaldo eléctrico.
- [L149] ``` { "id": "SEG-001", "condicion": "capacitor electrolítico desconectado de la fuente", "consecuencia": "puede retener carga; descargar con resistencia de 1 kOhm antes de manipular", "referencia": "procedimiento interno de reciclaje" } ```
- [L162] | Capacidad | Insumo 1 (visión) | Insumo 2 (conocimiento) | Insumo 3 (reglas) | |---|---|---|---| | 1. Tabla periódica | Clases de elementos en el vocabulario | Propiedades por elemento | Reglas de reactividad básica | | 2. Componentes electrónicos | Clases R, C, D, Q, K, T y las 25 de FPIC-Component | Valores, patillaje y límites por componente | Reglas eléctricas de operación | | 3. Dominio funcional | No habilita por sí solo | Habilita directamente: función lógica y límites | Complementa con condiciones de uso | | 4. PCB y reciclaje | Detección de componentes sobre PCB | Identificación de qué componente es aprovechable | Reglas de seguridad de reciclaje | | 5. Anticipación de reacciones | No habilita por sí solo | Aporta los límites que definen qué combinación es válida | Habilita directamente la predicción de consecuencias |
- [L217] La investigación se cerró antes de completar todos los pasos planificados por límite de contexto. Los siguientes puntos quedaron sin verificar y deben revisarse antes de dar la orden por cerrada:

### 4.2 Comprobaciones

- [L23] **Descripción.** Fotografías propias del inventario del usuario, con anotación de clase y coordenadas, variando iluminación, ángulo y desgaste. Se complementan con datasets públicos ya existentes para no duplicar trabajo.
- [L55] - Etiquetas ausentes o coordenadas fuera de rango. - Clases inventadas sin documentación. - Imágenes duplicadas o casi duplicadas que inflen artificialmente el conteo. - Un solo ángulo o una sola iluminación por clase.
- [L88] **Contenido mínimo por ítem.** Todos los campos anteriores completos. Los campos numéricos con unidad explícita. Los límites absolutos diferenciados de los valores de operación normal.
- [L92] - Cada registro tiene su datasheet de respaldo. - Los valores numéricos tienen unidad. - El patillaje cubre todos los pines del componente. - Los límites absolutos están separados de las condiciones de operación.
- [L99] - Registros sin datasheet. - Valores numéricos sin unidad. - Campos vacíos en límites absolutos. - Datos copiados de foros sin referencia al fabricante.
- [L219] - El vocabulario completo y autoritativo de las 25 clases de FPIC-Component no se pudo extraer del README de GitHub; solo se confirmaron las tareas soportadas (segmentación de instancias, segmentación semántica y detección de objetos) y algunos nombres parciales (C, R, U, J, L, Q, P). Falta el listado completo. - No se verificaron los criterios de calidad de imagen del paper FICS-PCB (iluminación, ángulo, desgaste) que la orden pide replicar. - No se verificaron los campos estándar JEDEC/IEC de límites absolutos que respaldan el esquema del Insumo 2. - No se verificaron las reglas eléctricas reales ni las buenas prácticas de seguridad en reciclaje de PCB más allá de lo declarado en la orden. - No se verificó el estado del arte reciente en detección de componentes sobre PCB para reciclaje. - No se verificó si la extracción asistida de PDF de datasheets es una vía aceptable y qué formato intermedio conviene pedir.

### 4.3 Por que ocurre

- [L9] Base pública verificada que ancla el Insumo 1: FICS-PCB (University of Florida) aporta 9,912 imágenes de 31 PCBs con 77,347 componentes anotados; FPIC-Component deriva de FICS y etiqueta 25 familias de componentes (C, R, U, J, L, Q, P y otras) sobre 6,260 imágenes con 29,639 objetos, sirviendo para segmentación de instancias, segmentación semántica y detección de objetos. Existe además una versión consolidada en Kaggle en formato YOLO y modelos YOLOv11 con cajas orientadas (OBB) que superan el 99% de mAP50 en segmentación. Esto significa que el usuario no parte de cero: parte de un vocabulario de clases y de un formato ya probados, y solo tiene que aportar su propio inventario.
- [L32] **Formato de entrega aceptado.** COCO JSON o YOLO txt, con soporte obligatorio de cajas orientadas (OBB) además de cajas axis-aligned. Las máscaras de segmentación son deseables porque FPIC-Component las incluye. Estructura mínima por imagen:

## 5. Vacios declarados

- Ningun vacio critico detectado por marcadores.

