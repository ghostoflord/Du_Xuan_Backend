#!/bin/bash
set -euo pipefail
umask 077

backup() {
    local stamp
    stamp="$(date +%Y%m%d-%H%M%S)"
    local db="/backups/duxuan-${stamp}.sql.gz"
    local files="/backups/uploads-${stamp}.tar.gz"

    if MYSQL_PWD="$MYSQL_ROOT_PASSWORD" mysqldump \
        --host=mysql --user=root \
        --single-transaction --routines --triggers --no-tablespaces \
        --default-character-set=utf8mb4 "$MYSQL_DATABASE" | gzip > "${db}.tmp"; then
        mv "${db}.tmp" "$db"
    else
        rm -f "${db}.tmp"
        echo "Database backup failed" >&2
        return 1
    fi

    if tar -czf "${files}.tmp" -C /uploads .; then
        mv "${files}.tmp" "$files"
    else
        rm -f "${files}.tmp"
        echo "Uploads backup failed" >&2
        return 1
    fi

    find /backups -maxdepth 1 -type f \
        \( -name 'duxuan-*.sql.gz' -o -name 'uploads-*.tar.gz' \) \
        -mtime +"${BACKUP_RETENTION_DAYS:-14}" -delete
    echo "Backup completed: ${stamp}"
}

if [ "${1:-once}" = "loop" ]; then
    trap 'exit 0' TERM INT
    while true; do
        backup || echo "Backup failed; retrying in 24 hours" >&2
        sleep 86400 &
        wait $!
    done
else
    backup
fi
