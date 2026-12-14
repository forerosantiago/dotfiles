#!/usr/bin/env bash

set -euo pipefail

DOMAIN="local.forero.co"
TUNNEL="local"
PORT="${1:-}"

if [[ -z "$PORT" ]]; then
    read -rp "Local port: " PORT
fi

if [[ ! "$PORT" =~ ^[0-9]{1,5}$ ]] ||
   (( 10#$PORT < 1 || 10#$PORT > 65535 )); then
    echo "Error: invalid port (expected 1-65535)."
    exit 1
fi

PORT=$((10#$PORT))

if ! command -v cloudflared >/dev/null 2>&1; then
    echo "Error: cloudflared is not installed."
    exit 1
fi

echo ""
echo "════════════════════════════════════════"
echo "          FORERO - LOCAL TUNNEL"
echo "════════════════════════════════════════"
echo ""
echo "Origin:     http://127.0.0.1:$PORT"
echo "Public URL: https://$DOMAIN"
echo ""
echo "Press Ctrl+C to close the tunnel."
echo "════════════════════════════════════════"
echo ""

exec cloudflared tunnel --url \
    "http://127.0.0.1:$PORT" run "$TUNNEL"
