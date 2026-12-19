# docs/.apex/cache/353866d05e53b2f37ea33e6a7d0cd3f7b747c42b38ece679e765fced2e45f83d.txt

- Unidades analizadas: 44
- Bytes: 8473 · SHA256: `353866d05e53b2f37ea33e6a7d0cd3f7b747c42b38ece679e765fced2e45f83d`
- Score maximo: 8.4000 · PROC=5 COND=5 MED=0 CAUSA=1

## 1. Sintesis extractiva

- (L50) Confirmado como reto nuevo de v4
- (L54) El repo `EdgeTypE/better-deepseek` no se pudo fetchear (paso 7 saltado), así que no confirmé si existe una plantilla de handoff o los "2 system prompts existentes" que mencionas
- (L138) **15/18 no es el techo real.** El bloqueo 13 es un bug de configuración con fix de una línea (`solc_version = "0.8.25"`)
- (L13) ### 1.2
- (L23) Las direcciones de `singletonCopy` y `proxyFactory` **no son constantes hardcodeadas**: se derivan del **codehash del bytecode compilado**

## 2. Nucleos rankeados

### 2.1 [L50] score 8.4000 · RARO,DEF,PROC,COND,NUM

> Confirmado como reto nuevo de v4. El commit pendiente (`git add test/withdrawal/Withdrawal.t.sol && git commit -m "Solve challenge 18 - Withdrawal"`) es correcto y conveniente para no perder el working tree si Termux se cierra. No pude verificar la solución canónica (paso 8 saltado).

### 2.2 [L54] score 8.4000 · RARO,DEF,PROC,COND,NUM

> El repo `EdgeTypE/better-deepseek` no se pudo fetchear (paso 7 saltado), así que no confirmé si existe una plantilla de handoff o los "2 system prompts existentes" que mencionas. El handoff `~/web3-session-handoff.md` sigue siendo tu fuente de verdad local; la actualización a 15/18 con los `sed` que te pasé es responsabilidad tuya en Termux.

### 2.3 [L138] score 7.5000 · RARO,DEF,PROC,NUM

> **15/18 no es el techo real.** El bloqueo 13 es un bug de configuración con fix de una línea (`solc_version = "0.8.25"`). Los bloqueos 8 y 17 son plausibles de resolver con `evm_version = "paris"` o una versión de Foundry con revm más permisivo, pero **no lo confirmé** en esta investigación. El handoff debe reflejar que 13 es solucionable, y 8/17 son "pendientes de verificar fix de evm_version", no "limitaciones del entorno" cerradas.

### 2.4 [L13] score 7.3000 · RARO,DEF,NUM,ESTRUCT

> ### 1.2. Bloqueo 13 — Wallet Mining: **NO es limitación del entorno, es un bug de configuración**

### 2.5 [L23] score 6.9000 · RARO,DEF,COND,NUM

> Las direcciones de `singletonCopy` y `proxyFactory` **no son constantes hardcodeadas**: se derivan del **codehash del bytecode compilado**. Si compilas con `solc 0.8.37` en lugar de `0.8.25` (versión base de v4), el bytecode cambia (incluido el metadata hash), el codehash cambia, y las direcciones CREATE2 cambian. Por eso `USER_DEPOSIT_ADDRESS = 0xCe07CF30B540Bb84ceC5dA5547e1cb4722F9E496` deja de coincidir y el salt enumerado no colisiona.

### 2.6 [L103] score 6.8000 · RARO,DEF,NUM,ESTRUCT

> ## Numeración El repo oficial theredguild/damn-vulnerable-defi NO usa numeración numérica. Los retos se identifican por slug. La numeración 1-18 es convención local. EOF

### 2.7 [L7] score 6.3000 · RARO,DEF,NUM

