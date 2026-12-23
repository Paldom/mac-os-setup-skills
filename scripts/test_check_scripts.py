#!/usr/bin/env python3
"""Self-check for the bundled check.sh scripts: stub tools on PATH, a throwaway HOME.

Each test is a defect that once made a script report the wrong thing. Nothing here
runs a real tool or reads the real home directory. Standard library only.
"""

import subprocess
import tempfile
from pathlib import Path

SKILLS = Path(__file__).resolve().parent.parent / "skills"
SYSTEM_PATH = "/usr/bin:/bin"


def run(skill: str, stubs: dict, home: dict, args: tuple = (), env: dict | None = None):
    """Run one check.sh; returns (exit code, output, lines the stubs logged)."""
    with tempfile.TemporaryDirectory(prefix="check sh ") as tmp:  # the space is deliberate
        root = Path(tmp)
        (root / "bin").mkdir()
        (root / "home").mkdir()
        for name, body in stubs.items():
            stub = root / "bin" / name
            stub.write_text(f'#!/bin/sh\necho "{name} $*" >> "$STUB_LOG"\n{body}\n')
            stub.chmod(0o755)
        for name, text in home.items():
            path = root / "home" / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(text)
        log = root / "log"
        log.touch()
        done = subprocess.run(
            ["/bin/sh", str(SKILLS / skill / "scripts" / "check.sh"), *args],
            env={
                "HOME": str(root / "home"),
                "PATH": f"{root / 'bin'}:{SYSTEM_PATH}",
                "STUB_LOG": str(log),
                **{k: v.replace("$ROOT", str(root)) for k, v in (env or {}).items()},
            },
            capture_output=True,
            text=True,
            check=False,
            timeout=30,
        )
        return done.returncode, done.stdout + done.stderr, log.read_text()


BREW = {
    "brew": 'case "$1" in --prefix) echo /opt/homebrew ;; *) echo "Homebrew 7.0.0" ;; esac',
    "uname": "echo arm64",
}


def test_brew_line_must_be_live_and_for_this_brew():
    good = 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"\n'
    code, out, _ = run("homebrew-setup", BREW, {".zprofile": good})
    assert code == 0 and "present once" in out, out
    code, out, _ = run("homebrew-setup", BREW, {".zprofile": f"# {good}"})
    assert code == 1 and "no brew shellenv line" in out, out
    stale = good.replace("/opt/homebrew", "/usr/local")
    code, out, _ = run("homebrew-setup", BREW, {".zprofile": stale})
    assert code == 1 and "another Homebrew" in out, out
    code, out, _ = run("homebrew-setup", BREW, {".zprofile": good * 2})
    assert code == 0 and "dedupe" in out, out
    assert run("homebrew-setup", BREW, {})[0] == 1


def test_a_disabled_manager_is_not_a_conflict():
    stubs = {
        "mise": 'echo "node  26.15.1  ~/.config/mise/config.toml  lts"',
        "node": "echo v26.15.1",
    }
    mise = 'eval "$(mise activate zsh)"\n'
    nvm = '[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"  # loads nvm\n'
    code, out, _ = run("language-runtimes", stubs, {".zshrc": f"# {nvm}{mise}", ".nvm/x": ""})
    assert code == 0 and "manager mise -> v26.15.1" in out, out
    code, out, _ = run("language-runtimes", stubs, {".zshrc": nvm + mise})
    assert code == 1 and "nvm mise" in out, out


def test_cli_tools_honours_the_choice_and_ignores_comments():
    stubs = {"rg": "", "fzf": ""}
    live = {".zshrc": "source <(fzf --zsh)\n"}
    assert run("dev-cli-tools", stubs, live, ("rg", "fzf"))[0] == 0
    assert run("dev-cli-tools", stubs, {".zshrc": "# source <(fzf --zsh)\n"}, ("fzf",))[0] == 1
    assert run("dev-cli-tools", stubs, live)[0] == 1  # the default set is not all there


def test_no_developer_tools_means_git_is_never_run():
    stubs = {"sw_vers": "echo 27.3", "uname": "echo x86_64", "git": "", "clang": ""}
    broken = {**stubs, "xcode-select": 'echo "error: no tools" >&2; exit 2'}
    code, out, log = run("macos-system-prep", broken, {})
    assert code == 1 and "git " not in log and "clang " not in log, out + log
    ready = {**stubs, "xcode-select": "echo /Library/Developer/CommandLineTools", "clang": "exit 1"}
    code, out, _ = run("macos-system-prep", ready, {})
    assert code == 1 and "FAIL clang" in out, out


def test_docker_stops_when_the_engine_is_down():
    code, out, log = run("docker-on-mac", {"docker": '[ "$1" != info ]'}, {})
    assert code == 1 and "engine not reachable" in out and "docker run" not in log, out + log
    code, out, _ = run("docker-on-mac", {"docker": '[ "$1" != compose ]'}, {})
    assert code == 1 and "plugin not found" in out, out
    assert run("docker-on-mac", {"docker": "echo ok"}, {})[0] == 0


def test_ssh_check_lists_public_names_only():
    stubs = {"git": 'echo "Ada"', "ssh": 'echo "Hi ada! You have successfully authenticated"'}
    home = {
        ".ssh/id_work": "PRIVATE-BYTES",
        ".ssh/id_work.pub": "ssh-ed25519 AAAA",
        ".ssh/config": "Host github.com\n  UseKeychain no\n",
    }
    code, out, _ = run("git-ssh-identity", stubs, home)
    assert code == 0 and "id_work.pub" in out and "PRIVATE-BYTES" not in out, out
    assert "no UseKeychain" in out, out


def test_versioned_xcode_is_found():
    stubs = {
        "xcode-select": 'echo "$APP/Contents/Developer"',
        "xcodebuild": 'echo "Xcode 27.3"',
        "xcrun": 'echo "iPhone 18"',
    }
    env = {"XCODES_DIRECTORY": "$ROOT/home/apps", "APP": "$ROOT/home/apps/Xcode-27.3.0.app"}
    home = {"apps/Xcode-27.3.0.app/x": ""}
    code, out, _ = run("mobile-dev-setup", stubs, home, env=env)
    assert code == 0 and "Xcode 27.3" in out, out
    env["APP"] = "/Library/Developer/CommandLineTools"
    code, out, _ = run("mobile-dev-setup", stubs, home, env=env)
    assert code == 1 and "Xcode-27.3.0.app/Contents/Developer'" in out, out


if __name__ == "__main__":
    tests = [(n, f) for n, f in sorted(globals().items()) if n.startswith("test_")]
    for name, test in tests:
        test()
        print(f"ok  {name}")
    print(f"OK: {len(tests)} passed")
