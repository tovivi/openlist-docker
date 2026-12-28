#!/bin/sh
# Start OpenList through the upstream entrypoint.
# When CF_TUNNEL_TOKEN is set, also keep a Cloudflare Tunnel connector running
# in the background so the app is reachable through the tunnel hostname.
if [ -n "${CF_TUNNEL_TOKEN:-}" ]; then
  (
    while true; do
      cloudflared tunnel --no-autoupdate run --token "$CF_TUNNEL_TOKEN"
      echo "[start] cloudflared exited, restarting in 5s" >&2
      sleep 5
    done
  ) &
fi

exec /entrypoint.sh "$@"
