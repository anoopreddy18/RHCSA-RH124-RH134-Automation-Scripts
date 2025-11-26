#!/bin/bash

# Task 44: Show Boot History
# Shows the last 5 times the system was booted.
echo "Last 5 system boots:"
last reboot | head -n 5