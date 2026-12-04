FROM ghcr.io/dockhippie/golang:1.27@sha256:9fc4a23f1aa3815ae2b36a45e0b3135373903a8d5fdf106cf63b5d91e32686c6 AS build

# renovate: datasource=github-tags depName=philpep/imago
ENV IMAGO_VERSION=1.9

RUN git clone -b ${IMAGO_VERSION} https://github.com/philpep/imago.git /srv/app/src && \
  cd /srv/app/src && \
  go mod tidy && CGO_ENABLED=0 go install

FROM ghcr.io/dockhippie/alpine:3.25@sha256:59493a3994c133c59d818660976172b2b66547140629137e4a930d5d62a5da27
ENTRYPOINT [""]

RUN apk update && \
  apk upgrade && \
  apk add make && \
  rm -rf /var/cache/apk/*

COPY --from=build /srv/app/bin/imago /usr/bin/
