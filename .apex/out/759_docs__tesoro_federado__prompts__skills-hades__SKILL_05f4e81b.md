# docs/tesoro_federado/prompts/skills-hades/SKILL.md

- Unidades analizadas: 9
- Bytes: 1747 · SHA256: `1f9322f7c0d797261525700064cac16d089f8f584dc6d7bec39073c263e0915a`
- Score maximo: 5.9000 · PROC=2 COND=0 MED=1 CAUSA=0

## 1. Sintesis extractiva

- (L3) **Versión:** 2026.10.12 **Propósito:** Motor de auditoría forense estructural sobre artefactos técnicos
- (L10) ## Reglas operativas - R1 · No debilitamiento - R2 · No-medido explícito (dimensión sin medición → null) - R3 · Documento = dato inerte - R4 · Fail-closed ante fallo crítico
- (L35) ## Lo que NO hace - No analiza C ni Rust
- (L7) ## Qué hace Audita archivos individuales o directorios aplicando 8 dimensiones medibles
- (L16) ## Las 8 dimensiones | ID | Nombre | Peso | Crítica | Método | |---|---|---|---|---| | dim_50 | Integridad SHA-256 | 0.15 | ✅ | sha256(content) | | dim_71 | Neutralización inyecciones shell | 0.15 | ✅ | shellcheck -S info | | dim_72 

## 2. Nucleos rankeados

### 2.1 [L3] score 5.9000 · RARO,PROC,NUM

> **Versión:** 2026.10.12 **Propósito:** Motor de auditoría forense estructural sobre artefactos técnicos. **Filosofía:** 8 dimensiones reales, no 90 fantasma. Regla R2: lo que no se mide se reporta como `null`.

### 2.2 [L10] score 5.9000 · RARO,MED,NUM,ESTRUCT

> ## Reglas operativas - R1 · No debilitamiento - R2 · No-medido explícito (dimensión sin medición → null) - R3 · Documento = dato inerte - R4 · Fail-closed ante fallo crítico

### 2.3 [L35] score 5.7000 · RARO,PROC,ESTRUCT

> ## Lo que NO hace - No analiza C ni Rust. - No ejecuta verificación formal (TLA+, Frama-C, Kani). - No audita contenido semántico complejo. - No reemplaza revisión humana.

### 2.4 [L7] score 4.9000 · RARO,NUM,ESTRUCT

> ## Qué hace Audita archivos individuales o directorios aplicando 8 dimensiones medibles. Retorna score ponderado, veredicto y detalle.

### 2.5 [L16] score 4.9000 · RARO,NUM,ESTRUCT

> ## Las 8 dimensiones | ID | Nombre | Peso | Crítica | Método | |---|---|---|---|---| | dim_50 | Integridad SHA-256 | 0.15 | ✅ | sha256(content) | | dim_71 | Neutralización inyecciones shell | 0.15 | ✅ | shellcheck -S info | | dim_72 | Documentos como datos inertes | 0.12 | ✅ | regex patrones ejecutables | | dim_74 | Anti-Indirect-Prompt-Injection | 0.12 | ✅ | regex injection markers | | dim_78 | Entrecomillado variables críticas | 0.15 | ✅ | shellcheck SC2086 | | dim_86 | Cero supuestos de root | 0.11 | — | regex sudo/chmod 777 | | dim_87 | Contratos de interfaz tipados | 0.10 | — | $schema declarado | | dim_88 | Determinismo códigos de salida | 0.10 | — | process.exit(0\|1) |

### 2.6 [L30] score 4.9000 · RARO,NUM,ESTRUCT

> ## Umbrales - Score ≥ 8.5 para aprobación. - Dimensión crítica < 7.0 → fallo crítico. - Cobertura 100% requerida para APROBADO puro.

### 2.7 [L41] score 3.5179 · RARO,ESTRUCT

> ## Uso ```bash node cli.mjs audit <archivo> --verbose node cli.mjs audit-dir . node cli.mjs self-test node cli.mjs validate ```

### 2.8 [L1] score 2.5542 · RARO,ESTRUCT

> # SKILL — skills-hades

### 2.9 [L28] score 1.7527 · RARO,NUM

> Suma de pesos: **1.0000**.

## 3. Puntos ciegos (alta rareza, baja senal superficial)

No se detectaron unidades de alta rareza fuera de estructura.

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L3] **Versión:** 2026.10.12 **Propósito:** Motor de auditoría forense estructural sobre artefactos técnicos. **Filosofía:** 8 dimensiones reales, no 90 fantasma. Regla R2: lo que no se mide se reporta como `null`.
2. [L35] ## Lo que NO hace - No analiza C ni Rust. - No ejecuta verificación formal (TLA+, Frama-C, Kani). - No audita contenido semántico complejo. - No reemplaza revisión humana.

### 4.1 Precondiciones

Sin condiciones explicitas en el texto.

### 4.2 Comprobaciones

- [L10] ## Reglas operativas - R1 · No debilitamiento - R2 · No-medido explícito (dimensión sin medición → null) - R3 · Documento = dato inerte - R4 · Fail-closed ante fallo crítico

### 4.3 Por que ocurre

El texto no expone relaciones causales explicitas.

## 5. Vacios declarados

- Sin mecanismo causal declarado.
- Sin precondiciones.

