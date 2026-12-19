
# skills-hades

Motor de auditoría forense estructural. 8 dimensiones medibles, cero dependencias fantasma.

## Instalación

```
bash install-hades.sh
npm install --no-audit --no-fund
node cli.mjs self-test
```

## Uso

```
node cli.mjs audit <archivo> --verbose
node cli.mjs audit-dir .
node cli.mjs validate
node cli.mjs self-test
node cli.mjs pack
```

## Regla R2

Dimensión que no aplica al tipo de archivo → `null`, no `0` ni `10`.

## Licencia

MIT.

