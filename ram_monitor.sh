#!/bin/bash
TOTAL=$(free -m | awk '/Mem:/ {print $2}')
USED=$(free -m | awk '/Mem:/ {print $3}')
PERCENT=$(( 100 * USED / TOTAL ))
if [ "$PERCENT" -gt 85 ]
then
echo "[ $(date '+%Y-%m-%d %H:%M:%S') ] WARNING: RAM usage at ${PERCENT}% (${USED}M/${TOTAL}M used)" >> /var/log/ram_monitor.log
fi
