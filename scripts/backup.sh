#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
COMPOSE_FILE="$ROOT_DIR/infra/docker/docker-compose.yml"
BACKUP_DIR="${BACKUP_DIR:-$ROOT_DIR/backups}"
TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
TARGET_DIR="$BACKUP_DIR/$TIMESTAMP"

mkdir -p "$TARGET_DIR"

echo "[INFO] Backup PostgreSQL -> $TARGET_DIR/postgres.sql.gz"
docker compose -f "$COMPOSE_FILE" exec -T postgres \
  pg_dump -U "${POSTGRES_USER:-ejbca}" "${POSTGRES_DB:-ejbca}" | gzip > "$TARGET_DIR/postgres.sql.gz"

echo "[INFO] Backup configuración EJBCA -> $TARGET_DIR/ejbca-config.tar.gz"
tar -czf "$TARGET_DIR/ejbca-config.tar.gz" -C "$ROOT_DIR" config/ejbca

echo "[OK] Backup completado en: $TARGET_DIR"
