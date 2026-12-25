#!/bin/sh
# Starts xmrig with dev donation off and the pool taken from environment variables.
#   POOL_URL   host:port              (default pool.cellfi.sh:443)
#   POOL_USER  login / wallet         (default changeme)
#   POOL_PASS  password               (default changeme)
#   POOL_TLS   true/false             (default true)
# Any extra arguments (e.g. Unraid "Post Arguments") are passed to xmrig after these.
# If the arguments already define a pool (-o/--url) or a config file (-c/--config),
# the variables are ignored so xmrig doesn't end up with two pools.
set -eu

for arg in "$@"; do
  case "$arg" in
    -o|-o*|--url|--url=*|-c|-c*|--config|--config=*)
      exec /xmrig --donate-level=0 "$@"
      ;;
  esac
done

set -- -o "${POOL_URL:-pool.cellfi.sh:443}" -u "${POOL_USER:-changeme}" -p "${POOL_PASS:-changeme}" "$@"

case "${POOL_TLS:-true}" in
  true|TRUE|True|1|yes|on) set -- --tls "$@" ;;
esac

exec /xmrig --donate-level=0 "$@"
