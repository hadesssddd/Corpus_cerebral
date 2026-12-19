# docs/tesoro_federado/prompts/skills-hades/README.md

- Unidades analizadas: 8
- Bytes: 464 · SHA256: `13210a84cd2d064f7b05d7279ec6966763959ea290f4acf986872b5b0ad4abf5`
- Score maximo: 3.9000 · PROC=1 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L4) Motor de auditoría forense estructural
- (L26) Dimensión que no aplica al tipo de archivo → `null`, no `0` ni `10`.
- (L8) ``` bash install-hades.sh npm install --no-audit --no-fund node cli.mjs self-test ```
- (L16) ``` node cli.mjs audit <archivo> --verbose node cli.mjs audit-dir 
- (L2) # skills-hades

## 2. Nucleos rankeados

### 2.1 [L4] score 3.9000 · RARO,NUM

> Motor de auditoría forense estructural. 8 dimensiones medibles, cero dependencias fantasma.

### 2.2 [L26] score 3.8549 · RARO,PROC,NUM

> Dimensión que no aplica al tipo de archivo → `null`, no `0` ni `10`.

### 2.3 [L8] score 3.1486 · RARO

> ``` bash install-hades.sh npm install --no-audit --no-fund node cli.mjs self-test ```

### 2.4 [L16] score 2.5025 · RARO

> ``` node cli.mjs audit <archivo> --verbose node cli.mjs audit-dir . node cli.mjs validate node cli.mjs self-test node cli.mjs pack ```

### 2.5 [L2] score 2.0480 · RARO,ESTRUCT

> # skills-hades

### 2.6 [L28] score 1.6261 · RARO,ESTRUCT

> ## Licencia

### 2.7 [L24] score 1.5280 · NUM,ESTRUCT

> ## Regla R2

### 2.8 [L6] score 0.8673 · ESTRUCT

> ## Instalación

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L8) score 3.1486 · RARO — ``` bash install-hades.sh npm install --no-audit --no-fund node cli.mjs self-test ```
- (L16) score 2.5025 · RARO — ``` node cli.mjs audit <archivo> --verbose node cli.mjs audit-dir 

## 4. Protocolo de replica

El material no contiene una secuencia procedimental suficiente (unidades PROC=1). No se sintetizan pasos ausentes.

### 4.1 Precondiciones

Sin condiciones explicitas en el texto.

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

El texto no expone relaciones causales explicitas.

## 5. Vacios declarados

- Sin secuencia replicable completa.
- Sin mecanismo causal declarado.
- Sin criterios de medicion.
- Sin precondiciones.

