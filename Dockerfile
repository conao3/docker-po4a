FROM debian:trixie-slim

LABEL org.opencontainers.image.source="https://github.com/conao3/docker-po4a"

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        liblocale-gettext-perl \
        libterm-readkey-perl \
        libtext-wrapi18n-perl \
        libunicode-linebreak-perl \
        po4a \
    && rm -rf /var/lib/apt/lists/*

ENV LANG=C.UTF-8
WORKDIR /work/po4a
ENTRYPOINT ["po4a"]
