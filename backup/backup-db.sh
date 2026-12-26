#!/bin/bash
umask 077
TANGGAL=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_DIR="/var/backups/mysql"
mysqldump --no-tablespaces -u appuser -p***** app_pendaftaran > "$BACKUP_DIR/app_pendaftaran_$TANGGAL.sql"
find "$BACKUP_DIR" -name "*.sql" -mtime +7 -delete
