# Hardening checklist (baseline)

- [ ] Cambiar todos los valores por defecto de `.env`.
- [ ] Almacenar secretos en gestor externo (Vault/KMS), no en Git.
- [ ] Mantener `NGINX_PRIVATE_BIND_IP=127.0.0.1` o red privada dedicada.
- [ ] Configurar TLS válido en `ops/tls/tls.crt` y `ops/tls/tls.key`.
- [ ] Restringir por firewall el acceso a 443/8443 según política.
- [ ] Habilitar rotación y recolección central de logs de contenedores.
- [ ] Probar `scripts/backup.sh` y `scripts/restore.sh` en ambiente de staging.
- [ ] Definir retención y cifrado para directorio `backups/`.
- [ ] Revisar parches de imagen (EJBCA/PostgreSQL/Nginx) de forma periódica.
- [ ] Ejecutar escaneo de vulnerabilidades sobre imágenes antes de promover.
