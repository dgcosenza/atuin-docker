# Changelog

All notable changes to `dgcosenza/atuin` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [18.30.1] - 2027-01-02

### Automated Daily Build
- Verified components: Atuin Server `18.30.1`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (22 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:aa7ad5ddc6797bafdcc8bac77ff7c006967cc5340be1f4bc63b770e11c5ddd5a` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [18.30.1] - 2027-01-01

### Automated Daily Build
- Verified components: Atuin Server `18.30.1`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (22 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:28e8cd5fe83416e9672a295bd874792eb84984b2fc037623d7bfa7cac946edf6` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [18.30.1] - 2026-12-31

### Automated Daily Build
- Verified components: Atuin Server `18.30.1`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream changes:
  - *(clipboard)* Also send OSC 52 when copying in tmux ([#5129](https://github.com/atuinsh/atuin/issues/5129))
  - *(inspector)* Keep exit counts visible on short bars ([#4201](https://github.com/atuinsh/atuin/issues/4201))
  - *(nushell)* Redraw multi-line prompts in place after search ([#2979](https://github.com/atuinsh/atuin/issues/2979))
  - *(search)* Keep running commands out of --exclude-exit 0 ([#4054](https://github.com/atuinsh/atuin/issues/4054))
  - *(threads)* Replace a smolqlite database whose message metadata is damaged ([#5112](https://github.com/atuinsh/atuin/issues/5112))
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (22 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:118e1e7743a7f4ee5bd6742aa85a047ee853aafef3dfabb6b8b28e1047bcd614` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [18.30.0] - 2026-12-30

### Automated Daily Build
- Verified components: Atuin Server `18.30.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream changes:
  - After this version has opened your history, 18.29.0 can't open it anymore. If you might want to go back, first back up your Atuin data directory.
  - `%`, `_`, `*`, `?` and `[` match literally in fulltext and fuzzy search. For patterns, use a regex such as `r/^git (push|pull)/`.
  - `atuin search` rejects `--limit 0`, and negative values of `--limit` and `--offset`. To get every match, leave `--limit` out.
  - `[threads.resume]` templates now expand `~` and environment variables. If a template needs a literal `$`, as in `sh -c '... "$1"'`, put it in single quotes. A variable that isn'...
  - You can log in to Atuin Hub with an API token, for example on a server or in CI: `atuin login --token - < token.txt`, or set `ATUIN_API_TOKEN`. You still need your encryption ke...
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (21 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:38f0c945262d7489dbc53c8735232f816681a8dcdfbd55faa0967ffd811044aa` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [18.29.0] - 2026-12-29

### Automated Daily Build
- Verified components: Atuin Server `18.29.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (21 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:555129bdd56460ab06b1c998aff24c5012852b28b2917610c4476a95ff3e5741` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
## [18.29.0] - 2026-12-28

### Automated Daily Build
- Verified components: Atuin Server `18.29.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (21 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:9223e0d639456e2df7a69fdc2b664d5a4decebf63b09add9ae997167cf1b401b` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [18.29.0] - 2026-12-27

### Automated Daily Build
- Verified components: Atuin Server `18.29.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (21 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:53380aca2d4cee89bb03c93e67b4286dee90b7cf846dfb2bcd4948f2bce99211` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [18.29.0] - 2026-12-26

### Automated Daily Build
- Verified components: Atuin Server `18.29.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (21 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:42c2c305735c6accb5a3f3757e65d89e721767bf95db6aa9bce514aa1f0391af` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [18.29.0] - 2026-12-25

### Automated Daily Build
- Verified components: Atuin Server `18.29.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (21 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:1d6db5111a7c717b28d9a5bd73b00f7e4171b515a9892fc2da6a4cca111dd78b` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [18.29.0] - 2026-12-24

### Automated Daily Build
- Verified components: Atuin Server `18.29.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (21 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:5bdfada6131efe65581488a1795a1c7049fae9e86b90291037b1efa43215c5d7` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
## [18.29.0] - 2026-12-23

### Automated Daily Build
- Verified components: Atuin Server `18.29.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (21 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:ac3e6b676c792469f73722d26224b4e50103b35a7d1b2e3a7a6f6be31d4cb2fb` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
## [18.29.0] - 2026-12-22

### Automated Daily Build
- Verified components: Atuin Server `18.29.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (20 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:9ba2e75af80effc7360ff3dab0b98efc42816446dfeed6599c9a7a02bf663e51` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
## [18.29.0] - 2026-12-21

### Automated Daily Build
- Verified components: Atuin Server `18.29.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (18 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:cfb2b4f80c692813720c23f6ffa3e2a993dccb595f7fd4411666bd11c53617ca` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
## [18.29.0] - 2026-12-20

### Automated Daily Build
- Verified components: Atuin Server `18.29.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (18 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:a8fa3b7e681347672af375b7ae212541734ec256add3d177f50b9aaeb22d6e9c` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [18.29.0] - 2026-12-19

### Automated Daily Build
- Verified components: Atuin Server `18.29.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (18 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:eddeb7f870edc557e34913704ac8b97bf7d1f003145fcb5f7b928a549438edc1` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [18.29.0] - 2026-12-18

### Automated Daily Build
- Verified components: Atuin Server `18.29.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream changes:
  - *(common)* Retry opening database when locked by another connection ([#5006](https://github.com/atuinsh/atuin/issues/5006))
  - *(daemon)* Keep history available while the threads database migrates ([#5014](https://github.com/atuinsh/atuin/issues/5014))
  - *(history)* ANALYZE on rebuild ([#5012](https://github.com/atuinsh/atuin/issues/5012))
  - *(mcp)* Search threads selectively and bound transcript pages
  - *(mcp)* Recover from daemon version mismatches without dropping the session ([#4981](https://github.com/atuinsh/atuin/issues/4981))
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:1d9e97dddc824f84e16c181e73eadcb4c74604dbe2b2c5a89810a5d26b050451` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [18.28.0] - 2026-12-17

### Automated Daily Build
- Verified components: Atuin Server `18.28.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:1f8976b2dfbb1ab744ee1466e3af128a48cf207ba51f9a49933929eb4d44ecf8` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [18.28.0] - 2026-12-16

### Automated Daily Build
- Verified components: Atuin Server `18.28.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (14 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:a8898401c570949b2b328771fc3df8b242b281f91dc36e99196d33a09e5bc319` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
## [18.28.0] - 2026-12-14

### Automated Daily Build
- Verified components: Atuin Server `18.28.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (13 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:fe5299a0cd7df8b27dbdac79a7cddd25e717fd90b80e67b4a8bff9b6831eb8ac` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).