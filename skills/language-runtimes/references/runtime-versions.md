# Runtime & manager facts (verified against primary sources, 2026-12-23)

Point-in-time — re-check the linked sources when versions matter.

## Node.js (nodejs.org/en/about/previous-releases)

- **Active LTS: v26 "Lithium"** since 2026-10-28 (end of life 2029-04).
  Maintenance: v24 (until 2028-04), v22 (until 2027-04). v20 and v25 are past
  their end of life. From Node 27 (April 2027) there is one major a year and
  every one becomes LTS.
- nvm: latest release **v0.42.0** (pin the current tag from
  github.com/nvm-sh/nvm). Download
  `https://raw.githubusercontent.com/nvm-sh/nvm/v0.42.0/install.sh`, read it,
  run it with `bash`. The Homebrew formula exists, but nvm's README calls it
  unsupported. Adds `NVM_DIR` + source lines to `.zshrc` itself. Slow-startup mitigations are official:
  `--no-use` on the source line; zsh-nvm/chpwd recipes in the README.
  `nvm install --lts`, `nvm alias default 'lts/*'`, `.nvmrc` + `nvm use`.
- fnm (Node-only alternative): `brew install fnm`;
  `eval "$(fnm env --use-on-cd --shell zsh)"`; reads `.nvmrc`/`.node-version`.
- **corepack**: removed from Node ≥ 25 (bundled 14.19–24.x only), so the
  current LTS has none. `npm i -g corepack` or skip it (pnpm via brew — see
  web-dev-setup).

## Python (python.org, docs.astral.sh/uv)

- Newest: **3.15** (2026-10). **3.14** is the practical default: bug fixes
  until late 2027, and 73% of the 360 most-downloaded packages declare support
  for it against 49% for 3.15 (pyreadiness.org). 3.13 gets security fixes only.
- **uv** replaces pip/pip-tools/pipx/poetry/pyenv/virtualenv per Astral's
  positioning; MIT/Apache-2.0 (unchanged after OpenAI acquired Astral,
  2026-03). Key commands: `uv python install 3.14`, `uv venv`, `uv init`,
  `uv add`, `uv run`, `uv sync`, `uv tool install <cli>`.
  `uv self update` = standalone installs only; brew → `brew upgrade uv`.
- **pyenv** still maintained; builds CPython from source — macOS deps:
  `brew install openssl readline sqlite3 xz zlib tcl-tk` plus CLT. Init
  lines (README): `PYENV_ROOT`, PATH guard, `eval "$(pyenv init - zsh)"`.
- **pipx**: maintained; `brew install pipx && pipx ensurepath`;
  `pipx upgrade-all`; after a Python upgrade `pipx reinstall-all`.
- **poetry** 2.x: official docs list `pipx install poetry` first.

## Java (adoptium.net/support, whichjdk.com)

- **LTS: JDK 25** (Temurin support ≥ Sept 2031). JDK 21/17 older LTS.
  Next LTS: 29 (two-year cadence). Plain `temurin` cask = **latest JDK
  (27, non-LTS)** — use `temurin@25` / `temurin@21`.
- Temurin cask installs under
  `/Library/Java/JavaVirtualMachines/temurin-<v>.jdk/Contents/Home`;
  enumerate with `/usr/libexec/java_home -V`.
- jenv: `brew install jenv`; init `export PATH="$HOME/.jenv/bin:$PATH"` +
  `eval "$(jenv init -)"`; `jenv add <jdk-home>`; `jenv global|local <v>`
  (writes `.java-version`).
- Homebrew `openjdk@21` (keg-only) caveat prints:
  `sudo ln -sfn $HOMEBREW_PREFIX/opt/openjdk@21/libexec/openjdk.jdk
  /Library/Java/JavaVirtualMachines/openjdk-21.jdk` — required before
  `java_home`/jenv see it.
- SDKMAN alternative: installer script at `https://get.sdkman.io` (download,
  read, run with `bash`); `sdk install java 25.<patch>-tem`.

## mise (mise.jdx.dev)

- `brew install mise`; activate `eval "$(mise activate zsh)"`;
  `mise use -g node@lts java@temurin-25` (multiple tools per call; `lts`/
  `latest` aliases resolve and pin; a release less than 24 hours old is not
  picked up yet). Reads `.tool-versions` (asdf-compat).
  **`.nvmrc`/`.node-version` parsing is OFF by default** — enable:
  `mise settings add idiomatic_version_file_enable_tools node`.
- Updates: `mise self-update` is disabled in packaged builds — use
  `brew upgrade mise`; `mise upgrade` bumps tools within configured ranges.

## Rust / Go / Ruby (quick answers)

- Rust: `brew install rustup` (formula no longer named rustup-init), put
  `$HOMEBREW_PREFIX/opt/rustup/bin` on PATH, then `rustup default stable`; or
  the official script at `https://sh.rustup.rs` (download, read, run). Never brew's `rust`
  formula for development. Homebrew's rustup is built no-self-update →
  `rustup update` for toolchains, `brew upgrade rustup` for itself.
- Go: `brew install go` (currently 1.27.x); modules make version managers
  mostly unnecessary; mise handles it if per-project pinning is needed.
- Ruby: `brew install rbenv ruby-build`; `eval "$(rbenv init - zsh)"`.
  macOS still ships system Ruby 2.6 (EOL 2022, immutable) — never use it.

## Conflict diagnosis

```sh
type -a node python3 java     # every path that could win
grep -nE 'nvm|pyenv|jenv|mise|asdf|fnm' ~/.zshrc ~/.zprofile
```

One manager's init per runtime; loser's lines commented out, its data dir
left alone unless the user asks for removal.
