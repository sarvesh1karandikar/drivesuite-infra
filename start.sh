#!/usr/bin/env bash
set -euo pipefail

# DriveSuite — one-click setup and start
# Usage: ./start.sh          (start or restart)
#        ./start.sh status   (check status)
#        ./start.sh stop     (stop the bot)
#        ./start.sh logs     (tail logs)

cd "$(dirname "$0")/bridge"

APP_NAME="drivesuite-telegram"
LOG_FILE="../logs/bridge.log"

case "${1:-start}" in
  start|restart)
    echo "==> Installing dependencies if needed..."
    npm install --silent 2>/dev/null

    echo "==> Checking .env..."
    if [ ! -f .env ]; then
      if [ -f .env.example ]; then
        cp .env.example .env
        chmod 600 .env
        echo "    Created .env from .env.example — EDIT IT with your tokens:"
        echo "    nano $(pwd)/.env"
        exit 1
      else
        echo "    No .env found. Create one with TELEGRAM_BOT_TOKEN and DEEPSEEK_DRIVESUITE_API_KEY."
        exit 1
      fi
    fi

    mkdir -p ../logs

    echo "==> Installing PM2..."
    command -v pm2 >/dev/null 2>&1 || sudo npm install -g pm2 2>/dev/null || true

    echo "==> Starting bot..."
    pm2 delete "$APP_NAME" 2>/dev/null || true
    pm2 start server.js \
      --name "$APP_NAME" \
      --log "$LOG_FILE" \
      --restart-delay 5000 \
      --max-restarts 20 \
      --merge-logs

    pm2 save
    echo ""
    echo "✅ DriveSuite running! PID: $(pm2 pid $APP_NAME)"
    echo "   Status: pm2 status"
    echo "   Logs:   pm2 logs $APP_NAME"
    echo "   Stop:   ./start.sh stop"
    echo ""
    echo "   Auto-start on boot: pm2 startup"
    ;;

  stop)
    pm2 stop "$APP_NAME" 2>/dev/null || true
    echo "✅ Stopped"
    ;;

  status)
    pm2 status "$APP_NAME" 2>/dev/null || echo "Not running"
    ;;

  logs)
    pm2 logs "$APP_NAME" --lines 20
    ;;

  *)
    echo "Usage: $0 [start|stop|status|logs]"
    exit 1
    ;;
esac
