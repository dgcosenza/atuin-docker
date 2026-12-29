# syntax=docker/dockerfile:1.7

ARG RUST_BASE=rust:1.100.1-slim-trixie@sha256:391b75c3f92c9be38199a8c5b93a4e05394f1b33e288aac99f327706f918a578
ARG DEBIAN_BASE=debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG ATUIN_VERSION=18.28.0

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/atuin-docker"

# ---- Stage 1: compile official Atuin Server from Rust source ---------------
FROM ${RUST_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG TARGETARCH
ARG ATUIN_VERSION
ARG DEBIAN_FRONTEND=noninteractive

WORKDIR /src

RUN set -eux; \
    expected_arch="${TARGETARCH:-}"; \
    case "${expected_arch}" in \
        386) expected_arch="i386" ;; \
        arm) expected_arch="armhf" ;; \
    esac; \
    actual_arch="$(dpkg --print-architecture)"; \
    if [ -n "${expected_arch}" ] && [ "${actual_arch}" != "${expected_arch}" ]; then \
        echo "ERROR: stage architecture ${actual_arch} does not match TARGETARCH=${TARGETARCH:-}" >&2; \
        exit 1; \
    fi; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        git \
        libssl-dev \
        pkg-config; \
    rm -rf /var/lib/apt/lists/*; \
    git clone --depth 1 --branch "v${ATUIN_VERSION}" https://github.com/atuinsh/atuin.git /src; \
    cargo build --release --bin atuin-server; \
    install -d /out /opt/notices; \
    install -m 0755 target/release/atuin-server /out/atuin-server; \
    strip /out/atuin-server; \
    install -m 0644 LICENSE /opt/notices/LICENSE

# ---- Stage 2: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG TARGETARCH
ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    expected_arch="${TARGETARCH:-}"; \
    case "${expected_arch}" in \
        386) expected_arch="i386" ;; \
        arm) expected_arch="armhf" ;; \
    esac; \
    actual_arch="$(dpkg --print-architecture)"; \
    if [ -n "${expected_arch}" ] && [ "${actual_arch}" != "${expected_arch}" ]; then \
        echo "ERROR: stage architecture ${actual_arch} does not match TARGETARCH=${TARGETARCH:-}" >&2; \
        exit 1; \
    fi; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        libssl3t64 \
        tini \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*; \
    groupadd --gid 1000 atuin; \
    useradd --uid 1000 --gid 1000 --home-dir /config --create-home --shell /usr/sbin/nologin atuin

COPY --from=builder /out/atuin-server /usr/local/bin/atuin-server
COPY --from=builder /opt/notices/ /usr/share/doc/atuin-notices/

RUN set -eux; \
    if ldd /usr/local/bin/atuin-server | grep 'not found'; then exit 1; fi; \
    /usr/local/bin/atuin-server --version

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG ATUIN_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC \
    RUST_LOG=atuin_server=info \
    ATUIN_HOST=0.0.0.0 \
    ATUIN_PORT=8888 \
    ATUIN_CONFIG_DIR=/config

WORKDIR /config
VOLUME ["/config"]
EXPOSE 8888/tcp

USER atuin

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["sh", "-c", "curl -fsS -o /dev/null http://127.0.0.1:${ATUIN_PORT:-8888}/healthz"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/atuin-server"]
CMD ["start"]

LABEL org.opencontainers.image.title="Atuin Server (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Atuin shell history sync server compiled from Rust source on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/atuin" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${ATUIN_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.atuin.upstream_version="${ATUIN_VERSION}"