> El repositorio oficial de Damn Vulnerable DeFi v4 es **`theredguild/damn-vulnerable-defi`** (The Red Guild), no `OpenZeppelin/damn-vulnerable-defi` (ese es la versión legacy con node v12.20.0). La versión de referencia citada por los writeups es **v4.1.0**, y el runner es **Foundry** (`forge test --mp test/<challenge-name>/<ChallengeName>.t.sol`).

### 2.8 [L9] score 6.3000 · RARO,DEF,NUM

> **Hallazgo crítico:** el repo **no usa numeración numérica** en las carpetas. Cada reto se identifica por slug (`puppet`, `wallet-mining`, `curvy-puppet`, `withdrawal`, etc.). La numeración 1–18 de tu handoff es una **convención propia**, no del repo. Esto es relevante para el handoff: conviene documentar el mapeo número→slug para que la próxima sesión no dependa de una numeración inventada.

### 2.9 [L11] score 6.3000 · RARO,DEF,NUM

> La lista de slugs confirmada (18 retos) incluye: ABI Smuggling, Backdoor, Climber, Compromised, Curvy Puppet, Free Rider, Naive Receiver, Puppet (v1, v2, v3), Selfie, Shards, Side Entrance, The Rewarder, Truster, Unstoppable, Wallet Mining, Withdrawal. Esto valida que **18 es el total** y que los bloqueos 8/13/17 corresponden a **Puppet V1, Wallet Mining y Curvy Puppet**.

### 2.10 [L15] score 6.3000 · RARO,DEF,NUM

> Esta es la conclusión más importante del research. El `setUp()` del reto oficial despliega `singletonCopy` y `proxyFactory` mediante `SafeSingletonFactory` con CREATE2:

### 2.11 [L34] score 5.8000 · RARO,DEF,NUM

> Recompilar (`forge clean && forge build`) y re-ejecutar `forge test --mp test/wallet-mining/WalletMining.t.sol`. El reto 13 debería pasar. **No es un bloqueo irresoluble.**

### 2.12 [L38] score 5.8000 · RARO,DEF,NUM

> El anuncio oficial de v4 (16 julio 2024) confirma que **Curvy Puppet es un reto nuevo de v4** (junto con Shards, Withdrawal y The Rewarder rework), con contratos en Solidity 0.8.25. El fallo `InvalidJump` en el pool de Curve `0xDC24316b...` apunta a **bytecode Vyper antiguo forkeado desde mainnet**, no a código del reto. Puppet V1 es un reto legacy modernizado que preserva el artefacto `UniswapV1Exchange.json` (bytecode Vyper pre-0.2.x).

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L42) score 3.2000 · RARO — - `evm_version = "paris"` o `"london"` en `foundry.toml` - Usar una versión de Foundry con revm más permisivo - En último caso, mockear el pool/artefacto en el test (rompe la fidelidad del reto, no recomendado para el handoff)
- (L27) score 0.6153 · RARO — **Fix concreto para tu Termux:**

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L50] Confirmado como reto nuevo de v4. El commit pendiente (`git add test/withdrawal/Withdrawal.t.sol && git commit -m "Solve challenge 18 - Withdrawal"`) es correcto y conveniente para no perder el working tree si Termux se cierra. No pude verificar la solución canónica (paso 8 saltado).
2. [L54] El repo `EdgeTypE/better-deepseek` no se pudo fetchear (paso 7 saltado), así que no confirmé si existe una plantilla de handoff o los "2 system prompts existentes" que mencionas. El handoff `~/web3-session-handoff.md` sigue siendo tu fuente de verdad local; la actualización a 15/18 con los `sed` que te pasé es responsabilidad tuya en Termux.
3. [L114] | Requisito ↕▾ | Estado ↕▾ | Evidencia ↕▾ | |---|---|---| | −Repo canónico identificado | ✅ | `theredguild/damn-vulnerable-defi` (v4.1.0) | | −Total de retos confirmado (18) | ✅ | Lista de slugs del repo | | −Bloqueo 13 diagnosticado | ✅ | Causa raíz: solc 0.8.37 vs 0.8.25; fix con `solc_version` | | −Bloqueo 13 solucionable | ✅ | Solución de referencia usa `pragma =0.8.25` | | −Bloqueo 8 diagnosticado | ⚠️ Parcial | Hipótesis Vyper/evm_version; sin confirmar | | −Bloqueo 17 diagnosticado | ⚠️ Parcial | Reto nuevo v4; pool Curve forkeado; sin confirmar fix | | −Reto 18 confirmado | ✅ | Reto nuevo v4 (Withdrawal) | | −Solución reto 18 verificada | ❌ | Paso 8 saltado por budget | | −Handoff actualizado | ⏳ | Script listo; ejecución en Termux por el usuario | | −System prompts verificados | ❌ | Paso 7 saltado por budget | ⚙
4. [L130] - **Paso 2/3:** fix exacto de `InvalidJump` en Puppet V1 (evm_version, versión de Foundry/revm, CVE-2020-37288). - **Paso 5:** confirmación del pool Curve `0xDC24316b` y su bytecode Vyper en Curvy Puppet. - **Paso 6:** configuración de `evm_version` en Foundry Termux/Android. - **Paso 7:** repo `EdgeTypE/better-deepseek` (system prompts / plantilla handoff). - **Paso 8:** solución canónica del reto 18 (Withdrawal).
5. [L138] **15/18 no es el techo real.** El bloqueo 13 es un bug de configuración con fix de una línea (`solc_version = "0.8.25"`). Los bloqueos 8 y 17 son plausibles de resolver con `evm_version = "paris"` o una versión de Foundry con revm más permisivo, pero **no lo confirmé** en esta investigación. El handoff debe reflejar que 13 es solucionable, y 8/17 son "pendientes de verificar fix de evm_version", no "limitaciones del entorno" cerradas.

