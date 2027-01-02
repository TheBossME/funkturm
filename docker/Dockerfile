# syntax=docker/dockerfile:1
# Funkturm as a small container: Alpine, the Funkturm program and an audio-only ffmpeg.
#
# The program itself is not compiled here. Put it next to this file first, from the
# archives of the release:
#   bin/amd64/funkturm   funkturm-…-x86_64-unknown-linux-musl.tar.gz
#   bin/arm64/funkturm   funkturm-…-aarch64-unknown-linux-musl.tar.gz
#   bin/armv7/funkturm   funkturm-…-armv7-unknown-linux-musleabihf.tar.gz
# plus LICENSE, THIRD-PARTY-LICENSES.txt and funkturm.example.toml from one of them. Then:
#   docker build --build-arg VERSION=1.0.82 -t ghcr.io/thebossme/funkturm:1.0.82 .

ARG ALPINE=3.25

FROM --platform=$BUILDPLATFORM tonistiigi/xx:latest AS xx

# ---- ffmpeg: sound only, one static file (LGPL 3: no GPL and no non-free parts) ----
# webvtt, h264 and hevc are only there so that HLS streams with subtitles or a picture open;
# Funkturm still takes nothing but the sound.
FROM --platform=$BUILDPLATFORM alpine:${ALPINE} AS ffmpeg
COPY --from=xx / /
RUN apk add --no-cache gcc musl-dev clang lld llvm make nasm pkgconf curl xz perl file
ARG FFMPEG_VERSION=9.1
ARG FFMPEG_SHA256=1a4d394ae63d190a526cd052eb4415c156b5c5e2df37efab41a7de0b8fde2433
ARG LAME_VERSION=3.100
ARG LAME_SHA256=ddfe36cab873794038ae2c1210557ad34857a4b6bdc515785d1da9e175b1da1e
WORKDIR /src
RUN curl -fsSL "https://ffmpeg.org/releases/ffmpeg-${FFMPEG_VERSION}.tar.xz" -o ffmpeg.tar.xz \
 && curl -fsSL "https://downloads.sourceforge.net/project/lame/lame/${LAME_VERSION}/lame-${LAME_VERSION}.tar.gz" -o lame.tar.gz \
 && printf '%s  ffmpeg.tar.xz\n%s  lame.tar.gz\n' "$FFMPEG_SHA256" "$LAME_SHA256" | sha256sum -c - \
 && mkdir ffmpeg lame \
 && tar xf ffmpeg.tar.xz -C ffmpeg --strip-components=1 \
 && tar xf lame.tar.gz -C lame --strip-components=1
ARG TARGETPLATFORM
RUN xx-apk add --no-cache musl-dev gcc linux-headers openssl-dev openssl-libs-static zlib-dev zlib-static
RUN cd lame \
 && cp "$(find /usr/share -name config.sub | head -1 || true)" . 2>/dev/null || true; \
    cd /src/lame \
 && sed -i '/lame_init_old/d' include/libmp3lame.sym \
 && CC=xx-clang AR=llvm-ar RANLIB=llvm-ranlib CFLAGS="-O2 -Wno-implicit-function-declaration" \
    ./configure --host="$(xx-info march)-linux-gnu" --prefix=/opt/lame --disable-shared --enable-static \
      --disable-frontend --disable-decoder --disable-gtktest >/dev/null \
 && make -j"$(nproc)" >/dev/null && make install >/dev/null
