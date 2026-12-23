# Verified cask/mas catalog (checked live against formulae.brew.sh, 2026-12-23)

Tokens verified individually via the Homebrew cask API on the date above.
Re-verify tokens that matter with `brew info --cask <token>` before install.

## Working tokens

| App | Token | Notes |
|---|---|---|
| Google Chrome | `google-chrome` | auto_updates |
| Firefox | `firefox` | auto_updates |
| Slack | `slack` | auto_updates |
| Zoom | `zoom` | |
| Spotify | `spotify` | |
| Figma | `figma` | |
| Warp | `warp` | account sign-in for AI features |
| Ghostty | `ghostty` | config at ~/.config/ghostty/config |
| iTerm2 | `iterm2` | |
| Raycast | `raycast` | Apple Silicon only since v2; manual ⌘Space remap |
| Rectangle | `rectangle` | free/open source |
| AeroSpace | `nikitabobko/tap/aerospace` | tiling window manager; author's tap, the full name trusts only this cask |
| Pika | `pika` | color picker |
| VLC | `vlc` | |
| DBeaver CE | `dbeaver-community` | |
| TablePlus | `tableplus` | freemium |
| GitHub Desktop | `github` | |
| Google Drive | `google-drive` | sign-in |
| NordVPN | `nordvpn` | sign-in + system extension approval |
| OpenVPN Connect | `openvpn-connect` | |
| Parallels Desktop | `parallels` (current major, 27, Apple Silicon only); `parallels@26`, `parallels@20` | license; admin password; `@19`/`@18` deprecated 2026-11 |
| JetBrains Toolbox | `jetbrains-toolbox` | manages IntelliJ/PyCharm/... installs |
| 1Password | `1password` (+ `1password-cli`) | |
| Cyberduck | `cyberduck` | FileZilla replacement |
| VS Code / Grok Build (was Cursor) / Zed | `visual-studio-code` / `grok-build-app` / `zed` | old token `cursor` still resolves → editor-setup |
| OrbStack / Docker Desktop | `orbstack` / `docker-desktop` | → docker-on-mac |
| Android Studio | `android-studio` | → mobile-dev-setup |
| Temurin JDK | `temurin@25` (LTS) | → language-runtimes |
| Nerd Fonts | `font-meslo-lg-nerd-font`, `font-jetbrains-mono-nerd-font`, `font-fira-code-nerd-font` | no tap needed |

## Tombstones & traps

| Ask | Status | Do instead |
|---|---|---|
| `messenger` | deprecated AND disabled (2025-12) | messenger.com in a browser |
| `filezilla` | no cask/formula (removed 2018) | `cyberduck`, Transmit, or vendor download |
| `docker` (cask sense) | renamed → `docker-desktop` (2025-06); old token aliases; bare `brew install docker` = CLI formula only | be explicit: `--cask docker-desktop` |
| `google-cloud-sdk` | renamed → `gcloud-cli` | → cloud-dev-setup |
| `cursor` | renamed → `grok-build-app` (2026-11-30); the app is now "Grok Build" | → editor-setup |
| `aerospace` | not in the official casks | `nikitabobko/tap/aerospace` |
| `kimi` | exists, but is Moonshot's chat app | the coding CLI is `brew install kimi-code` → ai-dev-tools |
| `xcode` | never existed as a cask | App Store / `xcodes` → mobile-dev-setup |
| Amphetamine "cask" | App Store-exclusive; sites claiming a cask are junk | `mas install 937984704` |
| `brew tap homebrew/cask-fonts` | tap deleted | fonts install directly from homebrew/cask |

## mas (Mac App Store)

- `brew install mas`; requires the user signed into the **App Store app**
  (mas v7 removed `signin`) and root: `get`, `install` and `update` prompt for
  the Mac password. Mostly limited to previously-"purchased"
  (including free) apps; paid apps can't be bought through it.
- Useful ids: Amphetamine `937984704`, Xcode `497799835`.
- Brewfile line: `mas "Amphetamine", id: 937984704`.

## Update semantics

Casks marked auto_updates (Chrome, VS Code, Slack, …) self-update. Since 2026,
plain `brew upgrade` also upgrades one whose installed copy is
older than the cask, and skips the rest. Forcing brew to manage them all:
`brew upgrade --cask --greedy` (usually unnecessary; see mac-maintenance).

## Notarization

Since **September 2026** official casks must pass Gatekeeper (signed +
notarized). Unmaintained niche casks that failed were disabled; fall back to
the vendor's download for those, never to a Gatekeeper bypass.
