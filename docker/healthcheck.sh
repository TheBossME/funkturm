#!/bin/sh
# Asks Funkturm at the address from its configuration.
at=$(sed -n '/^\[server\]/,/^\[[^s]/s/^ *listen *= *"\([^"]*\)".*/\1/p' /data/funkturm.toml | head -1)
at=$(printf '%s' "${at:-0.0.0.0:80}" | sed 's/^0\.0\.0\.0:/127.0.0.1:/; s/^\[::\]:/127.0.0.1:/')
exec wget -q -T 4 -O /dev/null "http://$at/health"
