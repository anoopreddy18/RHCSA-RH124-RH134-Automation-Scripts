#!/bin/bash

# Task 1: Disk Space Alert System
# Checks root disk usage, shows it on screen, and sends email if too high.
# Default threshold is 80% unless given
THRESHOLD=80

if [ $# -eq 1 ]; then
  THRESHOLD=$1
fi

EMAIL="admin@example.com"
LOGFILE="./disk_alert.log"  # Use local log for testing
USAGE=$(df / | grep / | awk '{print $5}' | sed 's/%//')
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

echo "== Disk usage check =="
echo "Current usage: ${USAGE}%"
echo "Threshold: ${THRESHOLD}%"

if [ $? -ne 0 ]; then
  echo "$TIMESTAMP ERROR: Couldn’t get disk usage." >> $LOGFILE
  echo "Could not get disk usage."
  exit 1
fi

if [ "$USAGE" -ge "$THRESHOLD" ]; then
  echo "$TIMESTAMP ALERT: Disk is ${USAGE}%. Email sent to $EMAIL" >> $LOGFILE
  echo "ALERT: Disk usage ${USAGE}% >= ${THRESHOLD}%"
  echo "Pretend to send email to $EMAIL"
  # echo "Disk is ${USAGE}% full on $(hostname)" | mail -s "Disk Usage Alert" $EMAIL
else
  echo "$TIMESTAMP OK: Disk usage is ${USAGE}%" >> $LOGFILE
  echo "Everything is fine. Disk usage is normal."
fi