FROM git.zarantonello.dev/infra/ci-pnpm:v2026.12.09.1@sha256:2be635202c5a3f9d2e8d572617709debcfcf33e06c53f0c237c8435e2a0641bc

# Lines:
# 1. cups package build deps
# 2. chromium for puppeteer
RUN apk add --no-cache \
    cups-dev g++ clang-extra-tools meson \
    chromium

# renovate: datasource=npm depName=turbo versioning=npm
ENV TURBO_VERSION="2.11.14"

RUN --mount=type=cache,sharing=locked,target=/root/.npm \
    npm install -g "turbo@$TURBO_VERSION"
