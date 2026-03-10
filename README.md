# upeu-ejbca-pki

Baseline de infraestructura para desplegar **EJBCA Community Edition** con PostgreSQL y Nginx como reverse proxy.

## Prerequisitos
- Docker Engine + Docker Compose v2
- OpenSSL para generar/instalar certificados TLS del proxy
- Red privada controlada para endpoint administrativo

## Arranque
1. Copiar variables de entorno:
   ```bash
   cp .env.example .env
   ```
2. Ajustar valores en `.env`.
3. Cargar certificados TLS en `ops/tls/tls.crt` y `ops/tls/tls.key`.
4. Levantar servicios:
   ```bash
   docker compose -f infra/docker/docker-compose.yml up -d
   ```

## Backup
```bash
set -a; source .env; set +a
./scripts/backup.sh
```

## Restore
```bash
set -a; source .env; set +a
./scripts/restore.sh backups/<timestamp>
```

## Restricciones de seguridad
- No se usa `latest` en imágenes.
- Puerto administrativo publicado solo en `127.0.0.1:8443` por defecto.
- Red interna `backend` aislada para PostgreSQL y EJBCA.
- Secretos fuera de Git (`.env` local / gestor de secretos).
- Endpoints públicos y privados separados en Nginx.

Ver checklist de hardening en `ops/hardening-checklist.md`.
