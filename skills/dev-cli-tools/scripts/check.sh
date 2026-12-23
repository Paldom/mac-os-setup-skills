#!/bin/sh
# Read-only verification for dev-cli-tools. Exits non-zero if a tool is missing.
# Pass the tools the user chose (check.sh rg fzf); no arguments checks the default set.
fail=0
[ $# -gt 0 ] || set -- rg fd fzf bat eza zoxide jq gh
in_zshrc() { grep -q "^[^#]*$1" "${ZDOTDIR:-$HOME}/.zshrc" 2>/dev/null; } # commented lines don't count
for t in "$@"; do
  if command -v "$t" >/dev/null 2>&1; then
    echo "OK   $t"
  else
    echo "FAIL $t: not installed"
    fail=1
  fi
  case "$t" in
    fzf) line='fzf --zsh'; lost="Ctrl-R won't work" ;;
    zoxide) line='zoxide init'; lost="z won't work" ;;
    *) continue ;;
  esac
  if in_zshrc "$line"; then
    echo "OK   $t: '$line' is in ~/.zshrc"
  else
    echo "FAIL $t: '$line' missing from ~/.zshrc ($lost)"
    fail=1
  fi
done
exit $fail
