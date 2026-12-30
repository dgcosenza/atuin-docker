# Atuin Server for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/atuin-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/atuin-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/atuin-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/atuin-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/atuin-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/atuin-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/atuin-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/atuin-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/atuin-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/atuin-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/atuin-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/atuin-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18134/badge)](https://www.bestpractices.dev/projects/18134)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fatuin%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/atuin-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fatuin%2Fsupply-chain.json)](https://github.com/dgcosenza/atuin-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fatuin%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/atuin-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/atuin-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/atuin-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/atuin-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/atuin-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/atuin-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/atuin-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/atuin-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/atuin-docker?label=version&logo=github)](https://github.com/dgcosenza/atuin-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/atuin-docker?label=released&logo=github)](https://github.com/dgcosenza/atuin-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/atuin-docker?logo=github)](https://github.com/dgcosenza/atuin-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/atuin?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/atuin)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/atuin/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/atuin)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/atuin-docker/pkgs/container/atuin)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/atuin-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-MIT-green?logo=opensourceinitiative&logoColor=white)](https://github.com/atuinsh/atuin/blob/main/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/atuin-docker?logo=github)](https://github.com/dgcosenza/atuin-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

A source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [Atuin Server](https://atuin.sh/) — encrypted shell history sync server compiled from official Rust source. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/atuin`](https://hub.docker.com/r/dgcosenza/atuin)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/atuin`](https://github.com/dgcosenza/atuin-docker/pkgs/container/atuin) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/atuin`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/atuin-docker`](https://github.com/dgcosenza/atuin-docker)
- **Upstream Application:** [`atuinsh/atuin`](https://atuin.sh/) (`MIT`)

---

## Overview

`dgcosenza/atuin` compiles official tagged releases of `atuin-server` natively on `linux/amd64` and `linux/arm64`:

- **Rootless & read-only rootfs ready:** Runs as `USER atuin` (`1000:1000`) under `tini`, verified with `--read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Flexible database backend:** Supports both embedded SQLite (`ATUIN_DB_URI=sqlite:///config/atuin.db`) and external PostgreSQL (`dgcosenza/postgresql`).
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Atuin Server | `18.30.0` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 44.4 MB, arm64: 44.7 MB` |
| Last verified build (UTC) | `2026-12-30` |
| Published multi-arch digest | `dgcosenza/atuin@sha256:38f0c945262d7489dbc53c8735232f816681a8dcdfbd55faa0967ffd811044aa` |
| GHCR mirror | `ghcr.io/dgcosenza/atuin@sha256:38f0c945262d7489dbc53c8735232f816681a8dcdfbd55faa0967ffd811044aa` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/atuin@sha256:38f0c945262d7489dbc53c8735232f816681a8dcdfbd55faa0967ffd811044aa` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (21 upstream-unfixed) |

**Recent upstream changes:**
- After this version has opened your history, 18.29.0 can't open it anymore. If you might want to go back, first back up your Atuin data directory.
- `%`, `_`, `*`, `?` and `[` match literally in fulltext and fuzzy search. For patterns, use a regex such as `r/^git (push|pull)/`.
- `atuin search` rejects `--limit 0`, and negative values of `--limit` and `--offset`. To get every match, leave `--limit` out.
- `[threads.resume]` templates now expand `~` and environment variables. If a template needs a literal `$`, as in `sh -c '... "$1"'`, put it in single quotes. A variable that isn'...
- You can log in to Atuin Hub with an API token, for example on a server or in CI: `atuin login --token - < token.txt`, or set `ATUIN_API_TOKEN`. You still need your encryption ke...

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-12064`, `CVE-2026-137717`, `CVE-2026-144713`, `CVE-2026-144715`, `CVE-2026-146838` (+11 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/atuin`), **GHCR** (`ghcr.io/dgcosenza/atuin`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/atuin`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/atuin-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `18.28.0-20261214`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `18.28.0`) | Moving | Latest Debian 13 rebuild of that Atuin release. |
| `18` | Moving | Latest verified Atuin 18.x build. |
| `latest` | Moving | Latest verified Atuin Server build. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays — see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/atuin:18.28.0@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/atuin:18.28.0@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/atuin:18.28.0@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Rust release binary smoke-tested (`--read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Rust release binary smoke-tested (`--read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

```bash
docker run -d --name atuin \
  --restart unless-stopped \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  -v atuin_config:/config \
  -p 127.0.0.1:8888:8888 \
  -e ATUIN_OPEN_REGISTRATION=false \
  -e ATUIN_DB_URI=sqlite:///config/atuin.db \
  dgcosenza/atuin:latest
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/atuin-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration.

---

## Configuration

### Ports & Volumes

| Resource | Details | Purpose |
| --- | --- | --- |
| `8888/tcp` | HTTP sync API | Atuin sync server & `/healthz` endpoint |
| `/config` | Owner `atuin:atuin` (`1000:1000`) | Server configuration (`server.toml`) and optional SQLite database |

### Environment Variables

| Variable | Default | Description |
| --- | --- | --- |
| `ATUIN_HOST` | `0.0.0.0` | Listen address |
| `ATUIN_PORT` | `8888` | Listen port |
| `ATUIN_DB_URI` | *(required)* | PostgreSQL (`postgres://...`) or SQLite (`sqlite:///config/atuin.db`) database URI |
| `ATUIN_OPEN_REGISTRATION` | `false` | Allow new user registrations |
| `RUST_LOG` | `atuin_server=info` | Structured log verbosity |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["sh", "-c", "curl -fsS -o /dev/null http://127.0.0.1:${ATUIN_PORT:-8888}/healthz"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/atuin-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/atuin:latest

gh attestation verify oci://ghcr.io/dgcosenza/atuin:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/atuin-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/atuin-docker.git
cd atuin-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/atuin:local \
  .

./tests/smoke.sh dgcosenza/atuin:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/atuin-docker/blob/main/LICENSE) — copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application (Atuin Server):** `MIT` — see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/atuin-docker/blob/main/THIRD-PARTY-NOTICES.md) and [upstream license](https://github.com/atuinsh/atuin/blob/main/LICENSE).