RUN cd ffmpeg && SYSROOT="$(xx-info sysroot)" \
 && PKG_CONFIG_LIBDIR="${SYSROOT}usr/lib/pkgconfig" PKG_CONFIG_SYSROOT_DIR="${SYSROOT%/}" \
    ./configure --cc=xx-clang --host-cc=clang --ar=llvm-ar --ranlib=llvm-ranlib --nm=llvm-nm \
      --strip=llvm-strip --pkg-config=pkgconf --pkg-config-flags=--static \
      --enable-cross-compile --target-os=linux --arch="$(xx-info march)" \
      --extra-cflags="-I/opt/lame/include" \
      --extra-ldflags="-L/opt/lame/lib -static -Wl,-z,stack-size=2097152" \
      --enable-version3 --enable-small --disable-debug --disable-doc --disable-autodetect \
      --disable-everything --disable-ffplay --disable-ffprobe --disable-avdevice \
      --disable-swscale --enable-network --enable-openssl --enable-zlib --enable-libmp3lame \
      --enable-protocol=pipe,file,http,https,tcp,tls,crypto,mmsh \
      --enable-demuxer=aac,ac3,eac3,aiff,ape,asf,caf,concat,dsf,dts,dtshd,flac,flv,hls,iff,latm,loas,matroska,mov,mp3,mpegps,mpegts,ogg,pcm_s16le,wav,w64,webvtt,wv \
      --enable-parser=aac,aac_latm,ac3,dca,flac,h264,hevc,mpegaudio,opus,vorbis \
      --enable-bsf=aac_adtstoasc,extract_extradata \
      --enable-decoder=aac,aac_latm,ac3,eac3,alac,ape,dca,dsd_lsbf,dsd_lsbf_planar,dsd_msbf,dsd_msbf_planar,flac,h264,hevc,mp1float,mp2float,mp3float,mp3adufloat,mp3on4float,opus,vorbis,wavpack,wmalossless,wmapro,wmav1,wmav2,wmavoice,pcm_alaw,pcm_mulaw,pcm_f32le,pcm_f32be,pcm_f64le,pcm_s8,pcm_u8,pcm_s16le,pcm_s16be,pcm_s24le,pcm_s24be,pcm_s32le,pcm_s32be \
      --enable-encoder=libmp3lame,aac,flac,pcm_s16le \
      --enable-muxer=mp3,adts,flac,wav \
      --enable-filter=aformat,anull,aresample,atrim,dynaudnorm,volume \
    || { tail -n 30 ffbuild/config.log; exit 1; }; \
    make -j"$(nproc)" ffmpeg >/dev/null && llvm-strip ffmpeg \
 && xx-verify --static ffmpeg \
 && mkdir -p /out/licenses/ffmpeg /out/licenses/lame \
 && install -m755 ffmpeg /out/ffmpeg \
 && cp COPYING.LGPLv3 COPYING.LGPLv2.1 LICENSE.md /out/licenses/ffmpeg/ \
 && cp ../lame/COPYING ../lame/LICENSE /out/licenses/lame/ \
 && printf 'ffmpeg %s  https://ffmpeg.org/releases/ffmpeg-%s.tar.xz\nLAME %s  https://lame.sourceforge.io\nOpenSSL, zlib and musl from Alpine Linux, linked statically  https://pkgs.alpinelinux.org\n\nHow ffmpeg was built (no source changes; see Dockerfile for the complete recipe):\n' \
      "$FFMPEG_VERSION" "$FFMPEG_VERSION" "$LAME_VERSION" > /out/licenses/SOURCES.txt \
 && sed -n 's/^# *\(.*configure .*\)/\1/p' ffbuild/config.log | head -1 >> /out/licenses/SOURCES.txt

# ---- Funkturm: allow ports below 1024 without root rights ----
FROM --platform=$BUILDPLATFORM alpine:${ALPINE} AS files
RUN apk add --no-cache libcap-setcap
ARG TARGETARCH
ARG TARGETVARIANT
COPY bin/${TARGETARCH}${TARGETVARIANT}/funkturm /out/usr/bin/funkturm
COPY entrypoint.sh /out/usr/local/bin/funkturm-start
COPY healthcheck.sh /out/usr/local/bin/funkturm-health
COPY funkturm.example.toml /out/usr/share/funkturm/
COPY LICENSE THIRD-PARTY-LICENSES.txt /out/usr/share/licenses/funkturm/
COPY --from=ffmpeg /out/ffmpeg /out/usr/bin/ffmpeg
COPY --from=ffmpeg /out/licenses/ /out/usr/share/licenses/
RUN chmod 755 /out/usr/bin/* /out/usr/local/bin/* \
 && setcap cap_net_bind_service=+ep /out/usr/bin/funkturm \
 && mkdir /out/data && chown 10001:10001 /out/data && chmod 750 /out/data

FROM alpine:${ALPINE}
ARG VERSION=dev
LABEL org.opencontainers.image.title="Funkturm" \
      org.opencontainers.image.source="https://github.com/TheBossME/funkturm" \
      org.opencontainers.image.description="Internet radio for AV receivers and network radios whose vTuner service was switched off" \
      org.opencontainers.image.version="${VERSION}" \
      org.opencontainers.image.url="https://github.com/TheBossME/funkturm" \
      org.opencontainers.image.documentation="https://github.com/TheBossME/funkturm/blob/main/DOCKER.md" \
      org.opencontainers.image.licenses="LicenseRef-Funkturm-Freeware AND LGPL-3.0-or-later"
COPY --from=files /out/ /
USER 10001:10001
WORKDIR /data
VOLUME /data
EXPOSE 80/tcp 53/tcp 53/udp
ENV RUST_LOG=info NO_COLOR=1
STOPSIGNAL SIGTERM
HEALTHCHECK --interval=60s --timeout=5s --start-period=20s --start-interval=2s CMD ["funkturm-health"]
ENTRYPOINT ["funkturm-start"]
