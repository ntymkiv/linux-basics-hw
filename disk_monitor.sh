#!/bin/bash
usage=$(df -h / | awk 'NR==2 {gsub("%","",$5); print $5}')
if [[ "$usage" -gt 80 ]]
then
echo "[ $(date '+%Y-%m-%d %H:%M:%S') ] WARNING: Disk usage at ${usage}%!" >> /var/log/disk_monitor.log
fi

