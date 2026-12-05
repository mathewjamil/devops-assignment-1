#!/bin/bash
HOSTNAME_VAL=$(hostname)
TODAY_DATE=$(date +%Y-%m-%d)

echo "Hostname: $HOSTNAME_VAL"
echo "Date: $TODAY_DATE"
echo "Current User: $(whoami)"
echo "Disk Usage of /:"
df -h /
