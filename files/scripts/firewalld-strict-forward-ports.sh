#!/usr/bin/env bash
# Stop Docker-published ports (-p) from bypassing firewalld zone rules.
# Published ports must then be opened explicitly, e.g.
#   firewall-cmd --permanent --zone=<zone> --add-forward-port=...
set -euo pipefail

conf=/etc/firewalld/firewalld.conf
if grep -qE '^#?\s*StrictForwardPorts=' "${conf}"; then
    sed -i -E 's/^#?\s*StrictForwardPorts=.*/StrictForwardPorts=yes/' "${conf}"
else
    printf '\nStrictForwardPorts=yes\n' >> "${conf}"
fi
grep -q '^StrictForwardPorts=yes$' "${conf}"
