#!/usr/bin/env bash
# Check Tailscale every 5 minutes, reconnect if needed
if ! tailscale status 2>/dev/null | grep -q "offline"; then
  exit 0  # all good
fi
# Offline detected — reconnect
sudo tailscale up --accept-routes 2>/dev/null
sudo tailscale serve --bg http://localhost:80 2>/dev/null
echo "[$(date)] Tailscale reconnected" >> /tmp/tailscale-watchdog.log
