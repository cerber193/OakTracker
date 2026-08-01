#!/bin/bash
BACKUP_DIR="/home/forester/backups/samba-logs"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILES="$BACKUP_DIR/samba-logs-$DATE.tar.gz"
mkdir -p "$BACKUP_DIR" # Создаём папку для бэкапов, если её нет
tar -czf "$BACKUP_FILES" /var/log/samba/ 2>/dev/null # Архивируем логи
if [ $? -eq 0 ]; then
    echo "[OK] бэкап успешно создан $BACKUP_FILES"
else
     echo "[ERROR] Не удалось создать бэкап"
fi 
