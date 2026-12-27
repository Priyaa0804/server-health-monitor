#!/bin/bash
echo "===== Server Health Report ====="
echo "Date: $(date)"
echo ""
echo "--- Disk Space ---"
df -h
echo ""
echo "--- Memory ---"
free -h
echo ""
echo "--- Top 5 busiest processes ---"
ps aux --sort=-%cpu | head -n 6
echo ""
echo "--- Error count in log file ---"
if [ -z "$1" ]; then
  echo "No log file given. example: ./health.sh app.log"
elif [ -f "$1" ]; then
  echo "Errors in $1: $(grep -c ERROR "$1")"
else
  echo "File $1 not found"
fi
echo ""
echo "--- Service check ---"
service="cron"
if systemctl is-active --quiet "$service"; then
  echo "$service is running"
else
  echo "$service is NOT running"
fi
