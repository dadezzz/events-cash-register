FROM git.zarantonello.dev/infra/ci-pnpm:v2026.12.10.1@sha256:0eeffaa4a9ea243e9793201407951eebb12a5b51e69c95a452d5ae5de3f53554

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