### 4.1 Precondiciones

- [L23] Las direcciones de `singletonCopy` y `proxyFactory` **no son constantes hardcodeadas**: se derivan del **codehash del bytecode compilado**. Si compilas con `solc 0.8.37` en lugar de `0.8.25` (versión base de v4), el bytecode cambia (incluido el metadata hash), el codehash cambia, y las direcciones CREATE2 cambian. Por eso `USER_DEPOSIT_ADDRESS = 0xCe07CF30B540Bb84ceC5dA5547e1cb4722F9E496` deja de coincidir y el salt enumerado no colisiona.
- [L25] La solución de referencia (`ilainy`) usa `pragma solidity =0.8.25` exacto y hardcodea `USER_DEPOSIT_ADDRESS`. El exploit en sí no depende de las direcciones de `singletonCopy`/`proxyFactory`: enumera `saltNonce` con `vm.computeCreate2Address` usando el codehash real de `SafeProxy` + `singletonCopy` desplegado, y resetea `AuthorizerUpgradeable.init()` (sin control de acceso) para autorizarse.
- [L50] Confirmado como reto nuevo de v4. El commit pendiente (`git add test/withdrawal/Withdrawal.t.sol && git commit -m "Solve challenge 18 - Withdrawal"`) es correcto y conveniente para no perder el working tree si Termux se cierra. No pude verificar la solución canónica (paso 8 saltado).
- [L54] El repo `EdgeTypE/better-deepseek` no se pudo fetchear (paso 7 saltado), así que no confirmé si existe una plantilla de handoff o los "2 system prompts existentes" que mencionas. El handoff `~/web3-session-handoff.md` sigue siendo tu fuente de verdad local; la actualización a 15/18 con los `sed` que te pasé es responsabilidad tuya en Termux.
- [L58] ``` # 1. Dependencias (si no están) pkg install -y git clang make openssl

### 4.2 Comprobaciones

Sin magnitudes ni criterios de verificacion declarados.

### 4.3 Por que ocurre

- [L46] **No pude confirmar el fix exacto** porque los pasos 2, 3, 5 y 6 del plan se saltaron por budget. Esto queda como gap explícito.

## 5. Vacios declarados

- Sin criterios de medicion.

