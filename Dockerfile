FROM ghcr.io/dockhippie/golang:1.27@sha256:54b50c0abdfd4c48d19d2bfed8a3552108a5c5f03104e34da89b6a7faffa9fb5 AS build

# renovate: datasource=github-tags depName=philpep/imago
ENV IMAGO_VERSION=1.9

RUN git clone -b ${IMAGO_VERSION} https://github.com/philpep/imago.git /srv/app/src && \
  cd /srv/app/src && \
  go mod tidy && CGO_ENABLED=0 go install

FROM ghcr.io/dockhippie/alpine:3.23@sha256:e9d0c7f6eb2f0334307338c6c8f844953c83cdf096173a101ab3567850b25dc9
ENTRYPOINT [""]

RUN apk update && \
  apk upgrade && \
  apk add make && \
  rm -rf /var/cache/apk/*

COPY --from=build /srv/app/bin/imago /usr/bin/
