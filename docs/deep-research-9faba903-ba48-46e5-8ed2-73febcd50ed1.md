# Repositorios GitHub de componentes electrónicos y proyectos caseros — Informe de investigación

**Run ID:** 9faba903-ba48-46e5-8ed2-73febcd50ed1 · **Fecha:** 2026-11-10
**Fuentes ejecutadas:** Paso 1 (search, deepFetch=1) · **Pasos omitidos por presupuesto:** 14

---

## 1. Veredicto directo

El ecosistema de componentes electrónicos y proyectos DIY en GitHub se articula en **tres capas**:

| Capa | Repositorio canónico | Función |
|---|---|---|
| **Índice maestro** | `kitspace/awesome-electronics` | Lista curada de 153 recursos: EDA, simuladores, KiCad, búsqueda de partes, inventario, plataformas de proyectos, blogs, foros, vídeos |
| **Componentes / CAD** | `kicad/kicad-symbols`, `kitspace/kicad_footprints`, `adafruit/Adafruit-Eagle-Library`, `sparkfun/SparkFun-Eagle-Libraries` | Símbolos, footprints y librerías de fabricantes reales |
| **Proyectos / inventario** | `way2pramil/awesome-kicad-projects`, `Part-DB/Part-DB`, `inventree/InvenTree` | Proyectos abiertos con PCB en KiCad y gestión de stock de componentes |

**Mejor repositorio único de referencia:** `kitspace/awesome-electronics` — es la lista mantenida, con estructura por secciones y enlaces verificados a sub-listas por herramienta.

---

## 2. Índices maestros (awesome-lists)

### 2.1 `kitspace/awesome-electronics` — la referencia canónica

- Lista curada para ingenieros electrónicos y hobbyistas.
- Estructura confirmada por secciones: *Learning, Documentation, Simulators, Gerber Viewers, Free EDA Packages, Paid EDA Packages, CAD Specific, PCB Batching Services, Part Search Engines, Project Sharing Platforms, Inventory Management and Purchasing, Miscellaneous Software Projects, Development Board Retailers, Blogs, Forums, Podcasts, Videos, Subscription Kit Services, 3D Part Models, Other Lists, Arabic Section*.
- Enlaza explícitamente a otras listas: `PwnKitteh/InsanelyCheapElectronics`, `intajay/open-electronics`, `Vitorian/awesome-fpga`, `cajt/list_of_robot_electronics`, `embedded-boston/awesome-embedded-systems`, `delftopenhardware/awesome-open-hardware`, `upb-lea/awesome-open-source-power-electronics`, `TM90/awesome-hwd-tools`, `kelu124/awesome-latticeFPGAs`.
- URL: https://github.com/kitspace/awesome-electronics

### 2.2 Listas secundarias detectadas

| Repositorio ↕▾ | Naturaleza ↕▾ |
|---|---|
| −`techgaun/awesome-electronics` | Lista personal DIY, menos mantenida |
| −`delftopenhardware/awesome-open-hardware` | Enfoque hardware abierto (OSHW), mantenido por TU Delft |
| −`way2pramil/awesome-kicad-projects` | Proyectos OSHW con PCB diseñada en KiCad |
⚙

### 2.3 Agregadores dinámicos

- `github.com/topics/electronics` y `github.com/topics/electronics-projects` — descubrimiento por topic, complementan a las listas estáticas.
- `awesome-repositories.com/f/awesome-lists/devtools/hardware-design-and-modeling` — ranking 2026 por relevancia/estrellas/actividad (fuente terciaria, no GitHub nativo).

---

## 3. Repositorios de componentes (CAD real)

### 3.1 KiCad — el estándar abierto

| Repositorio ↕▾ | Contenido ↕▾ |
|---|---|
| −`kicad/kicad-symbols` | Símbolos esquemáticos oficiales |
| −`kicad/kicad-footprints` (vía Footprint Collection) | Footprints oficiales |
| −`kitspace/kicad_footprints` | Colección agregada de todos los footprints KiCad disponibles online + scripts de gestión |
| −`openscopeproject/InteractiveHtmlBom` | Generación de BOM HTML para pick-and-place manual |
| −`INTI-CMNB/KiBot` | Generación scriptable de fabricación y documentación |
| −`xesscorp/kicad-3rd-party-tools` | Herramientas de terceros para KiCad |
⚙

### 3.2 Eagle — librerías de fabricantes

- `adafruit/Adafruit-Eagle-Library` — librería oficial de Adafruit.
- `sparkfun/SparkFun-Eagle-Libraries` — librería oficial de SparkFun.

