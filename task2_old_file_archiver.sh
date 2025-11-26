#!/bin/bash

# Task 2: Old File Archiver
# Moves files older than 30 days to an archive folder.
# Folder where to look for old files
TARGET_DIR="/home/kali/Documents/test"

# Where to store them
ARCHIVE_DIR="/home/kali/Documents/archive"

# Log file for moves
LOGFILE="/var/log/file_archiver.log"

# Make archive folder if it doesn’t exist
mkdir -p "$ARCHIVE_DIR"

# Find files older than 30 days and move each one
find "$TARGET_DIR" -type f -mtime +30 | while read file; do
  mv "$file" "$ARCHIVE_DIR"
  echo "$(date '+%Y-%m-%d %H:%M:%S') Moved: $file" >> "$LOGFILE"
done

echo "Archiving done."