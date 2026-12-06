FROM git.zarantonello.dev/infra/ci-pnpm:v2026.12.05.2@sha256:f2132750fde73af692e246e7076ea448ed7c573cfb8973ae9e8d20e7afb8778e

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
