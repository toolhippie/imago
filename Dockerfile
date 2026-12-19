FROM ghcr.io/dockhippie/golang:1.27@sha256:af75fcea54f4c71dc79f4095bc546acd1f03f47201453e28c979b77f622c8a45 AS build

# renovate: datasource=github-tags depName=philpep/imago
ENV IMAGO_VERSION=1.9

RUN git clone -b ${IMAGO_VERSION} https://github.com/philpep/imago.git /srv/app/src && \
  cd /srv/app/src && \
  go mod tidy && CGO_ENABLED=0 go install

FROM ghcr.io/dockhippie/alpine:3.25@sha256:e466a0b41f71fa1c8007a84cf8192dff1f138ff9bf2fd44cf8b23eea1acce38c
ENTRYPOINT [""]

RUN apk update && \
  apk upgrade && \
  apk add make && \
  rm -rf /var/cache/apk/*

COPY --from=build /srv/app/bin/imago /usr/bin/
