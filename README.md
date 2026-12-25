# xmrig

warm for winter with secret internet money

Version v6.27.0, built with dev donation disabled (donate level 0).

## Usage

Docker Hub image: `techcf/xmrig` (tags `latest` and the xmrig version, e.g. `v6.27.0`).

```shell
docker run --restart unless-stopped -d --privileged techcf/xmrig -o pool.xxx:5555 --tls -u your-wallet-address -p x
```

Run it with `--privileged` (on Unraid, turn on "Privileged" under advanced settings). Without it, xmrig can't apply the MSR mod or set up huge pages, and the hashrate will be lower.

## Build notes

The image is x86-64 only: the base image is `amd64-noble` and the Dockerfile links against the x86_64 libuv path. Always build for `linux/amd64`. To update xmrig, change `XMRIG_VERSION` in the Dockerfile and use the new version as the tag below.

### Linux (podman)

```shell
podman build --format docker --build-arg BUILD_DATE=$(date -u +%Y-%m-%d) \
  -t docker.io/techcf/xmrig:v6.27.0 -t docker.io/techcf/xmrig:latest .
podman push docker.io/techcf/xmrig:v6.27.0
podman push docker.io/techcf/xmrig:latest
```

### macOS on Apple Silicon (colima + buildx)

Builds for x86-64 under emulation, so it's slower than a native build.

```shell
colima start
docker-buildx build --platform linux/amd64 --build-arg BUILD_DATE=$(date -u +%Y-%m-%d) \
  -t techcf/xmrig:v6.27.0 -t techcf/xmrig:latest . --push
```
