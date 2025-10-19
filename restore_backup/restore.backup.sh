#!/bin/bash

echo "[INFO] Starting restore backup..."

# Засекаем время начала
start_time=$(date +%s)

gunzip < /backups/mysql.xbstream.gz | xbstream -x -C /var/lib/mysql

# Засекаем время окончания
end_time=$(date +%s)
# Вычисляем разницу
duration=$((end_time - start_time))

echo "[INFO] Completed successful. Restore to ${MYSQL_DIR_RESTORE}"
echo "[INFO] Restore duration: ${duration} seconds"