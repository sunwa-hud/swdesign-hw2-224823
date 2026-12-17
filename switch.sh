#!/bin/bash

GREEN_URL="http://127.0.0.1:5002/health"
NGINX_CONF="/etc/nginx/sites-available/seat-api"

echo "[1] Checking Green health..."

if curl -fsS "$GREEN_URL" > /dev/null; then
    echo "[2] Green is healthy"

    sudo sed -i 's/server 127.0.0.1:5001;/server 127.0.0.1:5002;/' "$NGINX_CONF"

    echo "[3] Testing nginx configuration..."
    sudo nginx -t || exit 1

    echo "[4] Reloading nginx..."
    sudo systemctl reload nginx

    echo "[5] Switched to Green"
else
    echo "Green health check failed. Switch cancelled."
    exit 1
fi
