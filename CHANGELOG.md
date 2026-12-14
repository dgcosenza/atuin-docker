# Changelog

All notable changes to `dgcosenza/atuin` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [18.28.0] - 2026-12-14

### Automated Daily Build
- Verified components: Atuin Server `18.28.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (13 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/atuin@sha256:fe5299a0cd7df8b27dbdac79a7cddd25e717fd90b80e67b4a8bff9b6831eb8ac` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).