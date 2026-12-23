#!/bin/sh
# Read-only verification for macos-system-prep. Exits non-zero on failure.
fail=0
check() { # $1 label, then the command
  label=$1
  shift
  if out=$("$@" 2>&1); then
    echo "OK   $label: $(echo "$out" | head -1)"
  else
    echo "FAIL $label: $(echo "$out" | head -1)"
    fail=1
  fi
}
check "macOS version" sw_vers -productVersion
check "architecture" uname -m
check "Xcode CLT path" xcode-select -p
if [ "$fail" -eq 0 ]; then
  check "git" git --version
  check "clang" clang --version
else
  # Apple's git and clang stubs open an install dialog when there are no developer tools.
  echo "INFO git, clang: not run, they come with the developer tools"
fi
if [ "$(uname -m)" = "arm64" ]; then
  if /usr/bin/pgrep -q oahd; then
    echo "OK   rosetta: installed (oahd running)"
  else
    echo "INFO rosetta: not installed (fine unless Intel-only binaries are needed)"
  fi
fi
[ -d "$HOME/Developer" ] || [ -d "$HOME/src" ] || [ -d "$HOME/projects" ] \
  && echo "OK   source dir: present" || echo "INFO source dir: none of ~/Developer ~/src ~/projects exists yet"
exit $fail
