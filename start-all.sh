#!/usr/bin/env bash
# DriveSuite — start everything with one command
set -euo pipefail
cd "$(dirname "$0")"

echo "==> Loading environment..."
set -a
if [ -f .env ]; then
  source .env
else
  echo "    No .env found. Copy .env.example to .env and fill in values."
  exit 1
fi
set +a

# ─── Generate MCP config ─────────────────────────────────────
echo "==> Generating MCP server config..."
cat > mcp-config.yaml << MCPEOF
services:
  sonarr:
    url: http://sonarr:8989
    api_key: ${SONARR_API_KEY:-}
  radarr:
    url: http://radarr:7878
    api_key: ${RADARR_API_KEY:-}
  prowlarr:
    url: http://prowlarr:9696
    api_key: ${PROWLARR_API_KEY:-}
  jellyfin:
    url: http://jellyfin:8096
    api_key: ${JELLYFIN_API_KEY:-}
  qbittorrent:
    url: http://vpn:8080
    username: ${QBITTORRENT_USERNAME:-admin}
    password: ${QBITTORRENT_PASSWORD:-adminadmin}
  tmdb:
    api_key: ${TMDB_API_KEY:-}
  mal:
    client_id: ${MAL_CLIENT_ID:-}
    access_token: ${MAL_ACCESS_TOKEN:-}
  searxng:
    url: http://searxng:8080
MCPEOF
chmod 600 mcp-config.yaml

# ─── Start Docker services ───────────────────────────────────
echo "==> Starting media stack + MCP servers..."
docker compose up -d 2>&1 | tail -5

# ─── Tailscale ───────────────────────────────────────────────
echo "==> Connecting Tailscale..."
sudo tailscale up --accept-routes 2>/dev/null || true
sleep 3
sudo tailscale serve --bg http://localhost:80 2>/dev/null || true

# ─── Start agent ─────────────────────────────────────────────
echo "==> Starting agent..."
mkdir -p logs
pm2 delete drivesuite-agent 2>/dev/null || true
pm2 start pm2.config.cjs --only drivesuite-agent
pm2 save

echo ""
echo "✅ DriveSuite is running!"
echo ""
echo "  Agent:    PM2 process (drivesuite-agent)"
echo "  Bot:      t.me/Drive_Suite_Bot"
echo "  Jellyfin: http://jellyfin.sarveshk.dev"
echo "  Files:    http://files.sarveshk.dev/downloads"
echo "  Books:    http://jellyfin.sarveshk.dev:8083"
echo "  Prowlarr: http://10.0.0.8:9696"
echo "  Dozzle:   http://jellyfin.sarveshk.dev:8084"
echo ""
echo "  MCP Servers:"
echo "    sonarr:     http://localhost:48001"
echo "    radarr:     http://localhost:48002"
echo "    prowlarr:   http://localhost:48003"
echo "    jellyfin:   http://localhost:48004"
echo "    qbittorrent: http://localhost:48005"
echo "    tmdb:       http://localhost:48006"
echo "    mal:        http://localhost:48007"
echo ""
echo "  Status:   pm2 status"
echo "  Logs:     pm2 logs drivesuite-agent"
echo "  Stop:     docker compose down"
