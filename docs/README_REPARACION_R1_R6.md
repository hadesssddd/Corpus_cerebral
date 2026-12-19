# Reparación Quirúrgica R-1 a R-6 — Operación Predator-SearXNG

## Archivos entregados

| Archivo | Reparación | Uso |
|---|---|---|
| `aplicar_R1_R6.sh` | R-4, R-5, R-6 | Script idempotente que parchea `package.json`, `start-searxng.sh` y `settings.yml` en el dispositivo |
| `ai_studio_code_v11x_PARCHADO.js` | R-1, R-2 | Reemplazo completo del generador del Compendio |
| `fix_compendio_v11x_PARCHADO.sh` | R-1, R-3 | Reemplazo completo del generador del .docx de Predator |
| `start-searxng_v11x_PARCHADO.sh` | R-5 | Reemplazo completo del arranque de SearXNG |
| `settings_v11x_PARCHADO.yml` | R-6 | Plantilla con `secret_key` a inyectar |
| `package_v11x_PARCHADO.json` | R-4 | Pin `docx@9.14.0` |

## Aplicación en Termux

1. Copiar los archivos al HOME del dispositivo.
2. Ejecutar `bash aplicar_R1_R6.sh`.
3. Copiar los archivos parcheados a sus destinos originales:

```bash
cp -f ai_studio_code_v11x_PARCHADO.js "$HOME/ai_studio_code (10).js"
cp -f fix_compendio_v11x_PARCHADO.sh  "$HOME/fix_compendio.sh"
cp -f start-searxng_v11x_PARCHADO.sh  "$HOME/.shortcuts/start-searxng.sh"
cp -f settings_v11x_PARCHADO.yml      "$HOME/.config/searxng/settings.yml"
# Inyectar clave real (R-6):
NEW_KEY=$(openssl rand -hex 32)
sed -i "s/PENDIENTE_INYECTAR/$NEW_KEY/" "$HOME/.config/searxng/settings.yml"
```

## Verificación

```
# R-4
grep '"docx": "9.14.0"' "$HOME/package.json" && echo "R-4 PASS"

# R-5
grep -c 'searxng.log"' "$HOME/.shortcuts/start-searxng.sh"  # debe ser >>, no >

# R-6
grep -c ultrasecretkey "$HOME/.config/searxng/settings.yml"  # debe ser 0
grep -Eq 'secret_key: "[0-9a-f]{64}"' "$HOME/.config/searxng/settings.yml" && echo "R-6 PASS"

# R-1/R-2
node --check "$HOME/ai_studio_code (10).js" && echo "JS PASS"

# R-1/R-3
bash -n "$HOME/fix_compendio.sh" && echo "Bash PASS"
```

## Restricciones respetadas

- Tor/SOCKS5h/bind 127.0.0.1 intactos.
- Estructura de los documentos Word intacta.
- Ningún motor de búsqueda, formato de salida ni configuración de UI eliminado.
- Solo se parchearon las líneas específicas de R-1 a R-6.

