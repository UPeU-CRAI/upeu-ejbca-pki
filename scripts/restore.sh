#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Uso: $0 <ruta_backup_timestamp>"
  exit 1
fi

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
COMPOSE_FILE="$ROOT_DIR/infra/docker/docker-compose.yml"
SOURCE_DIR="$1"

if [[ ! -f "$SOURCE_DIR/postgres.sql.gz" ]]; then
  echo "[ERROR] No se encontró $SOURCE_DIR/postgres.sql.gz"
  exit 1
fi

if [[ ! -f "$SOURCE_DIR/ejbca-config.tar.gz" ]]; then
  echo "[ERROR] No se encontró $SOURCE_DIR/ejbca-config.tar.gz"
  exit 1
fi

echo "[WARN] Restauración destructiva de base de datos."
echo "[INFO] Restaurando PostgreSQL desde $SOURCE_DIR/postgres.sql.gz"
gunzip -c "$SOURCE_DIR/postgres.sql.gz" | docker compose -f "$COMPOSE_FILE" exec -T postgres \
  psql -U "${POSTGRES_USER:-ejbca}" -d "${POSTGRES_DB:-ejbca}"

echo "[INFO] Restaurando configuración EJBCA"
tar -xzf "$SOURCE_DIR/ejbca-config.tar.gz" -C "$ROOT_DIR"

echo "[OK] Restore completado"
