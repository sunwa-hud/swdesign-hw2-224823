#!/bin/bash

sudo sed -i 's/server 127.0.0.1:5002;/server 127.0.0.1:5001;/' /etc/nginx/sites-available/seat-api
sudo nginx -t || exit 1
sudo systemctl reload nginx

echo "Rolled back to Blue"
curl http://localhost:8080/health
