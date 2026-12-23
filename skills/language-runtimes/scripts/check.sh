#!/bin/sh
# Read-only verification for language-runtimes: detects managers and conflicts.
# Exits non-zero only on a two-managers-one-runtime conflict.
# A manager counts when an uncommented line in a zsh startup file activates it. A kept
# ~/.nvm, or a pyenv that is installed but switched off, is not a conflict.
fail=0
managers_node=""; managers_py=""; managers_java=""
active() { # $1 extended regex for the manager's init line
  for rc in .zshenv .zprofile .zshrc; do
    grep -Eq "^[^#]*($1)" "${ZDOTDIR:-$HOME}/$rc" 2>/dev/null && return 0
  done
  return 1
}
active 'nvm\.sh|plugins=.*[( ]nvm[ )]' && managers_node="$managers_node nvm"
active 'fnm env' && managers_node="$managers_node fnm"
active '\.volta/bin|VOLTA_HOME' && managers_node="$managers_node volta"
active 'pyenv init|\.pyenv/shims' && managers_py="$managers_py pyenv"
active 'conda\.sh|conda.*shell\.zsh' && managers_py="$managers_py conda"
# uv coexists with interpreter managers (it can consume their pythons) - report, don't count
command -v uv >/dev/null 2>&1 && echo "INFO python: uv present ($(uv --version 2>/dev/null))"
active 'jenv init|\.jenv/shims' && managers_java="$managers_java jenv"
active 'sdkman-init\.sh' && managers_java="$managers_java sdkman"
if command -v mise >/dev/null 2>&1 && active 'mise activate|mise/shims'; then
  tools=$(mise ls --current 2>/dev/null)
  echo "$tools" | grep -qi '^node' && managers_node="$managers_node mise"
  echo "$tools" | grep -qi '^python' && managers_py="$managers_py mise"
  echo "$tools" | grep -qi '^java' && managers_java="$managers_java mise"
fi
report() { # $1 runtime, $2 managers, $3 version-cmd
  n=$(echo "$2" | wc -w | tr -d ' ')
  v=$(eval "$3" 2>/dev/null | head -1)
  if [ "$n" -gt 1 ]; then
    echo "FAIL $1: multiple managers active:$2 (pick one)"
    fail=1
  elif [ "$n" -eq 1 ]; then
    echo "OK   $1: manager$2 -> ${v:-not installed}"
  else
    echo "INFO $1: no version manager (${v:-runtime absent})"
  fi
}
report node "$managers_node" "node -v"
report python "$managers_py" "python3 --version"
report java "$managers_java" "java --version"
exit $fail
