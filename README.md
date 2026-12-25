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

Build with podman (or docker) and push both tags:

```shell
podman build --format docker --build-arg BUILD_DATE=$(date -u +%Y-%m-%d) \
  -t docker.io/techcf/xmrig:v6.27.0 -t docker.io/techcf/xmrig:latest .
podman push docker.io/techcf/xmrig:v6.27.0
podman push docker.io/techcf/xmrig:latest
```

To update xmrig, change `XMRIG_VERSION` in the Dockerfile.
