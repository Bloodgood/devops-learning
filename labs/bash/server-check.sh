#!/bin/bash

HOSTNAME=$(hostname)
DATE_NOW=$(date)

echo "Server: $HOSTNAME"
echo "Date: $DATE_NOW"

echo "Checking disk usage..."

df -h
