# syntax=docker/dockerfile:1.7

ARG GO_BASE=golang:1.27.5-trixie@sha256:0927a69e8e51ee2a7c8a9eebd81faf0dc9b363f3192a7e84f8c9b41635565f3c
ARG DEBIAN_BASE=debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG CADDY_VERSION=2.11.9

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/caddy-docker"

# ---- Stage 1: compile Caddy v2 from official source with current Go --------
FROM ${GO_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG CADDY_VERSION
ARG TARGETOS=linux
ARG TARGETARCH

WORKDIR /src

# hadolint ignore=DL3062
RUN set -eux; \
    git clone --depth 1 --branch "v${CADDY_VERSION}" https://github.com/caddyserver/caddy.git /src; \
    go get \
        golang.org/x/crypto@v0.62.0 \
        golang.org/x/net@v0.65.0 \
        golang.org/x/sys@v0.51.0 \
        github.com/klauspost/compress@v1.21.0 \
        go.opentelemetry.io/otel@v1.48.0 \
        go.opentelemetry.io/otel/log@v1.48.0 \
        go.opentelemetry.io/otel/metric@v1.48.0 \
        go.opentelemetry.io/otel/sdk@v1.48.0 \
        go.opentelemetry.io/otel/sdk/log@v1.48.0 \
        go.opentelemetry.io/otel/sdk/metric@v1.48.0 \
        go.opentelemetry.io/otel/trace@v1.48.0 \
        go.opentelemetry.io/otel/exporters/otlp/otlptrace@v1.48.0 \
        go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracegrpc@v1.48.0 \
        go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracehttp@v1.48.0 \
        go.opentelemetry.io/otel/exporters/otlp/otlpmetric/otlpmetricgrpc@v1.48.0 \
        go.opentelemetry.io/otel/exporters/otlp/otlpmetric/otlpmetrichttp@v1.48.0 \
        go.opentelemetry.io/otel/exporters/otlp/otlplog/otlploggrpc@v0.24.0 \
        go.opentelemetry.io/otel/exporters/otlp/otlplog/otlploghttp@v0.24.0; \
    go mod tidy; \
    CGO_ENABLED=0 GOOS="${TARGETOS}" GOARCH="${TARGETARCH}" \
        go build -trimpath -ldflags="-s -w" -o /out/caddy ./cmd/caddy; \
    install -d /opt/notices; \
    install -m 0644 LICENSE /opt/notices/LICENSE

# ---- Stage 2: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        tini \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*; \
    groupadd --gid 1000 caddy; \
    useradd --uid 1000 --gid 1000 --home-dir /data --no-create-home --shell /usr/sbin/nologin caddy; \
    install -d -o caddy -g caddy -m 0750 /config /data; \
    install -d -m 0755 /etc/caddy /srv

COPY --from=builder /out/caddy /usr/local/bin/caddy
COPY --from=builder /opt/notices/ /usr/share/doc/caddy-notices/
COPY Caddyfile /etc/caddy/Caddyfile

RUN /usr/local/bin/caddy version && /usr/local/bin/caddy validate --config /etc/caddy/Caddyfile

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG CADDY_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC \
    XDG_CONFIG_HOME=/config \
    XDG_DATA_HOME=/data

WORKDIR /srv
VOLUME ["/config", "/data"]
EXPOSE 80/tcp 443/tcp 443/udp 8080/tcp 2019/tcp

USER caddy

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD ["curl", "-fsS", "-o", "/dev/null", "http://127.0.0.1:2019/config/"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/caddy"]
CMD ["run", "--config", "/etc/caddy/Caddyfile", "--adapter", "caddyfile"]

LABEL org.opencontainers.image.title="Caddy v2 (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Caddy v2 reverse proxy and HTTP/3 web server compiled from official Go source on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/caddy" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${CADDY_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="Apache-2.0 AND MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.caddy.upstream_version="${CADDY_VERSION}"
