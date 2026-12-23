# Changelog

All notable changes to this repository's skills are documented here.
Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/);
versioning: [SemVer](https://semver.org) on the plugin manifest
(breaking skill-interface change → major, new skill → minor, fix → patch).

## [Unreleased]

## [0.4.0] - 2026-12-23

### Added
- One graded quality case per skill, so each can be measured with and without it. The
  cases write or fix a file in their folder; none needs to install anything.
- `scripts/test_check_scripts.py`: replays the wrong answers found in the bundled check
  scripts, with stub tools and a throwaway home folder. Part of `make check`.
- `cloud-dev-setup`: `aws login`, for accounts without IAM Identity Center.
- `git-ssh-identity`: the extra GitHub scope that uploading a signing key needs.

### Changed
- Versions, package names, licenses and install steps re-checked against vendor pages in
  December 2026: macOS 27, Homebrew 7, Node 26 LTS, Python 3.14 as the default,
  PostgreSQL 19, Java 27, Xcode 27.
- `editor-setup`: Cursor is called Grok Build since November 2026. The skill installs it
  under the new package name and says which name to look for. Its VS Code import replaces
  existing settings, and the skill now says so.
- `ai-dev-tools`: Google's agent is now Antigravity CLI. Gemini CLI stopped serving
  personal accounts in June 2026 and Homebrew disabled it in December. Codex, Copilot,
  Grok Build and Kimi Code install through Homebrew first.
- `mac-maintenance`: explains what `brew upgrade` now does with apps that update
  themselves, and warns that it quits and reopens running ones.
- `mobile-dev-setup` and `macos-dev-setup`: the iOS track asks for about 30 GB of free
  disk instead of 40 to 60. Xcode itself is under 5 GB now.
- `docker-on-mac`: government use needs a paid Docker plan. Rosetta in Docker Desktop is
  a setting, not the default.
- README rewritten: what you get, how to start on a fresh Mac, what to type, limits. The
  manual guide stays, shorter and corrected.

### Fixed
- `homebrew-setup`, `mac-maintenance`: the Brewfile snapshot used `--describe`, which
  Homebrew 7 rejects, and a fixed file name in `/tmp`, which made the second run fail.
- `dotfiles-setup`: on a Mac where one of the listed files was missing, chezmoi added
  none of them and the error was hidden. The secrets scan now looks in chezmoi's folder.
- `macos-defaults`: the snapshot meant for undoing changes recorded only errors in zsh.
- `docker-on-mac`: with Colima, `docker compose` failed because the Docker CLI was never
  told where Homebrew keeps its plugins.
- `mobile-dev-setup`: `xcodes` installs `Xcode-<version>.app`; the skill pointed at
  `Xcode.app`, and its check script did not see any other name.
- `mac-dev-apps`: AeroSpace is not in the official casks; it installs from its author's tap.
- `macos-dev-setup`, `macos-system-prep`: the read-only checks ran `git` on Macs without
  developer tools, which opens Apple's install dialog.
- Check scripts: commented-out lines counted as active, a Homebrew line for the wrong
  prefix passed, a disabled nvm counted as a conflict, and a failing `clang` was reported
  as OK.

### Security
- `cloud-dev-setup`: trusts the one Databricks formula instead of the whole tap.
- `ai-dev-tools`: vendor scripts go to a private temporary folder instead of a guessable
  `/tmp` name, and run with the shell they are written for.
- `homebrew-setup`: says what the install script trusts and names the signed alternative.
- `git-ssh-identity`, `macos-dev-setup`: say why they look in `~/.ssh`. They work with
  file names and public keys; no private key is opened or printed.

## [0.3.0] - 2026-08-31

### Added
- Adopted the current skillskit gate: executed trigger evals scoring every trigger
  prompt against every skill description (rank-1 routing accuracy 86.5%), a security
  scan over skill content and bundled scripts, ruff lint and format, README-shape
  validation, pre-commit hooks and a write-time lint hook.

### Changed
- Skill descriptions sharpened where the eval gate showed a sibling outranking a
  skill on its own trigger prompts, or a stated non-trigger matching better than any
  trigger. Fixes changed the scope boundary, not just the wording.

### Fixed
- Findings the new lint gate surfaced in this repo's own scripts, fixed at the
  source; where a rule was wrong for a line it is suppressed there with its reason.

### Added
- Initial 18-skill catalog covering fresh-macOS-to-dev-environment setup
  (facts verified against primary sources, August 2026):
  - `macos-dev-setup` — plan-first orchestrator sequencing all areas with
    verification and opt-in optional tracks.
  - `macos-system-prep` — OS updates, Xcode Command Line Tools, Rosetta 2,
    source directory.
  - `macos-security-baseline` — FileVault, firewall, Touch ID for sudo via
    `sudo_local`.
  - `macos-defaults` — verified `defaults write` preferences with apply
    steps and per-version caveats.
  - `homebrew-setup` — install, shellenv, doctor, Brewfile/`brew bundle`
    workflow, mas.
  - `zsh-setup` — Oh My Zsh + plugins, Powerlevel10k/Starship variant
    choice, Nerd Fonts, `.zshrc` structure, startup profiling.
  - `dev-cli-tools` — modern CLI toolbelt with required shell integrations.
  - `git-ssh-identity` — git defaults, ed25519 + Keychain, gh auth, SSH
    commit signing, includeIf identities.
  - `language-runtimes` — one-manager-per-runtime strategy; classic
    (nvm/pyenv+pipx+poetry/jenv+Temurin) and modern (mise+uv) profiles.
  - `dotfiles-setup` — Stow/chezmoi/bare-git, adopt-don't-overwrite,
    secrets hygiene, idempotent bootstrap.
  - `editor-setup` — VS Code/Cursor/Zed install, `code` CLI, merged
    settings baseline, extensions.
  - `mac-dev-apps` — GUI app baseline with verified cask tokens and
    tombstones (docker→docker-desktop, dead messenger/filezilla).
  - `docker-on-mac` — Docker Desktop/OrbStack/Colima decision with 2026
    licensing, install, verify, multi-arch.
  - `web-dev-setup` — pnpm (post-corepack), pinned PostgreSQL + Redis via
    brew services, API client.
  - `mobile-dev-setup` — iOS/Android subtrack selection, full Xcode
    pointing/license/simulators, Android SDK env, RN/Flutter prereqs.
  - `cloud-dev-setup` — AWS/Azure/GCloud/Databricks/kubectl/Terraform-or-
    OpenTofu with SSO-first auth.
  - `ai-dev-tools` — Claude Code, Codex, Gemini, Copilot, Grok Build, Kimi
    Code via official installers with subscription auth and guardrails.
  - `mac-maintenance` — recurring safe update pass with cask
    `auto_updates` semantics and disk reclaim.
- README manual setup guide (article) aligned 1:1 with the skill catalog.
- `docs/setup-prompt.md` — paste-ready `/goal` orchestrating a full setup
  session.
- `skills.sh.json` groupings for the skills.sh listing.

### Changed
- `zsh-setup` is now modern-only: Starship + Homebrew-installed plugins by
  default; Oh My Zsh/Powerlevel10k preserved for existing setups and kept
  as a legacy path in the reference.
- `language-runtimes` now defaults to the modern set for every runtime:
  mise (Node LTS, Java Temurin LTS, Go, Ruby) + uv (Python) + rustup
  (Rust); classic nvm/pyenv/jenv preserved-if-present.
- `editor-setup` installs VS Code **and Cursor** by default (Zed on
  request).
- `ai-dev-tools` adds the **pi** coding agent (Earendil) with verified
  install/auth facts.
- `macos-system-prep` and the README guide now queue the Apple Account /
  App Store sign-ins up front (prerequisite for mas installs like
  Amphetamine and for Xcode).
- README: new "Prerequisites (to run this installer)" section (agent
  harness, git, npx/gh install routes); manual guide now shows a command
  for every step (softwareupdate, fdesetup, socketfilterfw) and follows
  the modern stack.

- Stack refinements: `dotfiles-setup` now defaults to **chezmoi**
  (Stow/bare-git remain), `mac-dev-apps` recommends **Ghostty** as the
  default terminal and adds AeroSpace as a tiling option, `dev-cli-tools`
  adds optional atuin, `web-dev-setup` notes Bun as an optional extra
  runtime.
- New `docs/setup-wizard.md`: interactive paste-ready wizard prompt
  (inventory → profile → costed editable manifest → gated execution with
  a resumable state file), linked from the README.

- `macos-defaults`: Dock decluttering now works from a keep-list
  (Apps/Launchpad launcher, Notes, daily apps) with per-icon removal; the
  full `persistent-apps -array` reset is explicit-request-only.

### Notes
- Repository scaffolded from the skills template.
