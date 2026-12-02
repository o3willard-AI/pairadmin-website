#!/usr/bin/env bash
# Deploy pairadmin-website (static) to /var/www/pairadmin.tech/ on the VPS.
# Runs ON THE VPS (invoked over SSH from the GitHub Actions workflow).
# Idempotent. NO --delete: the target also holds enterprise/ and *.bak*
# files that are not in this repo and must not be touched.
set -euo pipefail

SRC_DIR="$1"
TARGET_DIR="/var/www/pairadmin.tech"

echo "Deploying $SRC_DIR -> $TARGET_DIR"
sudo rsync -a \
  --exclude='.git' \
  --exclude='.gitignore' \
  --exclude='.output' \
  --exclude='node_modules' \
  --exclude='.github' \
  --exclude='scripts' \
  "$SRC_DIR/" "$TARGET_DIR/"

echo "Deployed. Verifying..."
curl -fsS http://127.0.0.1/ >/dev/null || curl -fsS https://pairadmin.tech/ >/dev/null
echo "OK: pairadmin.tech is serving."
