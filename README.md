# Caddy for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/caddy-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/caddy-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/caddy-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/caddy-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/caddy-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/caddy-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/caddy-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/caddy-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/caddy-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/caddy-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/caddy-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/caddy-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18138/badge)](https://www.bestpractices.dev/projects/18138)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcaddy%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/caddy-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcaddy%2Fsupply-chain.json)](https://github.com/dgcosenza/caddy-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcaddy%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/caddy-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/caddy-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/caddy-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/caddy-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/caddy-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/caddy-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/caddy-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/caddy-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/caddy-docker?label=version&logo=github)](https://github.com/dgcosenza/caddy-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/caddy-docker?label=released&logo=github)](https://github.com/dgcosenza/caddy-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/caddy-docker?logo=github)](https://github.com/dgcosenza/caddy-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/caddy?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/caddy)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/caddy/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/caddy)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/caddy-docker/pkgs/container/caddy)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/caddy-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-Apache--2.0-green?logo=opensourceinitiative&logoColor=white)](https://github.com/caddyserver/caddy/blob/master/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/caddy-docker?logo=github)](https://github.com/dgcosenza/caddy-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Web & Reverse Proxy):** Fast web server and reverse proxy with automatic Let's Encrypt HTTPS certificates, HTTP/3 support, and concise Caddyfile configuration.

A source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [Caddy v2](https://caddyserver.com/) - modern web server and automatic HTTPS / HTTP/3 reverse proxy compiled from official Go source. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/caddy`](https://hub.docker.com/r/dgcosenza/caddy)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/caddy`](https://github.com/dgcosenza/caddy-docker/pkgs/container/caddy) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/caddy`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/caddy-docker`](https://github.com/dgcosenza/caddy-docker)
- **Upstream Application:** [`caddyserver/caddy`](https://caddyserver.com/) (`Apache-2.0`)

---

## Overview

`dgcosenza/caddy` compiles official tagged releases of Caddy v2 with the latest patched Go toolchain for `linux/amd64` and `linux/arm64`:

- **Rootless & read-only rootfs ready:** Runs as `USER caddy` (`1000:1000`) under `tini`, verified with `--read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **HTTP/3 (QUIC) & automatic TLS:** Full ACME / automatic HTTPS support when binding ports `80`/`443` with `NET_BIND_SERVICE`.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Caddy | `2.11.9` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 57.5 MB, arm64: 56.1 MB` |
| Last verified build (UTC) | `2027-01-01` |
| Published multi-arch digest | `dgcosenza/caddy@sha256:10c14ae986c0989d13ef4cea986d96d8f4b1bb196afefb307bcb65c0150c48b0` |
| GHCR mirror | `ghcr.io/dgcosenza/caddy@sha256:10c14ae986c0989d13ef4cea986d96d8f4b1bb196afefb307bcb65c0150c48b0` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/caddy@sha256:10c14ae986c0989d13ef4cea986d96d8f4b1bb196afefb307bcb65c0150c48b0` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (23 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-116587`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-12064`, `CVE-2026-137717`, `CVE-2026-144713`, `CVE-2026-144715` (+13 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/caddy`), **GHCR** (`ghcr.io/dgcosenza/caddy`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/caddy`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/caddy-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `2.11.9-20261214`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `2.11.9`) | Moving | Latest Debian 13 rebuild of that Caddy release. |
| `2` | Moving | Latest verified Caddy v2 build. |
| `latest` | Moving | Latest verified Caddy build. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/caddy:2.11.9@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/caddy:2.11.9@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/caddy:2.11.9@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (`/healthz` + admin API under `--read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (`/healthz` + admin API under `--read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

```bash
docker run -d --name caddy \
  --restart unless-stopped \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  -v caddy_data:/data \
  -v caddy_config:/config \
  -p 8080:8080 \
  dgcosenza/caddy:latest
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/caddy-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration.

---

## Configuration

### Ports & Volumes

| Resource | Details | Purpose |
| --- | --- | --- |
| `8080/tcp` | Default unprivileged HTTP | Default sample listener & `/healthz` |
| `80/tcp`, `443/tcp`, `443/udp` | HTTP / HTTPS / HTTP/3 | Production listeners (pass `--cap-add NET_BIND_SERVICE` when binding < 1024) |
| `/etc/caddy/Caddyfile` | Read-only mount | Custom Caddy configuration |
| `/data` | Owner `caddy:caddy` (`1000:1000`) | TLS certificates & ACME storage (`XDG_DATA_HOME`) |
| `/config` | Owner `caddy:caddy` (`1000:1000`) | Autosaved JSON config (`XDG_CONFIG_HOME`) |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD ["curl", "-fsS", "-o", "/dev/null", "http://127.0.0.1:2019/config/"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/caddy-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/caddy:latest

gh attestation verify oci://ghcr.io/dgcosenza/caddy:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/caddy-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/caddy-docker.git
cd caddy-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/caddy:local \
  .

./tests/smoke.sh dgcosenza/caddy:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/caddy-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application (Caddy):** `Apache-2.0` - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/caddy-docker/blob/main/THIRD-PARTY-NOTICES.md) and [upstream license](https://github.com/caddyserver/caddy/blob/master/LICENSE).
