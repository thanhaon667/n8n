#!/usr/bin/env bash
set -euo pipefail

if [ ! -f .env ]; then
  echo ".env not found. Copy from .env.example first."
  exit 1
fi

echo "Starting n8n..."
docker compose up -d

echo "Current status:"
docker compose ps

echo "Tail logs (Ctrl+C to stop):"
docker compose logs -f --tail=100 n8n
