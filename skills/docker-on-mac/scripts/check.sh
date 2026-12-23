#!/bin/sh
# Verification for docker-on-mac. Exits non-zero on failure.
# Changes no settings; it does pull and run the small hello-world image.
fail=0
if ! command -v docker >/dev/null 2>&1; then
  echo "FAIL docker CLI not on PATH"
  exit 1
fi
echo "OK   docker CLI: $(docker --version)"
if docker compose version >/dev/null 2>&1; then
  echo "OK   $(docker compose version | head -1)"
else
  echo "FAIL docker compose: plugin not found (Homebrew CLI: cliPluginsExtraDirs missing from ~/.docker/config.json?)"
  fail=1
fi
if ! docker info >/dev/null 2>&1; then
  echo "FAIL engine not reachable - is the runtime (Desktop/OrbStack/colima) started?"
  exit 1
fi
echo "OK   engine reachable (context: $(docker context show 2>/dev/null))"
if docker run --rm hello-world >/dev/null 2>&1; then
  echo "OK   hello-world ran"
else
  echo "FAIL hello-world failed"
  fail=1
fi
exit $fail
