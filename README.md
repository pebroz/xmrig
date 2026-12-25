# xmrig

warm for winter with secret internet money

Version v6.27.0, built with dev donation disabled (donate level 0).

## Usage

Docker Hub image: `techcf/xmrig` (tags `latest` and the xmrig version, e.g. `v6.27.0`).

By default it mines to `pool.cellfi.sh:443` over TLS, with user and password `changeme`. Set these container variables to override that (on Unraid: "Add another Path, Port, Variable…" → Variable):

| Variable    | Default              | Meaning                          |
|-------------|----------------------|----------------------------------|
| `POOL_URL`  | `pool.cellfi.sh:443` | Pool `host:port`                 |
| `POOL_USER` | `changeme`           | Login / wallet / worker name     |
| `POOL_PASS` | `changeme`           | Pool password                    |
| `POOL_TLS`  | `true`               | `false` to connect without TLS   |

```shell
docker run --restart unless-stopped -d --privileged \
  -e POOL_USER=your-user -e POOL_PASS=your-pass techcf/xmrig
```

Any other arguments (Unraid "Post Arguments") are passed on to xmrig, e.g. `--threads=8`. If those arguments set a pool (`-o`/`--url`) or a config file (`-c`/`--config`), the `POOL_*` variables are ignored.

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
