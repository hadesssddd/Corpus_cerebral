# Orden Estricta de Insumos — Herramienta de IA para Reconocimiento, Anticipación y Simulación de Componentes Electrónicos

## CONTEXTO

Se construirá una herramienta de IA con cinco capacidades: (1) reconocimiento visual de elementos de la tabla periódica, (2) reconocimiento visual de componentes electrónicos, (3) dominio funcional de cada componente (funciones, capacidades, límites), (4) reconocimiento de PCB para operación, aprovechamiento y reciclaje, y (5) anticipación de reacciones físicas al combinar componentes.

La herramienta no se puede construir solo con una lista de requisitos. El sistema aporta la arquitectura, el código del detector, la lógica de consulta y las alertas de seguridad. El usuario aporta el material del dominio: imágenes etiquetadas, base de conocimiento estructurada y reglas eléctricas. Sin esos tres insumos, la herramienta no pasa de ser una promesa.

Base pública verificada que ancla el Insumo 1: FICS-PCB (University of Florida) aporta 9,912 imágenes de 31 PCBs con 77,347 componentes anotados; FPIC-Component deriva de FICS y etiqueta 25 familias de componentes (C, R, U, J, L, Q, P y otras) sobre 6,260 imágenes con 29,639 objetos, sirviendo para segmentación de instancias, segmentación semántica y detección de objetos. Existe además una versión consolidada en Kaggle en formato YOLO y modelos YOLOv11 con cajas orientadas (OBB) que superan el 99% de mAP50 en segmentación. Esto significa que el usuario no parte de cero: parte de un vocabulario de clases y de un formato ya probados, y solo tiene que aportar su propio inventario.

## TAREA

Redactar la orden de entrega que el usuario debe ejecutar para habilitar la construcción. La orden se estructura en tres insumos obligatorios, un mapeo de cada insumo a las cinco capacidades, criterios de aceptación y rechazo, y un orden de entrega por fases.

## OBJETIVO ASIGNADO

Que el usuario, al leer esta orden, sepa sin ambigüedad qué material del dominio debe preparar, en qué formato, con qué contenido mínimo y en qué orden, de modo que el sistema pueda diseñar la arquitectura, generar el código base del detector, crear la lógica de consulta y programar las alertas de seguridad.

---

## INSUMO 1 — Datos visuales etiquetados

**Descripción.** Fotografías propias del inventario del usuario, con anotación de clase y coordenadas, variando iluminación, ángulo y desgaste. Se complementan con datasets públicos ya existentes para no duplicar trabajo.

**Base pública aceptada (no inventada, verificada):**

- FICS-PCB: 9,912 imágenes, 31 PCBs, 77,347 componentes anotados.
- FPIC-Component: 6,260 imágenes, 29,639 objetos, 25 clases de componente.
- Versión consolidada en formato YOLO en Kaggle.
- Modelos YOLOv11 con cajas orientadas (OBB), útiles por la rotación de componentes en PCB.

**Formato de entrega aceptado.** COCO JSON o YOLO txt, con soporte obligatorio de cajas orientadas (OBB) además de cajas axis-aligned. Las máscaras de segmentación son deseables porque FPIC-Component las incluye. Estructura mínima por imagen:

- Archivo de imagen (JPG o PNG).
- Archivo de etiqueta con clase y coordenadas.
- Un `classes.txt` con el vocabulario exacto, sin inventar nombres fuera de las 25 clases de FPIC-Component salvo que el usuario documente una clase nueva y su justificación.

**Contenido mínimo por ítem.**

- Al menos 30 fotografías por clase del subconjunto inicial.
- Tres condiciones de iluminación distintas por clase (luz natural, artificial, mixta).
- Tres ángulos distintos por clase (frontal, oblicuo, cenital).
- Al menos una foto con desgaste o suciedad visible por clase.
- Fondo neutro en al menos la mitad de las fotos.

**Criterios de aceptación.**

- Cada imagen tiene su etiqueta correspondiente; ninguna queda huérfana.
- Las coordenadas están dentro de los límites de la imagen.
- Las clases del `classes.txt` coinciden exactamente con las usadas en las etiquetas.
- El vocabulario no incluye sinónimos duplicados (por ejemplo, "resistencia" y "resistor" como clases distintas).

**Criterios de rechazo.**

- Etiquetas ausentes o coordenadas fuera de rango.
- Clases inventadas sin documentación.
- Imágenes duplicadas o casi duplicadas que inflen artificialmente el conteo.
- Un solo ángulo o una sola iluminación por clase.

