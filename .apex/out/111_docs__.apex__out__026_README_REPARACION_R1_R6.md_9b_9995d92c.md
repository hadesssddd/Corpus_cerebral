# docs/.apex/out/026_README_REPARACION_R1_R6.md_9b749884.md

- Unidades analizadas: 42
- Bytes: 4265 · SHA256: `3e9212af61e98bbaf348d5a2f4b3f71014ef926d63a3a565987b64f9d575327a`
- Score maximo: 6.4000 · PROC=5 COND=0 MED=1 CAUSA=1

## 1. Sintesis extractiva

- (L73) 1
- (L9) - (L39) # R-6 grep -c ultrasecretkey "$HOME/.config/searxng/settings.yml" # debe ser 0 grep -Eq 'secret_key: "[0-9a-f]{64}"' "$HOME/.config/searxng/settings.yml" && echo "R-6 PASS" - (L36) # R-5 grep -c 'searxng.log"' "$HOME/.shortcuts/star
- (L19) > # R-6 grep -c ultrasecretkey "$HOME/.config/searxng/settings.yml" # debe ser 0 grep -Eq 'secret_key: "[0-9a-f]{64}"' "$HOME/.config/searxng/settings.yml" && echo "R-6 PASS"
- (L23) > # R-5 grep -c 'searxng.log"' "$HOME/.shortcuts/start-searxng.sh" # debe ser >>, no >
- (L3) - Unidades analizadas: 14 - Bytes: 2069 · SHA256: `58cc0cbd24948f8b46f6bc52d1285921c6a2211736f04b1a0bd54361e5b0dcc2` - Score maximo: 6.4000 · PROC=2 COND=0 MED=0 CAUSA=0

## 2. Nucleos rankeados

### 2.1 [L73] score 6.4000 · RARO,PROC,NUM,ESTRUCT

> 1. [L36] # R-5 grep -c 'searxng.log"' "$HOME/.shortcuts/start-searxng.sh" # debe ser >>, no > 2. [L39] # R-6 grep -c ultrasecretkey "$HOME/.config/searxng/settings.yml" # debe ser 0 grep -Eq 'secret_key: "[0-9a-f]{64}"' "$HOME/.config/searxng/settings.yml" && echo "R-6 PASS"

### 2.2 [L9] score 5.9000 · RARO,PROC,NUM

> - (L39) # R-6 grep -c ultrasecretkey "$HOME/.config/searxng/settings.yml" # debe ser 0 grep -Eq 'secret_key: "[0-9a-f]{64}"' "$HOME/.config/searxng/settings.yml" && echo "R-6 PASS" - (L36) # R-5 grep -c 'searxng.log"' "$HOME/.shortcuts/start-searxng.sh" # debe ser >>, no > - (L16) 1 - (L5) | Archivo | Reparación | Uso | |---|---|---| | `aplicar_R1_R6.sh` | R-4, R-5, R-6 | Script idempotente que parchea `package.json`, `start-searxng.sh` y `settings.yml` en el dispositivo | | `ai_studio_code_v11x_PARCHADO.js` | R-1, R-2 | Ree - (L1) # Reparación Quirúrgica R-1 a R-6 — Operación Predator-SearXNG

### 2.3 [L19] score 5.4000 · RARO,PROC,NUM

> > # R-6 grep -c ultrasecretkey "$HOME/.config/searxng/settings.yml" # debe ser 0 grep -Eq 'secret_key: "[0-9a-f]{64}"' "$HOME/.config/searxng/settings.yml" && echo "R-6 PASS"

### 2.4 [L23] score 5.1405 · RARO,PROC,NUM

> > # R-5 grep -c 'searxng.log"' "$HOME/.shortcuts/start-searxng.sh" # debe ser >>, no >

### 2.5 [L3] score 4.4000 · RARO,NUM

> - Unidades analizadas: 14 - Bytes: 2069 · SHA256: `58cc0cbd24948f8b46f6bc52d1285921c6a2211736f04b1a0bd54361e5b0dcc2` - Score maximo: 6.4000 · PROC=2 COND=0 MED=0 CAUSA=0

### 2.6 [L90] score 4.2533 · RARO,MED

> - Sin mecanismo causal declarado. - Sin criterios de medicion. - Sin precondiciones.

### 2.7 [L27] score 3.9000 · RARO,NUM

> > 1. Copiar los archivos al HOME del dispositivo. 2. Ejecutar `bash aplicar_R1_R6.sh`. 3. Copiar los archivos parcheados a sus destinos originales:

### 2.8 [L31] score 3.9000 · RARO,NUM

