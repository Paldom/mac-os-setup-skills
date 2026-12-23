# AI coding CLI matrix (verified against vendor docs/repos, 2026-12-23)

Fastest-churning category in this repo — when an install command fails,
trust the vendor doc over this file and update it.

## Install + auth per tool

| Tool | Primary install | Secondary | Auth | Config home |
|---|---|---|---|---|
| **Claude Code** | script `https://claude.ai/install.sh` (native; auto-updates; `~/.local/bin/claude`) | `brew install --cask claude-code` (stable, ~1wk behind, no auto-update; `claude-code@latest` = newest) · `npm i -g @anthropic-ai/claude-code` (Node 18+) | browser login: Pro/Max/Team/Enterprise or Console; `ANTHROPIC_API_KEY` honored with confirmation | `~/.claude/`, `~/.claude.json`; project `.claude/`, `.mcp.json` |
| **Codex CLI** | `brew install --cask codex` | script `https://chatgpt.com/codex/install.sh` · `npm i -g @openai/codex` | "Sign in with ChatGPT" (Plus/Pro/Business/Edu/Enterprise); API key possible | `~/.codex/config.toml` (`CODEX_HOME`) |
| **Antigravity CLI** (Google, `agy`) | `brew install --cask antigravity-cli` | script `https://antigravity.google/cli/install.sh` | Google account (free, AI Pro, AI Ultra) or a Google Cloud project | `~/.gemini/antigravity-cli/` |
| **Gemini CLI** (enterprise only) | `npm i -g @google/gemini-cli` (Node 20+) | Homebrew formula disabled 2026-12-18 | Gemini Code Assist Standard/Enterprise license, or a paid Gemini API / Vertex key. No personal Google accounts since 2026-06-18 | `~/.gemini/settings.json` |
| **Copilot CLI** (standalone) | `brew install --cask copilot-cli` | `npm i -g @github/copilot` · script `https://gh.io/copilot-install` | `/login` with Copilot-subscribed GitHub account; PAT with Copilot Requests scope for CI | `~/.copilot/` |
| **Grok Build TUI** (x.ai) | `brew install --cask grok-build` → `grok` | script `https://x.ai/cli/unified/install.sh` (the URL changed from `/cli/install.sh`) | browser on first run; `grok login --device-auth` over SSH | `~/.grok/` |
| **Kimi Code** (Moonshot) | `brew install kimi-code` → `kimi` | script `https://code.kimi.com/kimi-code/install.sh` · `npm i -g @moonshot-ai/kimi-code` (Node 24.15+) | `/login`: Kimi subscription OAuth or platform key | `~/.kimi-code/` |
| **pi** (Earendil, ex badlogic/pi-mono) | `npm i -g --ignore-scripts @earendil-works/pi-coding-agent` → `pi` (Node 22.19+) | script `https://pi.dev/install.sh` (also pins the transitive dependencies, npm does not) | `/login`: ChatGPT Plus/Pro, Claude Pro/Max, Copilot, xAI, OpenRouter OAuth, or provider API keys via env; tokens in `~/.pi/agent/auth.json` | `~/.pi/agent/` (settings.json, skills); project `.pi/` |

pi extras: reads **AGENTS.md natively** (also CLAUDE.md; `AGENTS.override.md`
wins); minimal by design — no built-in MCP/permission popups, extend via
TypeScript extensions and skills; update with `pi update --self`.
Sources: pi.dev/docs, github.com/earendil-works/pi.

Every "script" above is a vendor file with no published checksum for the script
itself. Fetch it into a fresh directory, read it, then run it with the shell in
its first line (`bash` for Claude Code, Grok, Kimi, Antigravity, Copilot; `sh`
for Codex and pi). Those of Claude Code, Codex, Antigravity, Grok, Kimi and
Copilot verify the checksum of the binary they download.

Also mainstream (install on request): OpenCode (`brew install opencode`), aider
(uv/pipx; brew discouraged by its docs), Amp (`npm i -g @ampcode/cli`). The
Cursor CLI's successor is the Grok Build TUI above: the vendor merged the two
on 2026-11-30.

## Deprecations & traps

- **`gh copilot` extension: deprecated 2025-10-25, repo archived** — the
  standalone `copilot` CLI is the successor. Do not install gh-copilot.
- Claude Code npm route is no longer the headline method (still supported);
  native installer needs no Node and self-updates (`DISABLE_AUTOUPDATER=1`
  to opt out; `claude doctor` shows update state; `claude update` manual).
- Original Python `kimi-cli` is archived, its Homebrew formula deprecated →
  Kimi Code migrates config automatically.
- "Grok Build" is two products: the terminal agent (cask `grok-build`) and the
  editor that was called Cursor (cask `grok-build-app`, → editor-setup).
- Third-party npm packages squat popular agent names — install from the
  vendor's documented command only.
- One install channel per tool; `which -a claude codex agy gemini copilot`
  reveals duplicates.

## Instruction files (December 2026)

- **AGENTS.md native:** Codex (`/init` generates), Grok Build, OpenCode,
  Amp (also reads AGENT.md/CLAUDE.md), Antigravity CLI (also GEMINI.md), pi.
- **Gemini CLI:** GEMINI.md default; `context.fileName` setting accepts
  `["AGENTS.md","GEMINI.md"]`.
- **Claude Code:** CLAUDE.md (+`.claude/rules/`). From 2.1.277 it reads
  AGENTS.md by itself, but only when no CLAUDE.md or CLAUDE.local.md exists in
  the working directory or above. With both, a CLAUDE.md containing
  `@AGENTS.md` loads both (code.claude.com/docs/en/memory).
- **Copilot CLI:** `.github/copilot-instructions.md`, and AGENTS.md or
  CLAUDE.md in the repository.

## Security guardrails worth stating

- Agents run with the user's full file/exec access: SSH keys, cloud
  sessions, browser cookies are in reach. Recommend: per-project
  permission allowlists (Claude: `.claude/settings.json` permissions;
  others: their approval modes), no blanket "always allow Bash",
  sandboxes (git worktrees, devcontainers) for secret-bearing repos.
- Subscription OAuth keeps long-lived API keys off disk — prefer it for
  interactive use; API keys only for CI with scoped secrets storage.
