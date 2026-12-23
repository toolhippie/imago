FROM ghcr.io/dockhippie/golang:1.27@sha256:c4be4f419a59a0bd92c57f637791b22375a8bb11904b7652de72282c961a4c7b AS build

# renovate: datasource=github-tags depName=philpep/imago
ENV IMAGO_VERSION=1.9

RUN git clone -b ${IMAGO_VERSION} https://github.com/philpep/imago.git /srv/app/src && \
  cd /srv/app/src && \
  go mod tidy && CGO_ENABLED=0 go install

FROM ghcr.io/dockhippie/alpine:3.25@sha256:323d52fce6f107bf083e41451aa7d50b7230886345141da3110e5529992a6397
ENTRYPOINT [""]

RUN apk update && \
  apk upgrade && \
  apk add make && \
  rm -rf /var/cache/apk/*

COPY --from=build /srv/app/bin/imago /usr/bin/
