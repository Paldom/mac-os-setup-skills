#!/bin/sh
# Read-only verification for homebrew-setup. Exits non-zero on failure.
fail=0
if ! command -v brew >/dev/null 2>&1; then
  echo "FAIL brew: not on PATH"
  exit 1
fi
echo "OK   brew: $(brew --version | head -1)"
prefix=$(brew --prefix)
arch=$(uname -m)
case "$arch $prefix" in
  "arm64 /opt/homebrew" | "x86_64 /usr/local") echo "OK   prefix: $prefix ($arch)" ;;
  "arm64 /usr/local")
    echo "FAIL prefix: $prefix on arm64 (expected /opt/homebrew - Rosetta-era install?)"
    fail=1 ;;
  *) echo "INFO prefix: $prefix on $arch is a custom one (rules: docs.brew.sh/Support-Tiers)" ;;
esac
# Commented-out lines don't count, and neither does a line for a brew that isn't this one.
zprofile="${ZDOTDIR:-$HOME}/.zprofile"
lines=$(grep -E '^[^#]*brew shellenv' "$zprofile" 2>/dev/null)
mine=$(printf '%s\n' "$lines" | grep -cE "($prefix/bin/|[^/])brew shellenv")
if [ -z "$lines" ]; then
  echo "FAIL .zprofile: no brew shellenv line (new terminals won't find brew)"
  fail=1
elif [ "$mine" -eq 0 ]; then
  echo "FAIL .zprofile: the shellenv line is for another Homebrew, not $prefix (replace it)"
  fail=1
elif [ "$(printf '%s\n' "$lines" | wc -l)" -gt 1 ]; then
  echo "WARN .zprofile: more than one shellenv line (dedupe)"
else
  echo "OK   .zprofile: shellenv line present once"
fi
exit $fail
