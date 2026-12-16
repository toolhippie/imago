FROM ghcr.io/dockhippie/golang:1.27@sha256:11ae52bac314afb7f6cd45c9d109a6416fbf514994bedc4c5f3f7986f375232b AS build

# renovate: datasource=github-tags depName=philpep/imago
ENV IMAGO_VERSION=1.9

RUN git clone -b ${IMAGO_VERSION} https://github.com/philpep/imago.git /srv/app/src && \
  cd /srv/app/src && \
  go mod tidy && CGO_ENABLED=0 go install

FROM ghcr.io/dockhippie/alpine:3.25@sha256:78406472bb0912f70f3fb85fa8d86a61879a3865c09a75753e5fce86b5d7e298
ENTRYPOINT [""]

RUN apk update && \
  apk upgrade && \
  apk add make && \
  rm -rf /var/cache/apk/*

COPY --from=build /srv/app/bin/imago /usr/bin/