> > | Archivo | Reparación | Uso | |---|---|---| | `aplicar_R1_R6.sh` | R-4, R-5, R-6 | Script idempotente que parchea `package.json`, `start-searxng.sh` y `settings.yml` en el dispositivo | | `ai_studio_code_v11x_PARCHADO.js` | R-1, R-2 | Reemplazo completo del generador del Compendio | | `fix_compendio_v11x_PARCHADO.sh` | R-1, R-3 | Reemplazo completo del generador del .docx de Predator | | `start-searxng_v11x_PARCHADO.sh` | R-5 | Reemplazo completo del arranque de SearXNG | | `settings_v11x_PARCHADO.yml` | R-6 | Plantilla con `secret_key` a inyectar | | `package_v11x_PARCHADO.json` | R-4 | Pin `docx@9.14.0` |

### 2.9 [L39] score 3.9000 · RARO,NUM

> > - Tor/SOCKS5h/bind 127.0.0.1 intactos. - Estructura de los documentos Word intacta. - Ningún motor de búsqueda, formato de salida ni configuración de UI eliminado. - Solo se parchearon las líneas específicas de R-1 a R-6.

### 2.10 [L43] score 3.9000 · RARO,NUM

> > ```bash cp -f ai_studio_code_v11x_PARCHADO.js "$HOME/ai_studio_code (10).js" cp -f fix_compendio_v11x_PARCHADO.sh "$HOME/fix_compendio.sh" cp -f start-searxng_v11x_PARCHADO.sh "$HOME/.shortcuts/start-searxng.sh" cp -f settings_v11x_PARCHADO.yml "$HOME/.config/searxng/settings.yml" # Inyectar clave real (R-6): NEW_KEY=$(openssl rand -hex 32) sed -i "s/PENDIENTE_INYECTAR/$NEW_KEY/" "$HOME/.config/searxng/settings.yml" ```

### 2.11 [L65] score 3.7000 · RARO,NUM,ESTRUCT

> ## 3. Puntos ciegos (alta rareza, baja senal superficial)

### 2.12 [L69] score 3.5710 · RARO,PROC,NUM,ESTRUCT

> ## 4. Protocolo de replica

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L90) score 4.2533 · RARO,MED — - Sin mecanismo causal declarado
- (L86) score 2.2000 · RARO — El texto no expone relaciones causales explicitas.
- (L67) score 2.0000 · RARO — No se detectaron unidades de alta rareza fuera de estructura.
- (L71) score 1.5824 · RARO — Pasos presentes en el material, en orden de aparicion:
- (L59) score 1.5666 · RARO — > ## Restricciones respetadas

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L9] - (L39) # R-6 grep -c ultrasecretkey "$HOME/.config/searxng/settings.yml" # debe ser 0 grep -Eq 'secret_key: "[0-9a-f]{64}"' "$HOME/.config/searxng/settings.yml" && echo "R-6 PASS" - (L36) # R-5 grep -c 'searxng.log"' "$HOME/.shortcuts/start-searxng.sh" # debe ser >>, no > - (L16) 1 - (L5) | Archivo | Reparación | Uso | |---|---|---| | `aplicar_R1_R6.sh` | R-4, R-5, R-6 | Script idempotente que parchea `package.json`, `start-searxng.sh` y `settings.yml` en el dispositivo | | `ai_studio_code_v11x_PARCHADO.js` | R-1, R-2 | Ree - (L1) # Reparación Quirúrgica R-1 a R-6 — Operación Predator-SearXNG
2. [L19] > # R-6 grep -c ultrasecretkey "$HOME/.config/searxng/settings.yml" # debe ser 0 grep -Eq 'secret_key: "[0-9a-f]{64}"' "$HOME/.config/searxng/settings.yml" && echo "R-6 PASS"
3. [L23] > # R-5 grep -c 'searxng.log"' "$HOME/.shortcuts/start-searxng.sh" # debe ser >>, no >
4. [L69] ## 4. Protocolo de replica
5. [L73] 1. [L36] # R-5 grep -c 'searxng.log"' "$HOME/.shortcuts/start-searxng.sh" # debe ser >>, no > 2. [L39] # R-6 grep -c ultrasecretkey "$HOME/.config/searxng/settings.yml" # debe ser 0 grep -Eq 'secret_key: "[0-9a-f]{64}"' "$HOME/.config/searxng/settings.yml" && echo "R-6 PASS"

### 4.1 Precondiciones

Sin condiciones explicitas en el texto.

### 4.2 Comprobaciones

- [L90] - Sin mecanismo causal declarado. - Sin criterios de medicion. - Sin precondiciones.

### 4.3 Por que ocurre

- [L84] ### 4.3 Por que ocurre

## 5. Vacios declarados

- Sin precondiciones.

