<p align="center">
  <img src="assets/icon.svg" alt="macOS Setup Skills icon" width="128"/>
</p>

# macOS Setup Skills

**Turn a new or half-configured Mac into a working development machine with your coding agent: it looks first, shows you a plan, installs what you approve, and checks every step.**

[Quick start](#quick-start) · [Skills](#skills) · [Do it by hand](#manual-setup-guide) · [Limits](#limits) · [Changelog](CHANGELOG.md)

[![CI](https://github.com/Paldom/mac-os-setup-skills/actions/workflows/ci.yml/badge.svg)](https://github.com/Paldom/mac-os-setup-skills/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![skills.sh](https://skills.sh/b/Paldom/mac-os-setup-skills)](https://skills.sh/Paldom/mac-os-setup-skills)

💻 **your Mac as it is** → 🔍 **inventory** → 📋 **a plan you trim** → ⚙️ **one area at a time, each checked** → ✅ **what is done, and what only you can do**

Eighteen [Agent Skills](https://agentskills.io) for developers with a new Mac, a wiped one, or one that grew messy. Setup guides age fast: Homebrew, Node, Cursor and Google's coding CLI all changed how you install them in 2026. One skill runs the whole setup; the other seventeen each do one job and work alone.

## What you get

- 📋 **Nothing installed behind your back.** You see what is missing and what it costs in disk space, and strike out what you don't want.
- 🧩 **Your setup survives.** SSH keys, Oh My Zsh, nvm, pyenv and dotfiles are found and kept, and a config file is backed up before it is rewritten.
- 📦 **Commands that work today.** Renamed and dead packages come with their replacement, checked against the vendors' own pages in December 2026.
- 🔐 **Security you don't have to remember.** FileVault, firewall, Touch ID for `sudo`, browser sign-ins instead of pasted keys. Gatekeeper and SIP stay on.
- ♻️ **A machine you can rebuild.** A Brewfile and a dotfiles repo bring the next Mac to the same place.
- 🧹 **Boring updates.** A monthly pass that shows what will change before it changes it.

## Quick start

You need an admin account and a coding agent. A factory-fresh Mac has neither Git nor Node, so start in Terminal with Apple's developer tools and wait until they are installed:

```sh
xcode-select --install
```

Then an agent, for example [Claude Code](https://code.claude.com/docs/en/setup), which needs a paid Claude plan or a Console account. Read the script, then run it:

```sh
curl -fsSL https://claude.ai/install.sh -o ~/claude-install.sh && less ~/claude-install.sh
bash ~/claude-install.sh
```

Now the skills. With Node.js 22.20 or newer:

```sh
npx skills add Paldom/mac-os-setup-skills -g
```

Without Node, inside `claude`:

```text
/plugin marketplace add Paldom/mac-os-setup-skills
/plugin install mac-os-setup-skills@mac-os-setup-skills
```

Say what you want, in your own words or by skill name:

```text
set up my new Mac for development
is my disk encrypted, and can sudo use Touch ID?
/docker-on-mac we are 400 people and don't want to pay for a license
/mac-maintenance
```

The first one runs the whole setup: a read-only inventory, a plan with optional tracks to pick from, then one area after the other. It ends with two lists, what is done and what is left for you, such as the App Store sign-in or a license key.

For a long session there are two prompts to paste: an [interactive wizard](docs/setup-wizard.md) that lets you edit every item and resume later, and a mostly hands-off [goal prompt](docs/setup-prompt.md).

| Other ways to install | Command |
| --- | --- |
| Specific agents | `npx skills add Paldom/mac-os-setup-skills -g -a codex -a cursor` |
| GitHub CLI 2.90 or newer | `gh skill install Paldom/mac-os-setup-skills` |
| One skill, pinned to a release | `gh skill install Paldom/mac-os-setup-skills <skill> --pin <tag>` |
| One skill, copied into a project | clone this repo, then copy `skills/<skill>` into the project's `.claude/skills/` |

## Skills

| Skill | Use it when | What you get | Try |
| --- | --- | --- | --- |
| [`macos-dev-setup`](skills/macos-dev-setup/) | You want the whole machine done | Inventory, plan, every area in the right order, a final report | `set up my new Mac` |
| [`macos-system-prep`](skills/macos-system-prep/) | Nothing is installed yet, or "invalid active developer path" | Updated macOS, Command Line Tools, Rosetta only if needed | `/macos-system-prep` |
| [`macos-security-baseline`](skills/macos-security-baseline/) | The Mac will hold keys and client code | FileVault, firewall, Touch ID for `sudo` that survives updates | `/macos-security-baseline` |
| [`homebrew-setup`](skills/homebrew-setup/) | `brew` is missing, or not found in new tabs | Homebrew on the right path, and a Brewfile to restore from | `set up a Brewfile` |
| [`zsh-setup`](skills/zsh-setup/) | The shell is bare or opens slowly | Suggestions, highlighting, the Starship prompt, a `.zshrc` with a structure | `my shell takes 2 seconds to open` |
| [`dev-cli-tools`](skills/dev-cli-tools/) | You want a better `grep`, `ls`, `cd` and diff | ripgrep, fd, fzf, bat, eza, zoxide, delta, lazygit, with the shell lines they need | `/dev-cli-tools` |
| [`git-ssh-identity`](skills/git-ssh-identity/) | Git asks for a passphrase, or commits show the wrong e-mail | SSH key in the Keychain, signed commits, work and personal identities kept apart | `sign my commits` |
| [`language-runtimes`](skills/language-runtimes/) | You need Node, Python, Java, Go, Rust or Ruby | One version manager per language: mise, uv, rustup, or the one you already use | `java 21 and 25 side by side` |
| [`macos-defaults`](skills/macos-defaults/) | Finder, Dock and keyboard get in the way | Hidden files, fast key repeat, no smart quotes, with a snapshot to go back to | `faster key repeat` |
| [`editor-setup`](skills/editor-setup/) | You need VS Code, Cursor (now Grok Build) or Zed | Editor, shell command, settings merged into yours, extensions you confirm | `code command not found` |
| [`dotfiles-setup`](skills/dotfiles-setup/) | Your config should outlive this Mac | A chezmoi, Stow or bare-Git repo, scanned for secrets before the first commit | `/dotfiles-setup` |
| [`mac-dev-apps`](skills/mac-dev-apps/) | You want browsers, chat, a terminal, a launcher | Apps with current package names, and a list of the sign-ins they need | `install my Mac apps` |
| [`docker-on-mac`](skills/docker-on-mac/) | You need containers | Docker Desktop, OrbStack or Colima, picked by license and working | `docker desktop or orbstack?` |
| [`web-dev-setup`](skills/web-dev-setup/) | You build for the web | pnpm, PostgreSQL on a fixed major version, Redis, an API client | `psql command not found` |
| [`mobile-dev-setup`](skills/mobile-dev-setup/) | You build for iOS or Android | Xcode and simulators, Android Studio and SDK, what React Native and Flutter need | `set up iOS development` |
| [`cloud-dev-setup`](skills/cloud-dev-setup/) | You use AWS, Azure, Google Cloud or Databricks | Their CLIs plus kubectl and Terraform or OpenTofu, signed in without static keys | `/cloud-dev-setup aws and databricks` |
| [`ai-dev-tools`](skills/ai-dev-tools/) | You want coding agents in the terminal | Claude Code, Codex, Antigravity, Copilot, Grok Build, Kimi Code, pi, and the guardrails | `/ai-dev-tools codex and copilot` |
| [`mac-maintenance`](skills/mac-maintenance/) | It has been a month | Homebrew, App Store, macOS and runtimes updated, disk space back | `/mac-maintenance` |

## Manual setup guide

The same path without an agent. The order matters: each step needs the one before. Commands are for Apple silicon. First run this once, so that zsh ignores comments in what you paste:

```sh
setopt interactive_comments
```

### 1. macOS, sign-ins and developer tools

*Everything below needs Git and a compiler, and App Store installs stop later if you are not signed in.*

Sign in to your Apple Account in System Settings and open the App Store once. Then:

```sh
softwareupdate --list
sudo softwareupdate --install --recommended
xcode-select --install
mkdir -p ~/Developer
```

The updates may restart the Mac. Wait until the developer tools are installed before you go on. `~/Developer` keeps code out of iCloud's reach. Rosetta is only for Intel-only apps: `sudo softwareupdate --install-rosetta`. → [macos-system-prep](skills/macos-system-prep/)

### 2. Security

*Encrypt the disk before keys land on it, and make `sudo` easy so you never weaken it.*

Turn on FileVault in System Settings → Privacy & Security, and keep a recovery key in your password manager. Then the firewall and Touch ID for `sudo`:

```sh
fdesetup status
sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setglobalstate on
ls /etc/pam.d/sudo_local
# only if that file does not exist yet:
sed -e 's/^#auth/auth/' /etc/pam.d/sudo_local.template | sudo tee /etc/pam.d/sudo_local
```

If `sudo_local` exists, back it up and uncomment its `pam_tid` line instead. Test in a new window with `sudo -k && sudo true`, and leave the old one open until it works. A tool that asks you to switch off Gatekeeper or SIP is a red flag. → [macos-security-baseline](skills/macos-security-baseline/)

### 3. Homebrew

*One package manager for tools and apps, and one file that lists them all.*

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv zsh)"
brew doctor
```

This runs whatever the Homebrew project has online at that moment. If you want something signed, use `Homebrew.pkg` from their [latest release](https://github.com/Homebrew/brew/releases/latest).

After the last step of this guide, save the list. `brew bundle install` restores it on the next Mac:

```sh
brew bundle dump --file=~/Brewfile
brew bundle install --file=~/Brewfile
```

→ [homebrew-setup](skills/homebrew-setup/)

### 4. Shell and prompt

*You will live here. Starship is fast and maintained; Powerlevel10k gets almost no support any more.*

```sh
brew install zsh-autosuggestions zsh-syntax-highlighting starship
brew install --cask font-jetbrains-mono-nerd-font
cat >> ~/.zshrc <<'EOF_ZSHRC'
setopt interactive_comments
autoload -Uz compinit && compinit
source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
eval "$(starship init zsh)"
EOF_ZSHRC
```

Select the Nerd Font in your terminal's profile; installing it is not enough. With Oh My Zsh already in place, keep it: set `ZSH_THEME=""` and add only the Starship line after `source $ZSH/oh-my-zsh.sh`. → [zsh-setup](skills/zsh-setup/)

### 5. Command-line tools

*Faster than what macOS ships, and history search alone pays for the step.*

```sh
brew install ripgrep fd fzf bat eza zoxide tree wget jq yq gh git-delta lazygit htop
echo 'source <(fzf --zsh)' >> ~/.zshrc
echo 'eval "$(zoxide init zsh)"' >> ~/.zshrc
```

Ctrl-R searches your history, `z name` jumps to a folder you have visited. → [dev-cli-tools](skills/dev-cli-tools/)

### 6. Git and SSH

*One key in the Keychain: one passphrase prompt, and the same key signs your commits.*

```sh
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
git config --global fetch.prune true
git config --global rebase.autoStash true
git config --global push.autoSetupRemote true
git config --global rerere.enabled true
git config --global merge.conflictstyle zdiff3

ssh-keygen -t ed25519 -C "you@example.com"
printf 'Host github.com\n  AddKeysToAgent yes\n  UseKeychain yes\n  IdentityFile ~/.ssh/id_ed25519\n' >> ~/.ssh/config
/usr/bin/ssh-add --apple-use-keychain ~/.ssh/id_ed25519
gh auth login
ssh -T git@github.com
```

Set a passphrase when asked, and say no if `ssh-keygen` wants to overwrite a key. For the Verified badge, upload the key a second time as a signing key:

```sh
git config --global gpg.format ssh
git config --global user.signingkey ~/.ssh/id_ed25519.pub
git config --global commit.gpgsign true
gh auth refresh -h github.com -s write:ssh_signing_key
gh ssh-key add ~/.ssh/id_ed25519.pub --type signing
```

→ [git-ssh-identity](skills/git-ssh-identity/)

### 7. Languages

*Projects need different versions, and two managers for one language fight over PATH. mise covers Node, Java, Go and Ruby, uv covers Python, rustup covers Rust.*

```sh
brew install mise uv rustup
echo 'eval "$(mise activate zsh)"' >> ~/.zshrc
eval "$(mise activate zsh)"
mise use -g node@lts java@temurin-25 go@latest
mise settings add idiomatic_version_file_enable_tools node
uv python install 3.14
echo 'export PATH="$HOMEBREW_PREFIX/opt/rustup/bin:$PATH"' >> ~/.zshrc
"$HOMEBREW_PREFIX/opt/rustup/bin/rustup" default stable
```

The `settings` line makes mise read `.nvmrc`. `java@latest` would give you a release without long-term support. If nvm, pyenv or jenv already works for you, keep it. → [language-runtimes](skills/language-runtimes/)

### 8. macOS preferences

*Hidden files, fast key repeat and no smart quotes: small things you meet a hundred times a day.*

```sh
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock show-recents -bool false
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
mkdir -p ~/Screenshots
defaults write com.apple.screencapture location -string "$HOME/Screenshots"
defaults write com.apple.screencapture type -string "png"
killall Finder Dock
```

Key repeat needs a logout. If indexing slows the Mac down, exclude `~/Developer` in System Settings → Spotlight → Search Privacy. → [macos-defaults](skills/macos-defaults/)

### 9. Editors

*VS Code has the largest ecosystem. Cursor, renamed Grok Build in November 2026, is its AI-first fork.*

```sh
brew install --cask visual-studio-code grok-build-app
code --version && cursor --version
```

Good first settings: `"editor.formatOnSave": true`, `"files.trimTrailingWhitespace": true`, `"files.insertFinalNewline": true`, and `"[markdown]": {"files.trimTrailingWhitespace": false}`. To copy your VS Code setup into Grok Build, use its Settings → General → Account → VS Code Import; that replaces what is there. → [editor-setup](skills/editor-setup/)

### 10. Apps

*Installed from the command line, they end up in the Brewfile. `mas` covers what only the App Store has.*

```sh
brew install --cask ghostty google-chrome firefox slack zoom spotify figma raycast rectangle dbeaver-community vlc pika
brew install mas
mas get 937984704
```

The last line is Amphetamine. Then sign in to each app, and free ⌘Space for Raycast in System Settings → Keyboard → Keyboard Shortcuts → Spotlight. Old guides name packages that are gone: `messenger` is discontinued, `filezilla` never came back (use `cyberduck`), `docker` is now `docker-desktop`. → [mac-dev-apps](skills/mac-dev-apps/)

### 11. Dotfiles

*Everything you just configured should survive this Mac: settings in Git, packages in the Brewfile.*

```sh
brew install chezmoi gitleaks
chezmoi init
chezmoi add ~/.zshrc ~/.zprofile ~/.gitconfig ~/Brewfile
gitleaks dir ~/.local/share/chezmoi
chezmoi cd
```

If one of the files is missing, chezmoi adds none of them. `chezmoi cd` opens the repo: commit, add a private remote, push. Never add `~/.ssh`, `~/.aws` or `.env` files. On the next Mac, `chezmoi init --apply <repo-url>` brings it back. → [dotfiles-setup](skills/dotfiles-setup/)

### 12. Optional tracks

| Track | Commands | Watch out for |
| --- | --- | --- |
| [Containers](skills/docker-on-mac/) | `brew install --cask docker-desktop` or `orbstack`, or `brew install colima docker docker-compose docker-buildx` and `colima start` | Docker Desktop is free below 250 employees and $10M revenue, OrbStack for personal use, Colima for everyone. With Colima, `docker compose` needs `cliPluginsExtraDirs` in `~/.docker/config.json` |
| [Web](skills/web-dev-setup/) | `brew install pnpm postgresql@17 redis`, `brew services start postgresql@17`, `brew services start redis`, `brew install --cask bruno` | `psql` is not on PATH until you add `$HOMEBREW_PREFIX/opt/postgresql@17/bin`. Node no longer ships corepack |
| [iOS](skills/mobile-dev-setup/) | Xcode from the App Store, then `sudo xcode-select -s /Applications/Xcode.app/Contents/Developer`, `sudo xcodebuild -license accept`, `sudo xcodebuild -runFirstLaunch`, `xcodebuild -downloadPlatform iOS` | Keep about 30 GB free. Xcode 27 needs macOS 26.6 or newer |
| [Android](skills/mobile-dev-setup/) | `brew install --cask android-studio`, finish its setup wizard, set `ANDROID_HOME`, run `sdkmanager --licenses` | Use arm64 emulator images. Add `brew install watchman` for React Native, run `flutter doctor` for Flutter |
| [Cloud](skills/cloud-dev-setup/) | `brew install awscli azure-cli kubectl databricks/tap/databricks`, `brew install --cask gcloud-cli`, and `brew install opentofu` or `hashicorp/tap/terraform` | Sign in through the browser: `aws configure sso` or `aws login`, `az login`, `gcloud init`, `databricks auth login`. No access keys in shell files |
| [AI agents](skills/ai-dev-tools/) | `brew install --cask codex antigravity-cli copilot-cli grok-build`, `brew install kimi-code` | Gemini CLI stopped working for personal accounts in June 2026; Antigravity replaces it. Set permission rules before you let an agent loose |

### 13. Keep it current

*A Mac nobody updates breaks at a bad moment. Once a month is enough.*

```sh
brew update && brew outdated
brew upgrade && brew cleanup
mas update
softwareupdate --list
```

`brew upgrade` quits and reopens running apps that it updates, so save your work first. Install macOS updates when a restart suits you. → [mac-maintenance](skills/mac-maintenance/)

## Limits

- **Apple silicon and macOS 15 or newer.** The commands mostly work on Intel Macs, but Homebrew stopped building packages for them in September 2026.
- **Your own Mac, with an admin account.** Not for machines a company manages through MDM.
- **It cannot sign in for you.** App Store, FileVault recovery key, licenses and subscriptions stay on your list.
- **There is no undo button.** Changed files get a backup and preferences get a snapshot; installed packages you remove yourself.
- **`defaults` keys are not re-checked on macOS 27.** Apple does not document them, so the skill applies them in groups and has you look.
- **Facts age.** The reference files carry the date they were checked. When a command fails, the vendor's page wins.
- **No measured benefit yet.** The skills pass static checks and a word-matching test of their descriptions. How much better an agent does with them than without has not been measured.

## Repository structure

```
skills/            # one folder per skill: SKILL.md, evals/, some with scripts/ and references/
docs/              # setup prompts, authoring guide, eval method, deployment
scripts/           # the gate: validator, eval scorer, self-checks
skills.sh.json     # groups for the skills.sh page
.claude/           # hooks and the bundled add-skill / publish-repo skills
.claude-plugin/    # plugin and marketplace manifests
```

Agent instructions are in [AGENTS.md](AGENTS.md). `make check` runs every check, and CI runs the same on each pull request.

## Contributing and support

Contributions are welcome: [CONTRIBUTING.md](CONTRIBUTING.md) has the proposal process and the checklist, and the [Code of Conduct](CODE_OF_CONDUCT.md) applies. A command that stopped working is the most useful report. Questions go to [SUPPORT.md](SUPPORT.md), bugs and ideas to the [issue templates](../../issues/new/choose), security problems privately as [SECURITY.md](SECURITY.md) describes.

## License

[MIT](LICENSE) © 2026 Paldom

<!-- attribution:start -->
---

[![Built with skillskit](https://img.shields.io/badge/built%20with-skillskit-F5A623)](https://github.com/Paldom/skillskit)

Scaffolded with [skillskit](https://github.com/Paldom/skillskit) — eval-first Agent
Skills tooling. This line is yours to delete; nothing checks for it.
<!-- attribution:end -->
