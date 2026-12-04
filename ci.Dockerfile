FROM git.zarantonello.dev/infra/ci-pnpm:v2026.12.03.1@sha256:d4f96f9236eb773608a803795f0740f8c99cfa419b2616d2f4f056c9965c251a

# Lines:
# 1. cups package build deps
# 2. chromium for puppeteer
RUN apk add --no-cache \
    cups-dev g++ clang-extra-tools meson \
    chromium

# renovate: datasource=npm depName=turbo versioning=npm
ENV TURBO_VERSION="2.11.13"

RUN --mount=type=cache,sharing=locked,target=/root/.npm \
    npm install -g "turbo@$TURBO_VERSION"
