# Homebrew facts (verified against brew.sh / docs.brew.sh / formulae.brew.sh, 2026-12-23)

Point-in-time facts that age; re-verify against docs.brew.sh when they matter.

## Versions & support

- Current line: Homebrew 7.x (7.0.0 shipped 2026-09-13). 6.0.0 (2026-06-11)
  brought tap trust; 7.0.0 dropped the flags 6 had deprecated.
- Tier 1 (fully supported): Golden Gate 27, Tahoe 26, Sequoia 15, on Apple
  Silicon only. Tier 3 (no CI, no new bottles): Sonoma 14 and older, and
  **every Intel Mac** since September 2026. Homebrew stops running on Intel
  in or after **September 2027**. Table: docs.brew.sh/Support-Tiers.
- Apple: Tahoe 26 is the final Intel macOS; Rosetta 2 is general-purpose only
  through macOS 27.
- Command Line Tools: since 7.0 not needed to install bottles or casks on
  Apple Silicon; still needed for source builds, and the installer needs a
  working `git` and installs the CLT when they are missing.
- Installers: `install.sh` (unsigned script from the `Homebrew/install`
  default branch) or `Homebrew.pkg` from the GitHub release (signed with a
  Developer ID, notarized; Apple Silicon, macOS 15+).
- Prefixes: `/opt/homebrew` (Apple Silicon), `/usr/local` (Intel). A custom
  prefix no longer than the default's 13 characters can use bottles too. The
  installer's printed next-steps write `eval "$(/opt/homebrew/bin/brew
  shellenv zsh)"` into `${ZDOTDIR:-$HOME}/.zprofile` (the explicit `zsh`
  argument is new; the argument-less form also works).

## brew bundle (built-in since 4.5)

- Subcommands: `install` (default; **upgrades by default** — opt out with
  `--no-upgrade` or `HOMEBREW_BUNDLE_NO_UPGRADE`), `dump`, `check`,
  `cleanup` (lists, then uninstalls with `--force` or a yes at the prompt),
  `list`, `edit`, `add`, `remove`, `exec`.
- `dump` writes descriptions by default (`--no-describe` turns them off).
  `--describe` is disabled in 7.x: "Calling the `--describe` switch is
  disabled!", exit code 1, no file written.
- `cleanup` also resets Homebrew's trust list to what the Brewfile declares.
- File resolution: `--file=PATH` → `HOMEBREW_BUNDLE_FILE` → `./Brewfile`;
  `--global` → `$XDG_CONFIG_HOME/homebrew/Brewfile` if that variable is set,
  else `~/.homebrew/Brewfile` or `~/.Brewfile`.
- Entry types: `tap`, `brew`, `cask`, `mas "Name", id: N`,
  `vscode "publisher.ext"`, plus `go`/`cargo`/`uv`/`npm`/`krew` entries.

## Trust and attestations (docs.brew.sh/Tap-Trust)

- A tap is Ruby code that runs as the user. Since 6.0 non-official taps are not
  loaded until trusted. `brew install owner/tap/name` trusts that one item;
  `brew trust --formula|--cask owner/tap/name` does the same without
  installing; `brew trust owner/tap` trusts the whole tap, future content
  included. `brew trust` lists, `brew untrust` revokes.
- In a Brewfile: `trusted: true` on the `brew`/`cask`/`tap` line.
- `HOMEBREW_NO_REQUIRE_TAP_TRUST` turns the protection off and is deprecated.
  Don't suggest it.
- Optional: `HOMEBREW_VERIFY_ATTESTATIONS=1` checks who built each
  homebrew/core bottle before installing it (off by default; third-party taps
  are not covered). `brew verify <formula>` checks one without installing.

## mas (Mac App Store CLI)

- `brew install mas`; v7+ has **no `signin`** command — sign into the App
  Store app manually first. `mas get <id>` acquires and installs a free app,
  `mas install <id>` one the account already has; paid apps can't be bought
  via mas. `mas update` (alias `upgrade`) updates. All three need root and
  prompt for the Mac password.

## Cask token renames & traps (verified live)

| Ask | Correct token | Note |
|---|---|---|
| Docker Desktop | `docker-desktop` | renamed from `docker` 2025-06/07; old token aliases; bare `brew install docker` = CLI formula only |
| Google Cloud CLI | `gcloud-cli` | renamed from `google-cloud-sdk` |
| JDK LTS | `temurin@25` | plain `temurin` tracks latest (27, non-LTS) |
| Cursor | `grok-build-app` | the editor was renamed Grok Build on 2026-11-30; old token `cursor` resolves, `cursor` command stays. `grok-build` is the terminal agent |
| Azure CLI | `azure-cli` | formula moved to a cask in October 2026; `brew install azure-cli` still works |
| Gemini CLI | `antigravity-cli` | the `gemini-cli` formula was disabled 2026-12-18 |
| AeroSpace | `nikitabobko/tap/aerospace` | author's tap only, not in the official casks |
| Xcodes (GUI) | `xcodes-app` | renamed from `xcodes`; the CLI is the `xcodes` formula |
| Fonts | `font-meslo-lg-nerd-font`, `font-jetbrains-mono-nerd-font`, `font-fira-code-nerd-font` | cask-fonts tap is dead; fonts live in the main cask repo — no tap step |
| Facebook Messenger | — | `messenger` cask is deprecated AND disabled (2025-12) |
| FileZilla | — | no cask/formula exists (removed 2018); download from filezilla-project.org |
| Parallels | `parallels` (current major) | `parallels@26`, `parallels@20` for owned licenses; `@19` and `@18` deprecated 2026-11 |
| Xcode | — | no `xcode` cask; App Store or `xcodes` |

- Casks with `auto_updates true` (Chrome, VS Code, Slack, …): plain `brew
  upgrade` includes one when the installed app is older than the cask and skips
  it otherwise (new in 2026; it used to skip them all). `--greedy` forces
  the rest, `HOMEBREW_NO_UPGRADE_AUTO_UPDATES_CASKS=1` opts out
  (docs.brew.sh/FAQ; see mac-maintenance).
- Since **September 2026** official casks must pass Gatekeeper (signed +
  notarized); casks that didn't were disabled.

## Services & databases

- `brew services start|stop|run|list|info <formula>` manages launchd
  services (user-level; `sudo brew services` = system-level). Since 7.0 new
  registrations are labelled `sh.brew.<formula>`.
- `postgresql` alias currently points at `postgresql@19`; the versioned
  formulae `postgresql@17`, `@18` and `@19` are keg-only. Pin a major
  explicitly for local dev — major upgrades need `pg_upgrade`, not `brew
  upgrade`.
- `redis` remains a valid formula (8.x, AGPL-side license); `valkey` is the
  BSD fork alternative. Homebrew deprecates neither.

## Maintenance pointers (detail in mac-maintenance)

- `brew update` = refresh brew+metadata; `brew upgrade` = upgrade packages.
- Auto-update before install/upgrade/tap every 24h by default
  (`HOMEBREW_AUTO_UPDATE_SECS`); periodic cleanup every 30 days.
- `brew install`/`upgrade` ask for confirmation in a terminal and skip the
  question in a non-interactive shell (`--no-ask` skips it everywhere).
- `brew cleanup` prunes caches >120 days; `brew autoremove` drops orphaned
  deps; `HOMEBREW_NO_ENV_HINTS=1` silences hint spam.
