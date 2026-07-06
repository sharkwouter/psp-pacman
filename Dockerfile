FROM alpine:latest

ENV PSPDEV /usr/local/pspdev
ENV PATH $PATH:${PSPDEV}/bin

RUN apk add --no-cache wget wget build-base bash meson ninja-build pkgconfig libarchive-tools libarchive-dev openssl-dev gpgme-dev curl-dev git curl
COPY . /src
RUN cd /src && ./build-and-install.sh


FROM alpine:latest

ENV PSPDEV /usr/local/pspdev
ENV PATH $PATH:${PSPDEV}/bin

COPY --from=0 ${PSPDEV} ${PSPDEV}

RUN apk add --no-cache bash libarchive gpgme libcurl git libarchive-tools binutils && psp-pacman --version
CMD ["/bin/bash"]
