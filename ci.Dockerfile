FROM git.zarantonello.dev/infra/ci-pnpm:v2026.12.01.1@sha256:3adad63c22019b498675ea3e57aa690f69fdccd10d3e397a5677352199d20aac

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
