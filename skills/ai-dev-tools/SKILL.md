---
name: ai-dev-tools
description: Installs AI coding agent CLIs on macOS - asks which of Claude Code, Codex, Gemini, Copilot, Grok Build, Kimi Code, then uses official installers, subscription sign-ins, and permission guardrails. Use for "install claude code", "set up codex/gemini/copilot/pi CLI", "AI coding agents on my Mac". Not for using the agents, prompt authoring, MCP servers, API integration, or local LLMs.
license: MIT
---

# AI Dev Tools

Installs the agentic coding CLIs — a day-one install class of its own by
2026 — via each vendor's *current* official channel (a brew package for most,
a vendor script or npm otherwise), authenticated with subscriptions the user
already has. Also the right moment to set security guardrails: these
tools get read/write + exec on a machine that holds SSH keys and cloud
sessions.

## When NOT to use

- Using/configuring agents beyond install (prompts, CLAUDE.md/AGENTS.md
  content, MCP servers) → project work
- Anthropic/OpenAI **API** integration in code → SDK docs, not setup
- Local models (Ollama, LM Studio) → different category; mention only
- Editors with AI (Cursor, now the Grok Build desktop app) → `editor-setup`

## Safety rails

- Auth is **browser sign-in with existing subscriptions** — never ask for,
  echo, or store API keys during setup.
- Install only the CLIs the user selects.
- After install, state the threat model in one paragraph: agents execute
  commands and edit files; recommend per-project permission allowlists,
  reviewing dangerous-command prompts, and container/worktree sandboxes
  for sensitive repos. Don't silently maximize permissions.

## Workflow

Ask which to install. First inventory duplicates (`which -a claude codex
agy gemini copilot grok kimi pi 2>/dev/null` — an existing install means
update that channel, not add a second). Then per selection (sources and
fallbacks: [references/ai-cli-matrix.md](references/ai-cli-matrix.md)):

```sh
# Claude Code (Anthropic) - the native installer is the recommended route: it needs no Node
# and updates itself. Fetch, let the user read it, then run it with the shell it names.
DIR=$(mktemp -d)                         # not a fixed /tmp name that could be pre-created
curl -fsSL https://claude.ai/install.sh -o "$DIR/install.sh"
less "$DIR/install.sh"                   # stop here if the user doesn't approve
bash "$DIR/install.sh"                   # bash, not sh: the script uses bash syntax
claude --version && claude doctor        # then `claude` -> browser login (Pro/Max/Team or Console)
# or: brew install --cask claude-code    # ~1 week behind, updates only through brew upgrade

# Codex CLI (OpenAI)
brew install --cask codex
codex --version                          # first run -> "Sign in with ChatGPT" (Plus/Pro/Business)

# Antigravity CLI (Google) - the successor of Gemini CLI, command `agy`
brew install --cask antigravity-cli
agy                                      # Google-account sign-in; reads old ~/.gemini settings
# "Install gemini": Gemini CLI stopped serving free, AI Pro and AI Ultra accounts on
# 2026-06-18, and Homebrew disabled the formula. Only a Gemini Code Assist Standard/
# Enterprise license or a paid API key still works: npm install -g @google/gemini-cli

# Copilot CLI (GitHub) - the STANDALONE cli; `gh copilot` extension is deprecated/archived
brew install --cask copilot-cli          # or: npm install -g @github/copilot
copilot                                  # /login with the Copilot-subscribed account

# Grok Build TUI (x.ai) - the `grok-build` cask; `grok-build-app` is the editor once called Cursor
brew install --cask grok-build
grok                                     # browser sign-in on first run

# Kimi Code (Moonshot) - successor of the archived kimi-cli
brew install kimi-code
kimi                                     # /login: subscription OAuth (preferred; a pay-as-you-go
                                         # API-key mode exists - enter it inside the tool's own
                                         # login flow only, never via chat or shell args)

# pi (Earendil / Mario Zechner) - minimal open-source agent, multi-provider; Node >= 22.19
npm install -g --ignore-scripts @earendil-works/pi-coding-agent
pi                                       # /login: ChatGPT, Claude, Copilot, xAI, OpenRouter
                                         # subscription OAuth, or provider API keys via env
```

**Channel policy.** Homebrew where a package exists: it pins each download to
a reviewed checksum and updates with everything else. Claude Code is the
exception, because its own installer keeps it current. When the user wants
another vendor's script instead (URLs in the reference), use the same fetch,
read, run steps, never a pipe into a shell. Say what that trusts: the script
comes from the vendor's server with nothing to check it against. What it does
next differs; Claude Code's checks the binary it downloads against a published
SHA-256.

### Guardrails (after install)

- Claude Code: permission rules live in `.claude/settings.json`
  (project) / `~/.claude/settings.json` — start from deny-by-prompt
  defaults; don't pre-approve broad Bash.
- All agents: keep secrets out of repos the agent works in. Git worktrees
  isolate *changes* (nice for review), *not* credentials or processes —
  real isolation for sensitive repos means a container/VM or separate
  user account without the host's keys, cloud sessions, or docker socket.
  Review each tool's data/telemetry settings on first run.
- Updates: brew installs via `brew upgrade`, npm installs via npm, a vendor's
  own installer mostly by itself. One channel per tool — mixing npm + native
  installs leaves two binaries fighting on PATH.

### Instruction-file conventions (when asked)

AGENTS.md is the cross-tool standard: native in Codex, Copilot, Antigravity,
Grok Build, pi, OpenCode, Amp. Claude Code (2.1.277 or newer) reads it only
when the project has **no** CLAUDE.md; with both files, put `@AGENTS.md` in
CLAUDE.md. Config homes: `~/.claude` + `~/.claude.json`,
`~/.codex/config.toml`, `~/.gemini/antigravity-cli/`, `~/.copilot/`,
`~/.grok/`, `~/.kimi-code/`, `~/.pi/agent/`.

## Verify

Each selected CLI: `--version` prints; auth status confirmed (`claude
doctor`, `codex` `/status`, `gh auth status` unrelated — Copilot CLI has
`/login` state); one trivial prompt answered in a scratch directory.

## Output spec

Done means: selected CLIs installed from one channel each, signed in via
subscription browser flows, versions reported, guardrail paragraph
delivered, and no API keys touched. Note in the summary that this
tool class churns monthly — re-verify install commands against the
reference/vendor docs when they fail.

## Gotchas

- `gh copilot` (the gh extension) is deprecated and archived — the
  standalone `copilot` CLI replaced it; old guides mislead.
- A guide that says `brew install gemini-cli` predates June 2026; Homebrew now
  refuses it and names `antigravity-cli` instead.
- `kimi` is also a cask: Moonshot's desktop chat app. The coding CLI is the
  `kimi-code` formula.
- Two installs of the same agent (npm + native) = stale-version confusion;
  `which -a claude` exposes it.
- Lookalike npm packages squat these names (supply-chain risk) — install only
  the exact package names above and in the reference.
