#!/bin/bash

HOSTNAME=$(hostname)
DATE_NOW=$(date)

echo "Server: $HOSTNAME"
echo "Date: $DATE_NOW"

echo "Checking disk usage..."

echo "Uptime:"
uptime

echo "Disk Usage:"
df -h

echo "Memory Usage:"
free -h

FILE="$1"

if [ -z "$FILE" ]; then
    echo "Usage: $0 <file>"
    exit 1
fi

if [ -f "$FILE" ]; then
    echo "File exists: $FILE"
else
    echo "File not found: $FILE"
    exit 1
fi
