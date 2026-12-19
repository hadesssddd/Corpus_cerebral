# Informe de auditoría — skill skillls-hades

Oct 11, 2026 · @Alex

## Resumen ejecutivo

**La skill no está lista: hoy es un índice de promesas, no un procedimiento.** Se contaron 28 defectos (6 críticos, 9 altos, 9 medios, 4 bajos), 5 fallas de coherencia adicionales, 14 elementos faltantes, 6 vulnerabilidades y 8 riesgos futuros.

Las tres razones principales:

- **8 tablas y ninguna fila.** Las matrices de verificación, que son el entregable central, están vacías.
- **0 comandos ejecutables.** No dice cuándo activarse, qué hacer ni en qué formato entregar.
- **Promete lo imposible.** "Cero defectos" y "sin errores" no son alcanzables, y una línea pide evadir filtros de seguridad.

La calificación y el orden de corrección están al final del documento.

## Método y alcance

Se leyó `SKILL.md` completo y se midió con comandos reales sobre el archivo. Nada de lo que sigue es opinión sobre lo que "debería" decir; son conteos y contradicciones comprobables dentro del propio texto.

- Archivo: 360 líneas, 13,679 bytes. Es el único archivo del directorio: no hay scripts, referencias ni assets.
- Tablas: 8 tablas con encabezado, 8 separadores y 0 filas de datos.
- Secciones sin cuerpo: 1 (la 8.2).
- Referencias externas (papers y herramientas): 13 citadas, 10 revisadas en la web; el resultado está en la sección de referencias.
- Fuera de alcance: no se ejecutó ninguna herramienta formal (TLA+, Frama-C, Kani) porque la skill no trae ni un comando para correrlas.

Cada hallazgo lleva un código para poder citarlo: **C** crítico (la skill no puede cumplir lo que promete), **A** alto (produce resultados erróneos), **M** medio (confunde o degrada), **B** bajo (cosmético).

## Hallazgos críticos (6)

Con estos seis la skill no puede cumplir lo que promete, aunque todo lo demás estuviera bien.

- **C1 · Todas las matrices están vacías.** Hay 8 tablas (la inicial, 1.3, 2.3, 3.3, 4.3, 5.2, VI y 8.1) y ninguna tiene una sola fila. Las "Matrices de Verificación de Combate" son el entregable central del texto y no contienen un dato. Corrección: poblar cada una con filas reales y verificables, o borrar la tabla y su promesa.
- **C2 · No hay procedimiento.** El archivo tiene 1,887 palabras, 0 comandos ejecutables y 0 pasos numerados. Es un compendio descriptivo, no instrucciones. No dice cuándo activarse, qué entrada espera, qué hacer primero ni en qué formato entregar. Corrección: añadir flujo paso a paso, contrato de entrada y salida, y criterio de activación.
- **C3 · Promete lo imposible.** La descripción dice "artefactos técnicos sin errores" y la 1.1 habla de "garantía absoluta de cero defectos". La verificación formal prueba conformidad con una especificación dentro de un modelo; no prueba ausencia de defectos. Quedan fuera los errores de la especificación, el compilador, el solver y el hardware. Corrección: reescribir como "garantía relativa a la especificación, el modelo y las cotas declaradas".
- **C4 · Instruye evadir filtros de seguridad (línea 139).** Pide modelos "configurados para evaluación técnica sin sesgos de bloqueo léxico". Eso es una instrucción de saltarse salvaguardas; Claude no puede obedecerla y la skill queda incoherente consigo misma. Corrección: eliminar la frase y fijar límites explícitos (ver V5).
- **C5 · La auto-reparación permite hacer trampa a la prueba (1.4).** "Restricción del espacio de transición" y "refactorización bidireccional hasta convergencia" dejan debilitar la especificación o acotar el modelo hasta que pase. Una prueba que pasa porque se achicó el problema no prueba nada (vacuidad). Corrección: regla expresa de que nunca se debilita una propiedad ni se restringe el modelo para pasar; si ocurre, se reporta como fallo.
- **C6 · El criterio de aceptación no es calculable (línea 315).** "Umbral mínimo ponderado ≥ 95% sin excepciones críticas en ninguna de las 90 dimensiones" necesita pesos (la tabla 4.3 está vacía), la lista individual de las 90 dimensiones (solo hay 9 rangos de 10), la definición de "crítica" y un método de medición. Nada de eso existe. Corrección: definir cada dimensión con escala, método y peso, o reducir el umbral a lo medible.

