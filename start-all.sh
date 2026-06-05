#!/usr/bin/env bash
# DriveSuite — start everything with one command
set -euo pipefail
cd "$(dirname "$0")"

echo "==> Starting media stack..."
cd infra && docker compose up -d 2>&1 | tail -3

echo "==> Connecting Tailscale..."
sudo tailscale up --accept-routes 2>/dev/null || true
sleep 3
sudo tailscale serve --bg http://localhost:80 2>/dev/null || true

echo "==> Starting bot..."
cd ../bridge
pm2 delete drivesuite-telegram 2>/dev/null || true
pm2 start server.js \
  --name drivesuite-telegram \
  --restart-delay 5000 \
  --max-restarts 20 \
  --merge-logs
pm2 save

echo ""
echo "✅ DriveSuite is running!"
echo ""
echo "  Bot:      t.me/Drive_Suite_Bot"
echo "  Jellyfin: http://jellyfin.sarveshk.dev"
echo "  Files:    http://files.sarveshk.dev/downloads"
echo "  Books:    http://jellyfin.sarveshk.dev:8083"
echo "  Prowlarr: http://10.0.0.8:9696"
echo ""
echo "  Status:   ./start.sh status"
echo "  Stop:     ./start.sh stop"
echo "  Logs:     pm2 logs drivesuite-telegram"
