# drivesuite-infra

Infrastructure layer for DriveSuite — Docker services, networking, monitoring, and automation.

## What's Inside

```
├── docker-compose.yml        # 17 Docker services
│   ├── nordvpn               # VPN tunnel with kill switch
│   ├── qbittorrent           # Torrent client (routed through VPN)
│   ├── sonarr / radarr       # TV & Movie management
│   ├── prowlarr              # Torrent indexer manager
│   ├── jellyfin              # Media streaming server
│   ├── calibre-web           # Book/manga library
│   ├── metube                # YouTube/video downloader
│   ├── searxng               # Private web search
│   ├── flaresolverr          # Cloudflare bypass for indexers
│   ├── fileserver (nginx)    # Download file server + reverse proxy
│   └── dozzle                # Docker log viewer
├── nginx-fileserver.conf     # Reverse proxy config
├── searxng-settings.yml      # Search engine settings
├── pm2.config.cjs            # Process manager config
├── drivesuite.service        # systemd unit file
├── start-all.sh              # One-click startup script
├── tailscale-watchdog.sh     # Auto-reconnect cron job
└── conky/                    # Desktop monitoring widget
```

## Quick Start

```bash
cp .env.example .env
# Edit .env with your NordVPN token and API keys
./start-all.sh
```

## Services

| Service | Port | Purpose |
|---|---|---|
| Jellyfin | 8096 | Media streaming |
| Sonarr | 8989 | TV series |
| Radarr | 7878 | Movies |
| Prowlarr | 9696 | Torrent indexers |
| qBittorrent | 8080 | Downloads (via VPN) |
| Calibre-web | 8083 | Books/Manga |
| MeTube | 8082 | YouTube |
| SearXNG | 8888 | Web search |
| FlareSolverr | 8191 | Cloudflare bypass |
| Dozzle | 8084 | Log viewer |
| nginx | 80 | File server + proxy |
| NordVPN | — | VPN kill switch |
