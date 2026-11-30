FROM node:24-bookworm-slim AS build

ARG LANJUT_VERSION
WORKDIR /src
ADD https://codeload.github.com/rimzzlabs/lanjut/tar.gz/refs/tags/${LANJUT_VERSION} /tmp/lanjut.tar.gz

# A release archive has no Git checkout for the upstream Lefthook prepare script.
RUN tar -xzf /tmp/lanjut.tar.gz --strip-components=1 \
    && rm /tmp/lanjut.tar.gz \
    && npm pkg delete scripts.prepare \
    && corepack enable \
    && pnpm --filter @lanjut/web... install --frozen-lockfile \
    && pnpm build

FROM nginx:stable-alpine

COPY config/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /src/apps/web/dist/ /usr/share/nginx/html/
