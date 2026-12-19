# docs/.apex/out/028_SKILL2.md_9370e22b.md

- Unidades analizadas: 41
- Bytes: 7380 · SHA256: `335e688fef62b7048948ead505d381c98760e31071601fad4175af50030192b7`
- Score maximo: 4.4000 · PROC=1 COND=0 MED=1 CAUSA=1

## 1. Sintesis extractiva

- (L3) - Unidades analizadas: 29 - Bytes: 7849 · SHA256: `83fa9bda01fb8f3ee36b62d5d0fc011ecce802264f40bc1f5da842fb612f1dc0` - Score maximo: 5.1000 · PROC=0 COND=0 MED=0 CAUSA=0
- (L9) - (L97) 1 - (L1) --- name: agent-reach description: > Read-only access to platform content: search, read posts, view comments, fetch subtitles, stock quotes and jobs - (L31) ```bash agent-reach channels # actions and params per channel agen
- (L91) - Sin secuencia replicable completa
- (L19) > 1
- (L23) > --- name: agent-reach description: > Read-only access to platform content: search, read posts, view comments, fetch subtitles, stock quotes and jobs

## 2. Nucleos rankeados

### 2.1 [L3] score 4.4000 · RARO,NUM

> - Unidades analizadas: 29 - Bytes: 7849 · SHA256: `83fa9bda01fb8f3ee36b62d5d0fc011ecce802264f40bc1f5da842fb612f1dc0` - Score maximo: 5.1000 · PROC=0 COND=0 MED=0 CAUSA=0

### 2.2 [L9] score 4.4000 · RARO,NUM

> - (L97) 1 - (L1) --- name: agent-reach description: > Read-only access to platform content: search, read posts, view comments, fetch subtitles, stock quotes and jobs - (L31) ```bash agent-reach channels # actions and params per channel agent-reach <channel> <action> [args] # e.g - (L42) | error.code | What to do | |---|---| | `NEED_SETUP` | Missing dependency or key - (L58) All browser channels share one dedicated browser (CloakBrowser preferred, falling back to installed Chrome)

### 2.3 [L91] score 4.4000 · RARO,MED

> - Sin secuencia replicable completa. - Sin mecanismo causal declarado. - Sin criterios de medicion. - Sin precondiciones.

### 2.4 [L19] score 3.9000 · RARO,NUM

> > 1. Agent Reach has a new version (`meta.update.latest`). 2. What changed: 1 to 3 short points from `meta.update.notes`. 3. Ask whether to update; run `agent-reach update` only after the user agrees.

### 2.5 [L23] score 3.9000 · RARO,NUM

> > --- name: agent-reach description: > Read-only access to platform content: search, read posts, view comments, fetch subtitles, stock quotes and jobs. Use when the user mentions or pastes a link from Xiaohongshu, Bilibili, Twitter/X, Reddit, YouTube (subtitles, transcripts), GitHub, V2EX, Xueqiu/stock quotes, LinkedIn/Boss Zhipin jobs, Instagram, Facebook or Xiaoyuzhou podcasts; or says "search / look up / read this link" and your built-in web search or fetch is unavailable, fails, or misses the body; or wants to install, add/remove a platform, log in/out, check status, update or uninstall Agent Reach. Does not: post, comment, like, message or any other write; never logs in for the user or asks for passwords. Prefer your own tools for public content; Reach fills the gaps. metadata: homepage: https://github.com/Panniantong/Agent-Reach version: "1.6.1" ---

### 2.6 [L27] score 3.9000 · RARO,NUM

> > ```bash agent-reach channels # actions and params per channel agent-reach <channel> <action> [args] # e.g. agent-reach bilibili search "rust async" --limit 5 agent-reach read <url> # picks the channel from the URL ```

### 2.7 [L31] score 3.9000 · RARO,NUM

> > | error.code | What to do | |---|---| | `NEED_SETUP` | Missing dependency or key. Run `agent-reach add <channel>` as hinted; for a key, the user provides it, then `agent-reach configure <key>` | | `NEED_LOGIN` | Keep existing results and tell the user login is needed; `agent-reach login <channel>` opens the browser and the user logs in themselves. Never log in for them or ask for a password | | `UPSTREAM_BROKEN` | This platform is temporarily not working; `message` is what was reported. Tell the user which platform is unavailable and roughly why, by platform name, without naming tools; run `agent-reach update` once, after they agree, only if the message points to an outdated tool; never retry in a loop | | `TIMEOUT` | Check the failed stage and channel status (`agent-reach doctor --text`); do not retry or reopen windows in a loop | | `RATE_LIMITED` | The platform rate-limited; Reach paused the channel. Wait `retry_after_seconds`; do not switch backends | | `PLATFORM_BLOCKED` | The platform wants verification (captcha/risk check). Stop; the user resolves it on the official page. Do not switch accounts or backends | | `BUSY` | The browser stayed full for the 2-minute wait in line, or the user has a login window open. Retry later, or after the user says they are logged in; do not close the window or switch profiles | | `NOT_FOUND` | Content does not exist; check the link or ID |

### 2.8 [L35] score 3.9000 · RARO,NUM

> > All browser channels share one dedicated browser (CloakBrowser preferred, falling back to installed Chrome). It runs headless by default, closes after 10 idle minutes and reopens on the next call. Calls may run in parallel, including from subagents: up to 2 per platform and 4 in total run at once, the rest wait in line, and two searches on the same platform start at least 10 seconds apart.

### 2.9 [L67] score 3.9000 · RARO,NUM

> - (L91) score 3.4000 · RARO — Troubleshooting, browser maintenance and uninstall details are in [Maintenance](references/maintenance.md): read it when an update fails, the browser will not start, or the user wants to uninstall. - (L95) score 3.4000 · RARO — Any result with `meta.update` means a newer version exists - (L103) score 3.4000 · RARO — - Read only - (L19) score 3.2000 · RARO — One command for every platform: `agent-reach` - (L21) score 3.2000 · RARO — Before acting, say "using the agent-reach skill (channel X)"

### 2.10 [L75] score 3.9000 · RARO,NUM

> El material no contiene una secuencia procedimental suficiente (unidades PROC=0). No se sintetizan pasos ausentes.

### 2.11 [L65] score 3.7000 · RARO,NUM,ESTRUCT

> ## 3. Puntos ciegos (alta rareza, baja senal superficial)

### 2.12 [L73] score 3.5710 · RARO,PROC,NUM,ESTRUCT

> ## 4. Protocolo de replica

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L91) score 4.4000 · RARO,MED — - Sin secuencia replicable completa
- (L39) score 3.2000 · RARO — > Troubleshooting, browser maintenance and uninstall details are in [Maintenance](references/maintenance.md): read it when an update fails, the browser will not start, or the user wants to uninstall.
- (L43) score 3.2000 · RARO — > Any result with `meta.update` means a newer version exists
- (L47) score 3.2000 · RARO — > - Read only
- (L51) score 3.2000 · RARO — > One command for every platform: `agent-reach`

## 4. Protocolo de replica

El material no contiene una secuencia procedimental suficiente (unidades PROC=1). No se sintetizan pasos ausentes.

### 4.1 Precondiciones

Sin condiciones explicitas en el texto.

### 4.2 Comprobaciones

- [L91] - Sin secuencia replicable completa. - Sin mecanismo causal declarado. - Sin criterios de medicion. - Sin precondiciones.

### 4.3 Por que ocurre

- [L85] ### 4.3 Por que ocurre

## 5. Vacios declarados

- Sin secuencia replicable completa.
- Sin precondiciones.

