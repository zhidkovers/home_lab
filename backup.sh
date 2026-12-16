#!/usr/bin/env bash
set -euo pipefail
set -a && . /srv/apps/infra/.restic.env && set +a
DUMP_DIR=/mnt/hdd/backups/pg-dumps
mkdir -p "$DUMP_DIR" && rm -f "$DUMP_DIR"/*.sql.gz
for c in authentik-db gitea-db outline-db plane-db nextcloud-db; do
  if docker ps --format "{{.Names}}" | grep -qx "$c"; then
    PG_USER=$(docker exec "$c" printenv POSTGRES_USER)
    docker exec "$c" pg_dumpall -U "$PG_USER" | gzip > "$DUMP_DIR/$c.sql.gz"
  fi
done
restic backup /srv/apps/infra "$DUMP_DIR" /mnt/hdd/minio /mnt/hdd/nextcloud-data --exclude "*.log"
restic forget --prune --keep-daily 7 --keep-weekly 4 --keep-monthly 3
chown -R devops:devops /mnt/hdd/backups
