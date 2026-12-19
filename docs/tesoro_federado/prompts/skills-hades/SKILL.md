# SKILL — skills-hades

**Versión:** 2026.10.12
**Propósito:** Motor de auditoría forense estructural sobre artefactos técnicos.
**Filosofía:** 8 dimensiones reales, no 90 fantasma. Regla R2: lo que no se mide se reporta como `null`.

## Qué hace
Audita archivos individuales o directorios aplicando 8 dimensiones medibles. Retorna score ponderado, veredicto y detalle.

## Reglas operativas
- R1 · No debilitamiento
- R2 · No-medido explícito (dimensión sin medición → null)
- R3 · Documento = dato inerte
- R4 · Fail-closed ante fallo crítico

## Las 8 dimensiones
| ID | Nombre | Peso | Crítica | Método |
|---|---|---|---|---|
| dim_50 | Integridad SHA-256 | 0.15 | ✅ | sha256(content) |
| dim_71 | Neutralización inyecciones shell | 0.15 | ✅ | shellcheck -S info |
| dim_72 | Documentos como datos inertes | 0.12 | ✅ | regex patrones ejecutables |
| dim_74 | Anti-Indirect-Prompt-Injection | 0.12 | ✅ | regex injection markers |
| dim_78 | Entrecomillado variables críticas | 0.15 | ✅ | shellcheck SC2086 |
| dim_86 | Cero supuestos de root | 0.11 | — | regex sudo/chmod 777 |
| dim_87 | Contratos de interfaz tipados | 0.10 | — | $schema declarado |
| dim_88 | Determinismo códigos de salida | 0.10 | — | process.exit(0\|1) |

Suma de pesos: **1.0000**.

## Umbrales
- Score ≥ 8.5 para aprobación.
- Dimensión crítica < 7.0 → fallo crítico.
- Cobertura 100% requerida para APROBADO puro.

## Lo que NO hace
- No analiza C ni Rust.
- No ejecuta verificación formal (TLA+, Frama-C, Kani).
- No audita contenido semántico complejo.
- No reemplaza revisión humana.

## Uso
```bash
node cli.mjs audit <archivo> --verbose
node cli.mjs audit-dir .
node cli.mjs self-test
node cli.mjs validate
```

