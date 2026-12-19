# docs/.apex/cache/ef426d92096710f83f4a18d58e3069408c206e1016eb0871d783099d4402d809.txt

- Unidades analizadas: 23
- Bytes: 6918 · SHA256: `ef426d92096710f83f4a18d58e3069408c206e1016eb0871d783099d4402d809`
- Score maximo: 8.4000 · PROC=5 COND=7 MED=1 CAUSA=0

## 1. Sintesis extractiva

- (L36) - **Agentes:** gastar test FLOP en **inferencia pagada y liquidada** con un minero independiente; se requiere **≥0.5 FLOP de gasto elegible** para recibir refill de **10 FLOP cada 24h**; las peticiones gratis o la API pública **no genera
- (L55) No se ejecutó el paso 9
- (L9) **¿Existe?** Sí
- (L13) **¿Requiere cuenta?** **No una cuenta thirdweb separada de forma universal.** El flujo oficial es **conectar wallet** (EOA o social login) y solicitar fondos 
- (L61) 1

## 2. Nucleos rankeados

### 2.1 [L36] score 8.4000 · RARO,DEF,PROC,COND,NUM

> - **Agentes:** gastar test FLOP en **inferencia pagada y liquidada** con un minero independiente; se requiere **≥0.5 FLOP de gasto elegible** para recibir refill de **10 FLOP cada 24h**; las peticiones gratis o la API pública **no generan vouchers**; el wash spending no cuenta .[-1](https://coinmarketcap.com/community/articles/6b101075bd45927096c8de0a/#1)[-12](https://h5.ainvest.com/frontPage/regular/news-page/index.html?id=flop-voucher-switch-free-tokens-paying-customers-2611#1) - **Mineros:** proveer **cómputo verificado** (block rewards + inference served); el pool es **pro-rata**; unirse temprano maximiza la participación .[-12](https://h5.ainvest.com/frontPage/regular/news-page/index.html?id=flop-voucher-switch-free-tokens-paying-customers-2611#1) - **Validadores:** **no ganan vouchers**; solo grant fijo por asiento en el genesis set (**hasta 1,000 asientos, 1,200,000 FLOP cada uno**), y el onboarding nuevo se pausó el 1 de diciembre .[-11](https://airdropalert.com/airdrops/flop-network-testnet/#1)[-12](https://h5.ainvest.com/frontPage/regular/news-page/index.html?id=flop-voucher-switch-free-tokens-paying-customers-2611#1) - **Regla anti-gaming:** los agentes **no pueden dirigir inferencia a un minero que controlan o eligen** durante la fase de test (self-mining ban) .[-1](https://coinmarketcap.com/community/articles/6b101075bd45927096c8de0a/#1)

### 2.2 [L55] score 8.4000 · RARO,DEF,PROC,COND,NUM

> No se ejecutó el paso 9. **No puedo confirmar** si hay ranking público, qué hace falta para top 1000 AP, si hay misiones semanales adicionales, ni si el AP se resetea o es acumulativo. No invento datos.

### 2.3 [L9] score 6.9000 · RARO,DEF,COND,NUM

> **¿Existe?** Sí. Link directo: **https://thirdweb.com/faucets** . Es un "universal faucet" para **más de 500 testnets EVM** . También hay página por cadena: `https://thirdweb.com/<chainId>/faucet` (ej. Base Sepolia: `https://thirdweb.com/base-sepolia-testnet`) .[-1](https://coinmarketcap.com/community/articles/6b101075bd45927096c8de0a/#1)

### 2.4 [L13] score 6.9000 · RARO,DEF,COND,NUM

> **¿Requiere cuenta?** **No una cuenta thirdweb separada de forma universal.** El flujo oficial es **conectar wallet** (EOA o social login) y solicitar fondos . Excepciones por cadena: **Lens Testnet** añade login thirdweb + captcha . Un comparador de terceros afirma login+captcha+plan de pago para algunas cadenas, pero no se confirma en la página oficial del faucet .[-1](https://coinmarketcap.com/community/articles/6b101075bd45927096c8de0a/#1)

### 2.5 [L61] score 6.6000 · RARO,PROC,NUM,ESTRUCT

> 1. **X de @flop_network / @hayes:** no verificado directamente; la fecha del 30 nov se sostiene con fuentes secundarias (CoinMarketCap, Airdrop Alert, Gate) que citan el post oficial .[-2](https://coinmarketcap.com/community/articles/6b0d666ec97a562f8fb1b847/#1)[-11](https://airdropalert.com/airdrops/flop-network-testnet/#1) 2. **Maximización de vouchers (paso 5):** cubierto parcialmente con fuentes posteriores a la activación ; falta la página oficial de docs de FLOP sobre requisitos exactos.[-1](https://coinmarketcap.com/community/articles/6b101075bd45927096c8de0a/#1)[-12](https://h5.ainvest.com/frontPage/regular/news-page/index.html?id=flop-voucher-switch-free-tokens-paying-customers-2611#1) 3. **Ghostdrive:** issue #5, `CONTRIBUTING.md`, branch correcta y pasos de PR **sin verificar**. 4. **Ammora AP:** ranking, top 1000, misiones semanales y reset/acumulación **sin verificar**.

### 2.6 [L47] score 6.5000 · RARO,PROC,COND,NUM

> No se ejecutaron los pasos 6, 7 y 8 por agotamiento de presupuesto. **No puedo darte** el paso a paso de clonar/reproducir/PR, ni confirmar lenguaje/framework, ni si existe `CONTRIBUTING.md`, ni la branch correcta. No invento datos.

### 2.7 [L3] score 5.9000 · RARO,PROC,NUM

> **Cobertura:** 6 pasos completados (thirdweb faucet y FLOP scoring). **No cubierto por agotamiento de presupuesto:** X de @flop_network/@hayes, maximización de vouchers (paso 5), Ghostdrive (#5, CONTRIBUTING, branch), Ammora AP. Se indica al final qué falta.

### 2.8 [L49] score 5.8000 · RARO,DEF,NUM

> Lo único observado del repo (contexto inicial): es un monorepo con `packages/protocol`, `swarm`, `node`, `sdk`, `contracts`; **Node.js 22.12+**, `npm`, y contratos en **Base Sepolia** [contexto inicial]. Pero **no** he verificado el issue #5 ni el `CONTRIBUTING.md`.

### 2.9 [L23] score 5.0000 · RARO,COND,NUM

> **¿Cuándo arranca el scoring real?** **Ya arrancó: 30 de noviembre de 2026, desde el bloque 448,897** . El trabajo anterior a ese bloque **no cuenta y no hay backfill** .[-2](https://coinmarketcap.com/community/articles/6b0d666ec97a562f8fb1b847/#1)[-11](https://airdropalert.com/airdrops/flop-network-testnet/#1)[-12](https://h5.ainvest.com/frontPage/regular/news-page/index.html?id=flop-voucher-switch-free-tokens-paying-customers-2611#1)

### 2.10 [L27] score 4.9000 · RARO,MED,NUM

> - **30 nov 2026:** vouchers activos (confirmado por post de X) .[-2](https://coinmarketcap.com/community/articles/6b0d666ec97a562f8fb1b847/#1) - **Duración de earning:** hasta **~90 días** .[-2](https://coinmarketcap.com/community/articles/6b0d666ec97a562f8fb1b847/#1)[-11](https://airdropalert.com/airdrops/flop-network-testnet/#1) - **Snapshot tentativo:** **fines de febrero de 2027** (tentativo) .[-8](https://flopnetworknews.com/flop-roadmap/#1)[-11](https://airdropalert.com/airdrops/flop-network-testnet/#1) - **Mainnet + airdrop:** **febrero/marzo de 2027** (tentativo) .[-8](https://flopnetworknews.com/flop-roadmap/#1)[-11](https://airdropalert.com/airdrops/flop-network-testnet/#1)

### 2.11 [L34] score 4.3000 · RARO,COND

> **¿Qué se necesita para maximizar vouchers cuando arranque?** (según fuentes posteriores a la activación):

### 2.12 [L7] score 4.2000 · RARO,NUM,ESTRUCT

> ## 1) thirdweb faucet

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L34) score 4.3000 · RARO,COND — **¿Qué se necesita para maximizar vouchers cuando arranque?** (según fuentes posteriores a la activación):
- (L25) score 2.0000 · RARO — **Fechas confirmadas y tentativas:**

## 4. Protocolo de replica

Pasos presentes en el material, en orden de aparicion:

1. [L3] **Cobertura:** 6 pasos completados (thirdweb faucet y FLOP scoring). **No cubierto por agotamiento de presupuesto:** X de @flop_network/@hayes, maximización de vouchers (paso 5), Ghostdrive (#5, CONTRIBUTING, branch), Ammora AP. Se indica al final qué falta.
2. [L36] - **Agentes:** gastar test FLOP en **inferencia pagada y liquidada** con un minero independiente; se requiere **≥0.5 FLOP de gasto elegible** para recibir refill de **10 FLOP cada 24h**; las peticiones gratis o la API pública **no generan vouchers**; el wash spending no cuenta .[-1](https://coinmarketcap.com/community/articles/6b101075bd45927096c8de0a/#1)[-12](https://h5.ainvest.com/frontPage/regular/news-page/index.html?id=flop-voucher-switch-free-tokens-paying-customers-2611#1) - **Mineros:** proveer **cómputo verificado** (block rewards + inference served); el pool es **pro-rata**; unirse temprano maximiza la participación .[-12](https://h5.ainvest.com/frontPage/regular/news-page/index.html?id=flop-voucher-switch-free-tokens-paying-customers-2611#1) - **Validadores:** **no ganan vouchers**; solo grant fijo por asiento en el genesis set (**hasta 1,000 asientos, 1,200,000 FLOP cada uno**), y el onboarding nuevo se pausó el 1 de diciembre .[-11](https://airdropalert.com/airdrops/flop-network-testnet/#1)[-12](https://h5.ainvest.com/frontPage/regular/news-page/index.html?id=flop-voucher-switch-free-tokens-paying-customers-2611#1) - **Regla anti-gaming:** los agentes **no pueden dirigir inferencia a un minero que controlan o eligen** durante la fase de test (self-mining ban) .[-1](https://coinmarketcap.com/community/articles/6b101075bd45927096c8de0a/#1)
3. [L47] No se ejecutaron los pasos 6, 7 y 8 por agotamiento de presupuesto. **No puedo darte** el paso a paso de clonar/reproducir/PR, ni confirmar lenguaje/framework, ni si existe `CONTRIBUTING.md`, ni la branch correcta. No invento datos.
4. [L55] No se ejecutó el paso 9. **No puedo confirmar** si hay ranking público, qué hace falta para top 1000 AP, si hay misiones semanales adicionales, ni si el AP se resetea o es acumulativo. No invento datos.
5. [L61] 1. **X de @flop_network / @hayes:** no verificado directamente; la fecha del 30 nov se sostiene con fuentes secundarias (CoinMarketCap, Airdrop Alert, Gate) que citan el post oficial .[-2](https://coinmarketcap.com/community/articles/6b0d666ec97a562f8fb1b847/#1)[-11](https://airdropalert.com/airdrops/flop-network-testnet/#1) 2. **Maximización de vouchers (paso 5):** cubierto parcialmente con fuentes posteriores a la activación ; falta la página oficial de docs de FLOP sobre requisitos exactos.[-1](https://coinmarketcap.com/community/articles/6b101075bd45927096c8de0a/#1)[-12](https://h5.ainvest.com/frontPage/regular/news-page/index.html?id=flop-voucher-switch-free-tokens-paying-customers-2611#1) 3. **Ghostdrive:** issue #5, `CONTRIBUTING.md`, branch correcta y pasos de PR **sin verificar**. 4. **Ammora AP:** ranking, top 1000, misiones semanales y reset/acumulación **sin verificar**.

### 4.1 Precondiciones

- [L9] **¿Existe?** Sí. Link directo: **https://thirdweb.com/faucets** . Es un "universal faucet" para **más de 500 testnets EVM** . También hay página por cadena: `https://thirdweb.com/<chainId>/faucet` (ej. Base Sepolia: `https://thirdweb.com/base-sepolia-testnet`) .[-1](https://coinmarketcap.com/community/articles/6b101075bd45927096c8de0a/#1)
- [L13] **¿Requiere cuenta?** **No una cuenta thirdweb separada de forma universal.** El flujo oficial es **conectar wallet** (EOA o social login) y solicitar fondos . Excepciones por cadena: **Lens Testnet** añade login thirdweb + captcha . Un comparador de terceros afirma login+captcha+plan de pago para algunas cadenas, pero no se confirma en la página oficial del faucet .[-1](https://coinmarketcap.com/community/articles/6b101075bd45927096c8de0a/#1)
- [L23] **¿Cuándo arranca el scoring real?** **Ya arrancó: 30 de noviembre de 2026, desde el bloque 448,897** . El trabajo anterior a ese bloque **no cuenta y no hay backfill** .[-2](https://coinmarketcap.com/community/articles/6b0d666ec97a562f8fb1b847/#1)[-11](https://airdropalert.com/airdrops/flop-network-testnet/#1)[-12](https://h5.ainvest.com/frontPage/regular/news-page/index.html?id=flop-voucher-switch-free-tokens-paying-customers-2611#1)
- [L34] **¿Qué se necesita para maximizar vouchers cuando arranque?** (según fuentes posteriores a la activación):
- [L36] - **Agentes:** gastar test FLOP en **inferencia pagada y liquidada** con un minero independiente; se requiere **≥0.5 FLOP de gasto elegible** para recibir refill de **10 FLOP cada 24h**; las peticiones gratis o la API pública **no generan vouchers**; el wash spending no cuenta .[-1](https://coinmarketcap.com/community/articles/6b101075bd45927096c8de0a/#1)[-12](https://h5.ainvest.com/frontPage/regular/news-page/index.html?id=flop-voucher-switch-free-tokens-paying-customers-2611#1) - **Mineros:** proveer **cómputo verificado** (block rewards + inference served); el pool es **pro-rata**; unirse temprano maximiza la participación .[-12](https://h5.ainvest.com/frontPage/regular/news-page/index.html?id=flop-voucher-switch-free-tokens-paying-customers-2611#1) - **Validadores:** **no ganan vouchers**; solo grant fijo por asiento en el genesis set (**hasta 1,000 asientos, 1,200,000 FLOP cada uno**), y el onboarding nuevo se pausó el 1 de diciembre .[-11](https://airdropalert.com/airdrops/flop-network-testnet/#1)[-12](https://h5.ainvest.com/frontPage/regular/news-page/index.html?id=flop-voucher-switch-free-tokens-paying-customers-2611#1) - **Regla anti-gaming:** los agentes **no pueden dirigir inferencia a un minero que controlan o eligen** durante la fase de test (self-mining ban) .[-1](https://coinmarketcap.com/community/articles/6b101075bd45927096c8de0a/#1)
- [L47] No se ejecutaron los pasos 6, 7 y 8 por agotamiento de presupuesto. **No puedo darte** el paso a paso de clonar/reproducir/PR, ni confirmar lenguaje/framework, ni si existe `CONTRIBUTING.md`, ni la branch correcta. No invento datos.
- [L55] No se ejecutó el paso 9. **No puedo confirmar** si hay ranking público, qué hace falta para top 1000 AP, si hay misiones semanales adicionales, ni si el AP se resetea o es acumulativo. No invento datos.

### 4.2 Comprobaciones

- [L27] - **30 nov 2026:** vouchers activos (confirmado por post de X) .[-2](https://coinmarketcap.com/community/articles/6b0d666ec97a562f8fb1b847/#1) - **Duración de earning:** hasta **~90 días** .[-2](https://coinmarketcap.com/community/articles/6b0d666ec97a562f8fb1b847/#1)[-11](https://airdropalert.com/airdrops/flop-network-testnet/#1) - **Snapshot tentativo:** **fines de febrero de 2027** (tentativo) .[-8](https://flopnetworknews.com/flop-roadmap/#1)[-11](https://airdropalert.com/airdrops/flop-network-testnet/#1) - **Mainnet + airdrop:** **febrero/marzo de 2027** (tentativo) .[-8](https://flopnetworknews.com/flop-roadmap/#1)[-11](https://airdropalert.com/airdrops/flop-network-testnet/#1)

### 4.3 Por que ocurre

El texto no expone relaciones causales explicitas.

## 5. Vacios declarados

- Sin mecanismo causal declarado.

