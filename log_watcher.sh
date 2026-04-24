#!/bin/bash

FILES=("/var/log/disk_monitor.log" "/var/log/ram_monitor.log")
OUT_FILE="/var/log/email_notifications.log"
HOST=$(hostname)

for FILE in "${FILES[@]}"; do
if [ -f "$FILE" ]; then
grep "WARNING" "$FILE" | while read -r LINE; do
echo "$(date '+%Y-%m-%d %H:%M:%S') | $HOST | $LINE" >> "$OUT_FILE"
done
fi
done
