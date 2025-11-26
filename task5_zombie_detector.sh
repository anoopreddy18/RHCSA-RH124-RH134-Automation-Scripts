#!/bin/bash

# Task 5: Zombie Process Detector
# Checks for zombie processes and logs their details.

# Log file for zombie info
LOGFILE="/var/log/zombie_processes.log"

# Get current time
TIME=$(date '+%Y-%m-%d %H:%M:%S')

# Look for zombie processes
ZOMBIES=$(ps aux | awk '$8=="Z"')

# If any found, log them; else say none found
if [ -n "$ZOMBIES" ]; then
  echo "$TIME Zombie Processes Found:" >> "$LOGFILE"
  ps -eo pid,ppid,state,cmd | awk '$3=="Z" {print}' >> "$LOGFILE"
else
  echo "$TIME No zombie processes found." >> "$LOGFILE"
fi