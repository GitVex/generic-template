#!/usr/bin/env bash
# Serve the dev-server port band on this machine's tailnet address over HTTPS.
# `--bg` makes the config persist in tailscaled across reboots until `off`.
set -euo pipefail
PORTS=${PORTS:-$(seq 3000 3009)}
case "${1:-}" in
  on)  for p in $PORTS; do tailscale serve --bg --https="$p" "http://localhost:$p"; done ;;
  off) for p in $PORTS; do tailscale serve --https="$p" off || true; done ;;
  *)   echo "usage: $0 on|off" >&2; exit 1 ;;
esac
tailscale serve status
