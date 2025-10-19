#!/bin/bash

BACKUP="/usr/bin/xtrabackup"
workdir="/backups/"
dump="mysql.xbstream.gz"

OPTIONS="--host=${MYSQL_HOST:-127.0.0.1} \
          --port=${MYSQL_PORT:-3306} \
          --user=${MYSQL_USER:-root}
          --password=${MYSQL_PASSWORD:-root} \
          --backup \
          --stream=xbstream"

# Обработка флагов
if [[ "$1" == "--help" ]]; then
    echo "Usage: docker-compose run --rm percona-backup [extra-xtrabackup-options]"
    exit 0
fi

echo "[INFO] Starting backup..."

# Засекаем время начала
start_time=$(date +%s)

$BACKUP $OPTIONS 2>/tmp/xbstream.log | pigz -p 5 > "${workdir}${dump}"

# Засекаем время окончания
end_time=$(date +%s)
# Вычисляем разницу
duration=$((end_time - start_time))

echo "[INFO] Backup completed. Saved to ${workdir}${dump}"
echo "[INFO] Backup duration: ${duration} seconds"