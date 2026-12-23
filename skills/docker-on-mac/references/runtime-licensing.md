# Container runtime licensing & facts (verified 2026-12-23)

Licensing changes; verify at the linked sources before advising an org.

## Docker Desktop (docs.docker.com/subscription-billing/desktop-license, docker.com/pricing)

- Free ("Docker Personal") covers: small businesses (**fewer than 250
  employees AND less than $10M annual revenue**), personal use, education,
  non-commercial open source. Exceeding either threshold → paid. Government
  entities → always paid.
- Paid at check time: "Teams" from $15 per user/month (2 or more users),
  custom pricing for large organizations. The page no longer lists a separate
  per-seat price for one developer; ask Docker.
- Cask: `docker-desktop` (renamed from `docker`, June/July 2025; old token
  aliases). Supports the current macOS and the two before it. Bundles compose
  plugin + buildx.
- amd64 on Apple Silicon: "Use Rosetta for x86_64/amd64 emulation" is listed as
  off by default and exists only with the Apple Virtualization framework.
  Docker VMM (GA, Settings → General → Virtual Machine Manager) has no Rosetta
  support: "emulation of amd64 architectures is slow".

## OrbStack (orbstack.dev/pricing)

- Free for **personal, non-commercial** use only. **Any commercial use →
  Pro** (~$8/user/mo billed annually, $96/yr; no size threshold). Commercial
  includes freelancers, non-profits, government, and anyone earning over
  $10,000 a year with it (docs.orbstack.dev/licensing). 30-day Pro trial.
- Cask `orbstack`; drop-in docker CLI/compose/buildx (installs them if
  missing); creates `docker context` "orbstack"; uses Rosetta for amd64.

## Colima (github.com/abiosoft/colima)

- MIT, free for everything. `brew install colima docker docker-compose
  docker-buildx`, then `cliPluginsExtraDirs` in `~/.docker/config.json` (both
  plugin formulae print this caveat; without it `docker compose` fails).
- Apple Silicon fast path: `colima start --vm-type=vz --vz-rosetta`
  (Virtualization.framework + Rosetta; needs macOS 13+).
- Active project (0.10.x releases through 2026). No GUI.

## Podman (podman.io)

- Free/open source, daemonless. Official installer recommended (podman.io
  labels brew "community, not recommended"): `podman machine init &&
  podman machine start`; listens for Docker API clients.

## Apple `container` (github.com/apple/container)

- v1.8.x (Dec 2026), also `brew install container`: Swift, one lightweight VM
  per container, OCI images. **Apple Silicon + macOS 26 or newer; no Docker
  Compose; no GUI.** Fine to experiment; not a Docker Desktop replacement yet.

## The formula-vs-cask trap

- `docker` **formula** = CLI client only (engine not included).
- `docker-desktop` **cask** = the full Desktop app.
- `docker-compose` formula = standalone compose (v5.x); Desktop/OrbStack
  bundle the `docker compose` plugin already — install it only for Colima.

## Verification

```sh
docker context ls
docker run --rm hello-world     # "installation appears to be working correctly"
docker version && docker info
```