### 3.3 Altium

- `.IntLib` y `.PcbLib` de distintos fabricantes documentados en `altium.com/documentation/other_installers#!libraries`.

---

## 4. Gestión de inventario de componentes (proyectos caseros a escala)

| Proyecto ↕▾ | Stack ↕▾ | Rasgo diferencial ↕▾ |
|---|---|---|
| −`Part-DB/Part-DB` | Web, open source | Sistema de permisos, generador de códigos de barras |
| −`InvenTree/InvenTree` | Web, open source | Búsqueda paramétrica, API extensa, sistema de plugins |
| −`PartsBox` (servicio web, no GitHub) | SaaS | Integración Octopart |
⚙

Para un proyecto casero con más de ~50 referencias de componentes, `InvenTree` es la opción mantenida y extensible.

---

## 5. Simuladores y EDA open source (contexto de uso)

- **Simulación analógica/mixta:** `ngspice` (open source), `Qucs`, `Qucs-S`, `GeckoCIRCUITS` (`geckocircuits/GeckoCIRCUITS`), `Circuit JS/Falstad`.
- **Verilog HDL:** `Verilator`, `Icarus Verilog`.
- **EDA open source:** `KiCad`, `gEDA`, `LibrePCB`, `Horizon EDA` (`horizon-eda/horizon`), `tscircuit` (schematic + PCB en React).
- **Visores Gerber online:** Tracespace, Gerblook, Mayhew Labs 3dpcb, CircuitPeople, Stackrate.
- **Visor KiCad online:** `KiCanvas` (`kicanvas.org`).

---

## 6. Plataformas de proyectos y búsqueda de partes

**Compartir proyectos:** Kitspace (`kitspace.org`), Hackaday.io, Hackster.io, InventHub (Git-based), CADLAB (Git-based), Eyrie (visor Eagle/KiCad online), WikiFactory, Instructables.

**Buscar partes:** Octopart, Findchips, Parts.io, Electronic Component Search Engine (símbolos + footprints + 3D gratis), Yoo Need One (base de marcado SMD), JLCSearch (`jlcsearch.tscircuit.com`, componentes JLC en stock).

**Fabricación PCB:** PCBShopper (comparador), OSH Park, Aisler, Dirty PCBs, JLCPCB, PCBWay.

---

## 7. Modelo 3D y retailers

- **3D:** GrabCAD (biblioteca de componentes), 3D ContentCentral.
- **Retailers de placas de desarrollo:** SparkFun, Adafruit, Tindie (marketplace de makers).
- **Kits por suscripción:** AdaBox (Adafruit), HackerBoxes.

---

## 8. Huecos no cubiertos (pasos omitidos por presupuesto)

Los 14 pasos restantes del plan no se ejecutaron. Quedaron sin verificar:

1. **Ecosistemas Arduino y ESP32/ESP8266/ESPHome** — no se confirmaron repositorios específicos de librerías de sensores ni de proyectos domóticos.
2. **Raspberry Pi** — no se rastrearon repositorios de proyectos con esa plataforma.
3. **OSHW formal** — no se verificó la Open Source Hardware Association ni repositorios con certificación OSHW.
4. **Bases de datos SPICE** — no se localizaron repositorios de modelos SPICE abiertos.
5. **Fritzing** — no se evaluó su repositorio de partes.
6. **Fuentes en español** — no se cubrieron comunidades hispanas de electrónica DIY en GitHub.
7. **Verificación de actividad/estrellas** — no se hizo fetch directo a `kicad/kicad-symbols` ni a `arduino/Arduino` para confirmar métricas actuales a 2026.

---

## 9. Recomendación operativa

**Para empezar un proyecto casero hoy:**

1. Clonar `kitspace/awesome-electronics` como índice de consulta.
2. Instalar KiCad y enlazar `kitspace/kicad_footprints` como librería adicional.
3. Si el proyecto supera 30 componentes, desplegar `InvenTree` en local para stock.
4. Buscar componentes con stock real en `JLCSearch` antes de fijar el BOM.
5. Revisar `way2pramil/awesome-kicad-projects` para no rediseñar lo ya abierto.

**Fuente primaria de este informe:** https://github.com/kitspace/awesome-electronics (leída vía deepFetch en el Paso 1).

---

*Informe generado a partir del Paso 1 únicamente. Para cerrar los huecos de la sección 8, reactivar DeepResearch y re-ejecutar los pasos 2-15 del plan.*
