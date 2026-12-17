#!/bin/bash

docker rm -f blue
sleep 1

docker run -d \
  --name blue \
  -p 5001:5000 \
  -e VERSION=0.2.0 \
  ghcr.io/sunwa-hud/swdesign-hw2-224823:v0.2.0

echo "Replaced container on same port"
