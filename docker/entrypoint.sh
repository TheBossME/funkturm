#!/bin/sh
# Start of the container: create the configuration once, then run Funkturm.
# "docker run … funkturm check-config" and the like: any other command is passed on.
set -eu
CONF=/data/funkturm.toml

if [ $# -gt 0 ]; then
  case "$1" in
    funkturm|ffmpeg|sh|/*) exec "$@" ;;
    *) exec funkturm "$@" ;;
  esac
fi

if [ ! -w /data ]; then
  echo "Funkturm: /data is not writable. Use a named volume (funkturm-data:/data), or give your folder to user 10001: chown -R 10001:10001 <folder>" >&2
  exit 1
fi
valid() { case "$2" in *[!A-Za-z0-9.:_-]*) echo "Funkturm: $1 has characters that are not allowed: $2" >&2; exit 1 ;; esac; }
valid FUNKTURM_PORT "${FUNKTURM_PORT:-}"
valid FUNKTURM_HOST "${FUNKTURM_HOST:-}"
valid FUNKTURM_DNS_IP "${FUNKTURM_DNS_IP:-}"
valid FUNKTURM_DNS_UPSTREAM "${FUNKTURM_DNS_UPSTREAM:-}"

if [ ! -e "$CONF" ]; then
  token=$(od -An -N8 -tx1 /dev/urandom | tr -d ' \n')
  umask 027
  sed -e "s/^token = \"0123456789abcdef\"/token = \"$token\"/" \
      -e 's#/var/lib/funkturm/#/data/#; s#/var/cache/funkturm/#/data/#' \
      -e "s/^listen = \"0\.0\.0\.0:80\"/listen = \"0.0.0.0:${FUNKTURM_PORT:-80}\"/" \
      /usr/share/funkturm/funkturm.example.toml > "$CONF.new"
  mv "$CONF.new" "$CONF"
  echo "Funkturm: new configuration created: $CONF"
fi
# Only added while the file has no entry of its own; what you wrote there stays.
if [ -n "${FUNKTURM_HOST:-}" ] && ! grep -q '^ *public_host' "$CONF"; then
  sed "s/^\[server\].*/&\npublic_host = \"$FUNKTURM_HOST\"/" "$CONF" > "$CONF.new" && mv "$CONF.new" "$CONF"
fi
if [ -n "${FUNKTURM_DNS_IP:-}" ] && ! grep -q '^\[dns\]' "$CONF"; then
  if [ -z "${FUNKTURM_DNS_UPSTREAM:-}" ]; then
    echo "Funkturm: FUNKTURM_DNS_IP also needs FUNKTURM_DNS_UPSTREAM (the address of your router)" >&2
    exit 1
  fi
  cat >> "$CONF" <<EOF

[dns]
listen = "$FUNKTURM_DNS_IP:53"
intercept = ["*.vtuner.com", "*.radiosetup.com", "*.my-noxon.net", "*.noxonserver.eu", "*.radiomarantz.com", "*.radiodenon.com", "*.wifiradiofrontier.com"]
upstream = ["$FUNKTURM_DNS_UPSTREAM"]
EOF
fi
exec funkturm serve -c "$CONF"