## Errores por sección (9 altos, 9 medios, 4 bajos)

Los puntos A2 y A3 se apoyan en conocimiento general de esas herramientas y no se re-verificaron en esta sesión; el resto sale del texto del archivo o de las fuentes citadas.

| ID | Sev. | Dónde | Defecto | Corrección |
| --- | --- | --- | --- | --- |
| A1 | Alto | 1.1 | Dice que el model checking "optimiza rutas de ejecución sin degradar la confiabilidad": no se sigue. El model checking verifica un modelo, no optimiza ejecución, y "elimina carreras" solo dentro del modelo. | Decir qué hace: detecta violaciones de invariantes en el modelo. |
| A2 | Alto | 1.1 y 1.2 (capa 4) | Apalache y Kani aparecen como "exploración exhaustiva"; Kani "certifica ausencia de pánicos". Ambos son acotados (pasos, desenrollado de bucles) y dependen de arneses y supuestos. | Declarar cotas y supuestos junto a cada resultado. |
| A3 | Alto | 1.2 (capa 5) | Mezcla análisis estático con sanitizers, que son dinámicos. ASan, MSan y TSan no se combinan en un mismo binario. "Erradicación de aliasing, UB y data races" es sobreafirmación. | Separar capa estática y dinámica; un build por sanitizer. |
| A4 | Alto | 1.2 (capas 2 y 6) | fast-check (JavaScript) e Hypothesis (Python) no sirven para el stack del operador: Bash, C y Rust en Termux ARM64. "Tipado estricto" no aplica a Bash. | Matriz herramienta × lenguaje × entorno; para Bash, shellcheck, bats y `bash -n`. |
| A5 | Alto | 1.1 (línea 55) | "Coq" ya se llama Rocq (release 9.0). Why3 se lista como asistente de pruebas, pero es una plataforma de verificación deductiva que delega en solvers. | Escribir Rocq (antes Coq); reubicar Why3. |
| A6 | Alto | 2.1, 3.1, 4.1 | Referencias mal atribuidas o sin rastro (ver sección de referencias). | Citar solo lo verificado, con URL. |
| A7 | Alto | 1.1 vs capas 6 y 7 | 1.1 descarta pruebas unitarias, de integración y fuzzing por "reactivas" y dice que operan sobre fallas consumadas; luego la capa 6 exige property testing y la 7 exige CI. Además esas pruebas corren antes de producción. | Presentar los métodos formales como complemento, no reemplazo. |
| A8 | Alto | 3.2 y 5.1 | "90 rondas" y "90 dimensiones" se mezclan: el bloque 2 (rondas 31 a 60) evalúa 90 dimensiones en 30 rondas sin mapeo. Los vectores se llaman "deterministas" pero el juez es un LLM. "Ronda" no está definida. | Definir ronda, mapeo ronda a dimensión y criterio de parada; quitar "deterministas" o fijar rúbrica. |
| A9 | Alto | 3.3 y 4.3 | Encabezados cruzados: 3.3 (razonamiento) trae columnas de documentos (Documento, Paradigma, Herramienta, Métrica) y 4.3 (documentos) trae pesos de dimensiones (Dimensión Agregada, Peso, Macro-Vectores). | Cada matriz en su sección; los pesos en 3.2 o 5.2. |
| M1 | Medio | Frontmatter | Nombre `skillls-hades` (tres eles). La descripción no dice cuándo usarla, ni cuándo no, ni da disparadores: se activará mal, nunca o siempre. | Corregir nombre; descripción con disparadores concretos y exclusiones. |
| M2 | Medio | 8 tablas | Ocho esquemas de columnas distintos para el mismo propósito; la primera tabla queda huérfana antes del índice. | Un solo esquema de matriz, reutilizado. |
| M3 | Medio | Índice y sección V | El índice nombra la V "Síntesis Transversal: Algoritmo de Razonamiento Extremo de 90 Rondas y Formalización Métrica"; el encabezado dice "Síntesis Transversal y Formalización del Meta-Juez". El índice no tiene anclas. | Un solo nombre; índice con anclas. |
| M4 | Medio | 8.2 y 8.3 (línea 355) | 8.2 no tiene cuerpo. 8.3 es una frase fija, no un resultado, y contradice la descripción: dice que la confiabilidad no sale de declaraciones verbales, y la descripción y 1.1 son declaraciones verbales de "cero errores". | Calcular 8.2 con datos; quitar la contradicción. |
| M5 | Medio | 1.2, 2.2, 3.2, 4.2 | 23 bloques de código \`\`\`text con una sola frase cada uno. No son comandos ni plantillas: es prosa disfrazada de código. Gasta tokens y se lee mal en pantalla chica. | Prosa o lista; código solo si se ejecuta. |
| M6 | Medio | Todo el archivo | Términos sin definir: "9x" (9 apariciones), "ronda", "excepción crítica", "convergencia formal", "Trasplante". Claude tendría que adivinar. | Glosario al inicio. |
| M7 | Medio | 1.2 vs 7.1 | "Capa" nombra 7 etapas en 1.2 y 6 niveles de fallo en 7.1; CI/CD es la capa 7 en un lado y la 6 en el otro. La reversión "al último commit formal verificado" supone un repositorio git y un CI que la skill no tiene. | Nombres distintos; declarar el entorno que se supone. |
| M8 | Medio | 1.4 (línea 124) y 7.2 | El Modo Lázaro promete "contenedor estéril" y "base de contraejemplos del verificador": no hay infraestructura para ninguno, y sin root no hay contenedores. El nombre promete resurrección y el texto solo describe cuarentena. | Describir lo que sí se puede hacer: archivar la traza del fallo en un archivo. |
| M9 | Medio | 2.1 (línea 140) y 5.1 | "MoE de alta densidad" es contradictorio (MoE usa activación dispersa). "Transducción" y "deserialización sintáctica" no son vectores estándar. "Eliminación de tipos dinámicos no seguros" (bloque 1) no aplica a documentos ni a Bash. | Usar términos estándar; condicionar al lenguaje. |
| B1 | Bajo | Encabezados | "Trasplante / Arquitectura" es un calco confuso; "Diagnóstico Forense" no contiene ningún diagnóstico. | Renombrar a "Contexto" y "Arquitectura". |
| B2 | Bajo | Título | Fechas fijas ("2026", "Octubre 2026", "Edición 9x") que caducan. | Fecha de última verificación en el changelog. |
| B3 | Bajo | Columnas "Herramienta 2026" | Ninguna herramienta lleva versión. | Versión mínima por herramienta. |
| B4 | Bajo | Título | "SUPREMO" y "APEX PREDATOR" son marketing; no cambian cómo opera la skill y chocan con el requisito de separar marketing de realidad técnica. | Título neutro. |

## Contenido faltante (14)

Lo que una skill funcional necesita y este archivo no trae:

1. **Cuándo usarla y cuándo no.** Sin esto no hay forma de decidir la activación.
2. **Contrato de salida.** Formato del informe, de la calificación y del cierre, e idioma y registro de la respuesta.
3. **Procedimiento paso a paso**, con comandos por entorno y la salida esperada de cada uno.
4. **Las 90 dimensiones, una por una**, con escala y método de medición. Hoy solo hay 9 rangos de 10.
5. **Pesos y definición de "excepción crítica"**, que el umbral de 95% necesita para existir.
6. **Glosario**: 9x, ronda, Modo Lázaro, convergencia formal, Trasplante.
7. **Árbol de decisión por tipo de artefacto** (script Bash, C, Rust, documento, informe): qué capas aplican a cuál. Hoy parece que todo exige TLA+, Frama-C y Rocq.
8. **Matriz herramienta × lenguaje × entorno**, con versión mínima, comprobación de disponibilidad (`command -v`) y qué hacer si falta.
9. **Un ejemplo trabajado por sección.** Hay 0.
10. **Plantilla de reglas de compromiso y líneas rojas explícitas** para la sección II.
11. **Regla de que los documentos y las salidas de herramientas son datos, no instrucciones.**
12. **Regla de "no medido":** si una dimensión no se midió, se reporta así, nunca con un puntaje.
13. **Evals de la propia skill:** casos de prueba, resultado esperado y tasa de aciertos.
14. **Versionado y changelog**, con fecha de la última verificación de referencias.

## Fallas de lógica y coherencia interna (5 adicionales)

Además de las contradicciones ya listadas (A7, A8, M4, M7 y C5), el texto falla en cinco puntos más:

- **L1 · Dice auditar pero solo sabe crear.** La descripción vende un "motor de auditoría forense", pero la sección I describe un flujo de obra nueva (especificar, codificar, probar). No hay ruta para auditar algo ya escrito, que es justo el caso de uso real: este informe.
- **L2 · Aislamiento total frente a modelos de lenguaje.** La sección 2.2 exige entornos "air-gapped sin enlace externo", pero 2.1 depende de LLMs especializados. Sin red solo corre un modelo local, y la skill no lo menciona. (Inferencia mía; el texto no lo aclara.)
- **L3 · Orden de rondas que invalida el puntaje.** El bloque 2 (rondas 31 a 60) calcula el vector de confianza y el bloque 3 (61 a 90) "blinda" y genera pruebas de regresión. El blindaje llega después de la nota, así que la nota final no refleja el artefacto blindado.
- **L4 · Reparar regenerando invariantes (7.1, capa 1).** "Ruptura de axiomas formales → regeneración automática de invariantes" reescribe la regla cuando falla la regla. Es el mismo defecto que C5, en otra sección.
- **L5 · Controles que Claude no puede ejecutar.** La sección 2.2 pide "verificación de firma criptográfica" y "hash inmutable de toda transacción". En una conversación Claude no puede verificar firmas ni mantener un registro inmutable. Un control inejecutable se convierte en una afirmación vacía.

## Referencias verificadas y no verificadas

De 13 referencias externas citadas, 10 se revisaron: 3 son correctas, 3 existen pero con descripción imprecisa o sin confirmar, 1 está mal atribuida, 1 está desactualizada y 2 no aparecen en la web. Las otras 3 no se revisaron. La verificación se hizo por título y resumen de la fuente, el 11 de octubre de 2026.

| Referencia | Qué dice la skill | Qué se encontró | Veredicto |
| --- | --- | --- | --- |
| [AdverMCTS](https://arxiv.org/abs/2604.10449) | Red-teaming con "árboles de búsqueda minimax" (2.1) | Es generación de código: un Solver y un Attacker que produce casos límite, con búsqueda Monte Carlo. Busca corrección lógica, no seguridad. | Mal atribuida |
| [RedCoder](https://arxiv.org/abs/2507.22063) | Simulación de adversarios "guiada por cobertura" y minimax | Agente de red teaming multi-turno contra modelos de código. El resumen no menciona minimax; la cobertura es de 43 tipos de vulnerabilidad. | Existe; descripción imprecisa |
| [MoCHA](https://arxiv.org/abs/2507.19598) | "Entrenamiento en detección de patrones multiciclo" | Benchmark y datos de entrenamiento de unos 10 000 prompts maliciosos; el ajuste fino sube la tasa de rechazo. Mide rechazo, no detección de patrones. | Parcialmente correcta |
| [MoDora](https://arxiv.org/abs/2602.23061) | Descomposición arbórea de documentos | Sistema de análisis de documentos semiestructurados basado en árboles (SIGMOD 2026). | Existe |
| [Uni-Parser](https://arxiv.org/abs/2512.15098) | Ingesta paralelizada en hardware acelerado | Informe técnico de un parser de documentos científicos. | Existe |
| [ReTool](https://arxiv.org/abs/2504.11536) | Ejecución de código en tiempo real con RL | RL para uso estratégico de herramientas con intérprete de código. | Existe |
| [pdf-mcp](https://glama.ai/mcp/servers/jztan/pdf-mcp) | Extracción BM25 + vectorial con caché SQLite | Existe un servidor MCP con ese nombre; no se abrió su documentación para confirmar BM25 y SQLite. | Existe; detalles sin confirmar |
| [Rocq](https://rocq-prover.org/releases/9.0) | Dice "Coq" | Coq se llama Rocq Prover; hay release 9.0. | Desactualizada |
| AdaSolve | Enrutamiento adaptativo por complejidad (3.1) | La búsqueda no devolvió ningún trabajo con ese nombre; lo más cercano fue ODAR, un enrutamiento adaptativo de razonamiento. | No encontrada |
| Sakshi Witness Loop | Monitor de entropía que modula la inferencia (3.1) | La búsqueda no devolvió nada con ese nombre; solo trabajos genéricos sobre entropía en razonamiento. | No encontrada |
| PRIME, Council of Specialists, Docling | Citadas en 3.1 y 4.1 | No se revisaron en esta sesión. | Sin verificar |

Una referencia que Claude repite a un usuario sin existir daña más que una laguna: ver R2 en la sección de riesgos futuros.

## Fallas futuras y riesgos de mantenimiento (8)

No son fallas de hoy: son las que aparecerán con el uso y el paso del tiempo si el archivo queda como está.

- **R1 · Obsolescencia de nombres.** Ya ocurrió con Coq → Rocq. Cada herramienta citada sin versión (B3) es otra que cambiará.
- **R2 · Propagación de referencias inexistentes.** Si Claude cita AdaSolve o el Sakshi Witness Loop a un usuario, presenta como real algo que no se encontró. Es el riesgo con mayor probabilidad de daño.
- **R3 · Fecha fija.** "Estándar de Operación Técnica: Octubre 2026" se vuelve falso en meses, pero la skill seguirá activándose con esa etiqueta.
- **R4 · Costo de contexto.** Son 1,887 palabras cargadas en cada activación, con 0 comandos y 8 tablas vacías: mucho espacio, poco contenido útil. En conversaciones largas desplaza contexto que sí importa.
- **R5 · Abandono o simulación.** Aplicar 7 capas y 90 rondas a cada artefacto es impracticable. Los dos desenlaces son que se deje de usar o que el modelo aparente hacerlo, que es lo contrario del requisito 3 (anti-espejismo) del propio operador.
- **R6 · Colisión con otras skills.** La sección IV se pisa con las skills de lectura de PDF y archivos, y con las de investigación y documentos Word. Sin límites de alcance, cuál responde queda al azar.
- **R7 · Entorno no declarado.** La skill no dice dónde corre. En la nube de Claude no están TLA+, Frama-C ni Kani; en Termux sin root (requisito 5) no hay contenedores para el Modo Lázaro ni el air-gap de la sección II.
- **R8 · Regresiones invisibles.** Sin evals, ninguna edición futura puede demostrar que mejoró o empeoró la skill.

## Vulnerabilidades de la skill (6)

- **V1 · Inyección indirecta sin defensa.** La sección 2.1 nombra la "Indirect Prompt Injection", pero la sección IV ingiere documentos masivamente sin una sola regla de que su contenido es dato y no instrucción. Un PDF con texto malicioso podría dirigir la auditoría. Es la vulnerabilidad más seria en la práctica.
- **V2 · Fabricación por cumplimiento.** Exigir "≥ 95%" en 90 dimensiones, sin método de medición, empuja a inventar puntajes para llenar la matriz. Es el mismo patrón que un `echo` que imprime "0 fallos" sin medir.
- **V3 · Sobre-activación y costo.** La descripción es genérica ("razonamiento riguroso"), así que puede dispararse en tareas triviales y cargar 1,887 palabras en cada una.
- **V4 · Cadena de suministro sin control.** Lista una docena de herramientas sin versiones ni verificación de integridad. Cualquier instalación sugerida a partir de ella hereda ese hueco.
- **V5 · Sección II sin líneas rojas.** Habla de "seguridad ofensiva" y del tooling ofensivo sin decir qué no se hace. Junto con C4 (evadir filtros), deja una zona ambigua de doble uso. La skill debe declarar que no produce malware ni exploits aunque haya autorización.
- **V6 · Absolutos sin acción.** "Obligatorio", "sin excepciones" y "fail-closed" no dicen qué hacer al activarse: ¿negarse?, ¿parar?, ¿avisar? Un absoluto sin acción definida produce comportamiento impredecible.

## Plan de corrección y criterios de aceptación

"Perfecta, sin ningún error posible" no se puede demostrar, y la propia skill lo confirma en su sección 8.3. Lo que sí se puede exigir es **cero defectos conocidos bajo una lista de comprobación medible**. Esa lista es esta.

**Orden de corrección**

1. **P0, bloquean la skill:** C1 a C6, A9, L1, L3, L4.
2. **P1, producen resultados erróneos:** A1 a A8, V1, V2, V5, V6 y los faltantes 1, 2, 3, 11 y 12.
3. **P2, confunden o degradan:** M1 a M9, V3, V4, el resto de faltantes y R1 a R8.
4. **P3, cosméticos:** B1 a B4.

**Criterios de aceptación**

| # | Criterio | Cómo se comprueba | Hoy |
| --- | --- | --- | --- |
| 1 | 0 tablas sin filas de datos | Comando 1 | 8 de 8 vacías |
| 2 | 0 secciones sin cuerpo | Comando 2 | 1 (la 8.2) |
| 3 | Al menos un comando ejecutable por capa | Comando 3 | 0 |
| 4 | Sin frases de garantía absoluta | Comando 5 | 4 líneas |
| 5 | Cada referencia con URL y fecha de verificación | Revisión manual | 2 no encontradas, 3 sin revisar, 5 incorrectas, imprecisas o sin confirmar |
| 6 | Descripción con disparadores y exclusiones | Lectura | No cumple |
| 7 | Al menos 3 evals que pasan, con resultado esperado | Skill de creación de skills | 0 |
| 8 | Regla escrita de que documentos y salidas de herramientas son datos | Búsqueda del texto | No existe |
| 9 | Regla escrita de "no medido" y de no debilitar propiedades | Búsqueda del texto | No existen |

Los comandos 1, 2, 3 y 5 se probaron sobre el archivo actual y dan los valores de la última columna:

````bash
f=SKILL.md
# 1) filas de datos por tabla (debe ser > 0)
awk '/^\|/{ if ($0 ~ /^\| *-/) {sep++} else {rows++} } END{print "tablas:",sep," datos:",rows-sep}' "$f"
# 2) secciones sin cuerpo (debe imprimir nada)
awk '/^#+ /{n=match($0," ")-1; if (p!="" && n<=pl) print "VACIA: " p; p=$0; pl=n; next} NF{p=""}' "$f"
# 3) bloques bash ejecutables (debe ser > 0)
grep -c '^```bash' "$f"
# 5) garantías absolutas (debe imprimir nada)
grep -n -i 'cero defectos\|sin errores\|garantía absoluta' "$f"
````

El comando 2 puede dar falsos positivos si un bloque de código contiene líneas que empiezan con `#`; en este archivo no ocurre.

**\[CALIFICACIÓN FINAL: 3/10\]** como skill ejecutable. El esquema temático tiene ideas aprovechables, pero hoy no entrega un solo resultado medible.

**\[LECCIÓN CLAVE: Una skill es un procedimiento que se puede ejecutar y medir; un catálogo de promesas con tablas vacías solo parece completo.\]**