**Ejemplo de estructura de etiqueta COCO:**

```
{
  "images": [{"id": 1, "file_name": "r_001.jpg", "width": 1920, "height": 1080}],
  "annotations": [{"id": 1, "image_id": 1, "category_id": 3, "bbox": [120, 240, 80, 40]}],
  "categories": [{"id": 3, "name": "R"}]
}
```

## INSUMO 2 — Base de conocimiento estructurada

**Descripción.** Archivo CSV o JSON por componente con tipo, valores nominales, función lógica, patillaje y límites absolutos. Fuente: datasheets originales del fabricante, en PDF, con extracción asistida aceptada.

**Formato de entrega aceptado.** CSV o JSON, un registro por componente. PDF de datasheet adjunto como respaldo del registro. Estructura mínima obligatoria por registro:

- `id` único.
- `tipo` (resistencia, capacitor, diodo, transistor, relé, transformador).
- `subtipo` cuando aplique (electrolítico, cerámico, Schottky, etc.).
- `fabricante` y `referencia`.
- `voltaje_maximo`.
- `corriente_maxima`.
- `potencia_maxima`.
- `funcion_logica`.
- `patillaje` (número de pines y función de cada uno).
- `limites_absolutos` (temperatura, disipación, tensión inversa).
- `fuente` (ruta o URL del datasheet original).

**Contenido mínimo por ítem.** Todos los campos anteriores completos. Los campos numéricos con unidad explícita. Los límites absolutos diferenciados de los valores de operación normal.

**Criterios de aceptación.**

- Cada registro tiene su datasheet de respaldo.
- Los valores numéricos tienen unidad.
- El patillaje cubre todos los pines del componente.
- Los límites absolutos están separados de las condiciones de operación.

**Criterios de rechazo.**

- Registros sin datasheet.
- Valores numéricos sin unidad.
- Campos vacíos en límites absolutos.
- Datos copiados de foros sin referencia al fabricante.

**Ejemplo de registro:**

```
{
  "id": "R-001",
  "tipo": "resistencia",
  "subtipo": "pelicula_metal",
  "fabricante": "Yageo",
  "referencia": "MF0207FTE52-10K",
  "voltaje_maximo": "250 V",
  "corriente_maxima": "0.025 A",
  "potencia_maxima": "0.6 W",
  "funcion_logica": "limita corriente segun V=IR",
  "patillaje": {"pines": 2, "funcion": ["terminal", "terminal"]},
  "limites_absolutos": {"temperatura": "155 C", "tension": "250 V"},
  "fuente": "datasheets/MF0207FTE52-10K.pdf"
}
```

## INSUMO 3 — Reglas de simulación y seguridad

**Descripción.** Documento con reglas eléctricas explícitas, restricciones de seguridad para reciclaje de PCB y definición de qué componentes se desean aprovechar.

**Formato de entrega aceptado.** Documento Markdown o JSON estructurado, con una regla por bloque. Cada regla debe incluir condición, consecuencia y referencia.

**Contenido mínimo obligatorio.**

- Reglas eléctricas básicas: diodo en polarización directa conduce; resistencia limita corriente según V=IR; relé necesita diodo de rueda libre; capacitor retiene carga tras desconexión.
- Reglas de seguridad para reciclaje: descarga obligatoria de capacitores antes de manipular; no manipular componentes con carga residual; aislar la PCB de la fuente antes de desoldar.
- Definición de componentes que el usuario desea aprovechar y de los que descarta.

**Criterios de aceptación.**

- Cada regla tiene condición explícita y consecuencia observable.
- Las reglas de seguridad cubren descarga de capacitores y componentes con carga residual.
- La lista de componentes a aprovechar es explícita.

**Criterios de rechazo.**

- Reglas vagas sin condición ni consecuencia.
- Ausencia de reglas de seguridad en reciclaje.
- Reglas inventadas sin respaldo eléctrico.

**Ejemplo de regla:**

```
{
  "id": "SEG-001",
  "condicion": "capacitor electrolítico desconectado de la fuente",
  "consecuencia": "puede retener carga; descargar con resistencia de 1 kOhm antes de manipular",
  "referencia": "procedimiento interno de reciclaje"
}
```

---

## Mapeo insumo → capacidad → punto del alcance

