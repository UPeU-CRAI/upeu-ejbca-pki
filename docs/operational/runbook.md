# Runbook operacional básico

## Verificación de estado
```bash
docker compose -f infra/docker/docker-compose.yml ps
docker compose -f infra/docker/docker-compose.yml logs --tail=100 ejbca nginx postgres
```

## Backup manual
```bash
set -a; source .env; set +a
./scripts/backup.sh
```

## Restore manual
```bash
set -a; source .env; set +a
./scripts/restore.sh backups/<timestamp>
```
