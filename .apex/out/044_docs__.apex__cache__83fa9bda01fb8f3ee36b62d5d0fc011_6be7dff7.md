# docs/.apex/cache/83fa9bda01fb8f3ee36b62d5d0fc011ecce802264f40bc1f5da842fb612f1dc0.txt

- Unidades analizadas: 29
- Bytes: 7849 · SHA256: `83fa9bda01fb8f3ee36b62d5d0fc011ecce802264f40bc1f5da842fb612f1dc0`
- Score maximo: 5.1000 · PROC=0 COND=0 MED=0 CAUSA=0

## 1. Sintesis extractiva

- (L97) 1
- (L1) --- name: agent-reach description: > Read-only access to platform content: search, read posts, view comments, fetch subtitles, stock quotes and jobs
- (L31) ```bash agent-reach channels # actions and params per channel agent-reach <channel> <action> [args] # e.g
- (L42) | error.code | What to do | |---|---| | `NEED_SETUP` | Missing dependency or key
- (L58) All browser channels share one dedicated browser (CloakBrowser preferred, falling back to installed Chrome)

## 2. Nucleos rankeados

### 2.1 [L97] score 5.1000 · RARO,NUM,ESTRUCT

> 1. Agent Reach has a new version (`meta.update.latest`). 2. What changed: 1 to 3 short points from `meta.update.notes`. 3. Ask whether to update; run `agent-reach update` only after the user agrees.

### 2.2 [L1] score 4.4000 · RARO,NUM

> --- name: agent-reach description: > Read-only access to platform content: search, read posts, view comments, fetch subtitles, stock quotes and jobs. Use when the user mentions or pastes a link from Xiaohongshu, Bilibili, Twitter/X, Reddit, YouTube (subtitles, transcripts), GitHub, V2EX, Xueqiu/stock quotes, LinkedIn/Boss Zhipin jobs, Instagram, Facebook or Xiaoyuzhou podcasts; or says "search / look up / read this link" and your built-in web search or fetch is unavailable, fails, or misses the body; or wants to install, add/remove a platform, log in/out, check status, update or uninstall Agent Reach. Does not: post, comment, like, message or any other write; never logs in for the user or asks for passwords. Prefer your own tools for public content; Reach fills the gaps. metadata: homepage: https://github.com/Panniantong/Agent-Reach version: "1.6.1" ---

### 2.3 [L31] score 3.9000 · RARO,NUM

> ```bash agent-reach channels # actions and params per channel agent-reach <channel> <action> [args] # e.g. agent-reach bilibili search "rust async" --limit 5 agent-reach read <url> # picks the channel from the URL ```

### 2.4 [L42] score 3.9000 · RARO,NUM

> | error.code | What to do | |---|---| | `NEED_SETUP` | Missing dependency or key. Run `agent-reach add <channel>` as hinted; for a key, the user provides it, then `agent-reach configure <key>` | | `NEED_LOGIN` | Keep existing results and tell the user login is needed; `agent-reach login <channel>` opens the browser and the user logs in themselves. Never log in for them or ask for a password | | `UPSTREAM_BROKEN` | This platform is temporarily not working; `message` is what was reported. Tell the user which platform is unavailable and roughly why, by platform name, without naming tools; run `agent-reach update` once, after they agree, only if the message points to an outdated tool; never retry in a loop | | `TIMEOUT` | Check the failed stage and channel status (`agent-reach doctor --text`); do not retry or reopen windows in a loop | | `RATE_LIMITED` | The platform rate-limited; Reach paused the channel. Wait `retry_after_seconds`; do not switch backends | | `PLATFORM_BLOCKED` | The platform wants verification (captcha/risk check). Stop; the user resolves it on the official page. Do not switch accounts or backends | | `BUSY` | The browser stayed full for the 2-minute wait in line, or the user has a login window open. Retry later, or after the user says they are logged in; do not close the window or switch profiles | | `NOT_FOUND` | Content does not exist; check the link or ID | |

### 2.5 [L58] score 3.9000 · RARO,NUM

> All browser channels share one dedicated browser (CloakBrowser preferred, falling back to installed Chrome). It runs headless by default, closes after 10 idle minutes and reopens on the next call. Calls may run in parallel, including from subagents: up to 2 per platform and 4 in total run at once, the rest wait in line, and two searches on the same platform start at least 10 seconds apart.

### 2.6 [L91] score 3.4000 · RARO

> Troubleshooting, browser maintenance and uninstall details are in [Maintenance](references/maintenance.md): read it when an update fails, the browser will not start, or the user wants to uninstall.

### 2.7 [L95] score 3.4000 · RARO

> Any result with `meta.update` means a newer version exists. Mention it once per conversation, in the user's language and plain words:

### 2.8 [L103] score 3.4000 · RARO

> - Read only. Never post, comment, like or message. - Never log in for the user; never ask for or print passwords, cookies or other credentials. - Ordinary queries never change dependencies or update automatically.

### 2.9 [L19] score 3.2000 · RARO

> One command for every platform: `agent-reach`. Read-only; prints one JSON object by default.

### 2.10 [L21] score 3.2000 · RARO

> Before acting, say "using the agent-reach skill (channel X)". Once invoked, these rules apply for the whole session.

### 2.11 [L25] score 3.2000 · RARO

> - For public content, use your own search/read tools first (optionally `site:domain`). Check body text, comments and subtitles separately; when they are enough, answer directly without adding channels or logging in. - Use Reach when your tools are unavailable, the result lacks what the user needs, or the user wants a site action a channel declares. Unsure of actions and params? Run `agent-reach channels`. - An added channel (a default one, or one added with `add`) sends search/read straight to its site tool. For channels not added yet, search/read first try anonymous public web access; results mark it with `backend: public-web`. `--backend public-web` limits to public web; `--backend <backend>` picks a site tool. - A platform name or link only identifies the source; it never triggers install or login by itself. - Snippets, page shells, comment counts and subtitle track lists are not body text, comments or subtitles; say which you have. If the user skips login, still deliver the public results already gathered.

### 2.12 [L39] score 3.2000 · RARO

> - `ok: true` → content in `items`; each has `title / url / author / published_at / text`, upstream data in `raw`. - `ok: false` → branch on `error.code` and follow `error.hint`:

## 3. Puntos ciegos (alta rareza, baja senal superficial)

- (L91) score 3.4000 · RARO — Troubleshooting, browser maintenance and uninstall details are in [Maintenance](references/maintenance.md): read it when an update fails, the browser will not start, or the user wants to uninstall.
- (L95) score 3.4000 · RARO — Any result with `meta.update` means a newer version exists
- (L103) score 3.4000 · RARO — - Read only
- (L19) score 3.2000 · RARO — One command for every platform: `agent-reach`
- (L21) score 3.2000 · RARO — Before acting, say "using the agent-reach skill (channel X)"

## 4. Protocolo de replica

El material no contiene una secuencia procedimental suficiente (unidades PROC=0). No se sintetizan pasos ausentes.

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