| Capacidad | Insumo 1 (visión) | Insumo 2 (conocimiento) | Insumo 3 (reglas) |
|---|---|---|---|
| 1. Tabla periódica | Clases de elementos en el vocabulario | Propiedades por elemento | Reglas de reactividad básica |
| 2. Componentes electrónicos | Clases R, C, D, Q, K, T y las 25 de FPIC-Component | Valores, patillaje y límites por componente | Reglas eléctricas de operación |
| 3. Dominio funcional | No habilita por sí solo | Habilita directamente: función lógica y límites | Complementa con condiciones de uso |
| 4. PCB y reciclaje | Detección de componentes sobre PCB | Identificación de qué componente es aprovechable | Reglas de seguridad de reciclaje |
| 5. Anticipación de reacciones | No habilita por sí solo | Aporta los límites que definen qué combinación es válida | Habilita directamente la predicción de consecuencias |

Lectura directa: el Insumo 1 sin el 2 solo reconoce formas; el Insumo 2 sin el 3 solo describe componentes; el Insumo 3 sin el 2 no tiene sobre qué aplicar las reglas. Los tres son necesarios para los puntos 3 y 5.

---

## Orden de entrega por fases

**Fase 1 — Mínimo viable.**

1. Insumo 2 con cinco componentes: una resistencia, un capacitor, un diodo, un transistor y un relé.
2. Insumo 3 con las reglas eléctricas básicas y las reglas de seguridad de reciclaje.
3. Insumo 1 con 30 fotos por cada uno de esos cinco componentes.

Esta fase habilita los puntos 2, 3 y 5 del alcance sobre un subconjunto reducido.

**Fase 2 — Ampliación.**

1. Extender el Insumo 2 a las 25 clases de FPIC-Component.
2. Ampliar el Insumo 1 con fotos propias para cada clase nueva.
3. Añadir reglas específicas por familia de componente.

Esta fase habilita el punto 4 del alcance (PCB y reciclaje) y amplía el punto 2.

**Fase 3 — Tabla periódica.**

1. Insumo 1 con elementos de la tabla periódica.
2. Insumo 2 con propiedades de cada elemento.
3. Insumo 3 con reglas de reactividad básica.

Esta fase habilita el punto 1 del alcance.

---

## Verificación de coherencia entre contexto, tarea y objetivo

- El contexto identifica tres insumos y cinco capacidades; la tarea estructura los tres insumos; el objetivo exige que el usuario sepa qué entregar y en qué orden. Coherente.
- No se pide al usuario conocimiento informático: la orden solo pide imágenes, registros y reglas del dominio eléctrico. Coherente con la restricción de no desviar el proyecto hacia tutoriales de IA o Python.
- No se promete que la herramienta cubra "todos los componentes existentes": la orden fija un subconjunto inicial de cinco componentes y una ampliación progresiva a 25 clases. Coherente con la restricción de no prometer cobertura total.
- No se reduce el alcance a reconocimiento visual: los puntos 3 y 5 quedan explícitamente cubiertos por el Insumo 2 y el Insumo 3. Coherente con la restricción de no reducir el alcance.
- No se inventan datasheets ni valores: el Insumo 2 exige datasheet de respaldo por registro. Coherente con la restricción de no inventar datos técnicos.
- No se saltan las restricciones de seguridad en reciclaje: el Insumo 3 exige descarga de capacitores y tratamiento de componentes con carga residual. Coherente con la restricción de no omitir seguridad.

**Resulta correcto.**

---

## Vacíos no cubiertos en esta investigación

La investigación se cerró antes de completar todos los pasos planificados por límite de contexto. Los siguientes puntos quedaron sin verificar y deben revisarse antes de dar la orden por cerrada:

- El vocabulario completo y autoritativo de las 25 clases de FPIC-Component no se pudo extraer del README de GitHub; solo se confirmaron las tareas soportadas (segmentación de instancias, segmentación semántica y detección de objetos) y algunos nombres parciales (C, R, U, J, L, Q, P). Falta el listado completo.
- No se verificaron los criterios de calidad de imagen del paper FICS-PCB (iluminación, ángulo, desgaste) que la orden pide replicar.
- No se verificaron los campos estándar JEDEC/IEC de límites absolutos que respaldan el esquema del Insumo 2.
- No se verificaron las reglas eléctricas reales ni las buenas prácticas de seguridad en reciclaje de PCB más allá de lo declarado en la orden.
- No se verificó el estado del arte reciente en detección de componentes sobre PCB para reciclaje.
- No se verificó si la extracción asistida de PDF de datasheets es una vía aceptable y qué formato intermedio conviene pedir.

Los puntos anteriores no invalidan la orden, pero deben confirmarse antes de usarla como especificación definitiva.
