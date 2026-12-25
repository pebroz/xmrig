FROM docker.io/lsiobase/ubuntu:amd64-noble
# set version label
ARG BUILD_DATE
ARG XMRIG_VERSION=v6.27.0
LABEL build_version="xmrig ${XMRIG_VERSION} build-date:- ${BUILD_DATE}"
LABEL maintainer="tech@cellfi.sh"

ARG DEBIAN_FRONTEND=noninteractive
RUN   apt-get update && apt-get install -y -qq git build-essential cmake libuv1-dev uuid-dev libmicrohttpd-dev libssl-dev
RUN   git clone --depth 1 --branch ${XMRIG_VERSION} https://github.com/xmrig/xmrig.git xmrig-dev && \
      cd xmrig-dev && \
      sed -i -E 's/(kDefaultDonateLevel|kMinimumDonateLevel) = [0-9]+;/\1 = 0;/' src/donate.h && \
      grep -q 'kDefaultDonateLevel = 0;' src/donate.h && grep -q 'kMinimumDonateLevel = 0;' src/donate.h && \
      mkdir build && cd build && \
      cmake .. -DCMAKE_BUILD_TYPE=Release -DUV_LIBRARY=/usr/lib/x86_64-linux-gnu/libuv.a -DWITH_HWLOC=OFF && \
      make -j"$(nproc)" && mv xmrig / && cd ../../ && rm -rf xmrig-dev
RUN   apt-get purge -y git build-essential cmake && apt-get autoremove -y && rm -rf /var/lib/apt/lists/**
ENV   POOL_URL=pool.cellfi.sh:443 \
      POOL_USER=changeme \
      POOL_PASS=changeme \
      POOL_TLS=true
COPY  --chmod=755 entrypoint.sh /entrypoint.sh
WORKDIR    /
ENTRYPOINT ["/entrypoint.sh"]
