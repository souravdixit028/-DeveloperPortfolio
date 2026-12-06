#!/bin/bash
# Author: Sourav Dixit
# Roll Number: 2601010107
# Purpose: Create compressed folder backup

# Check argument
if [ "$#" -ne 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="$1"

# Check whether folder exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Folder does not exist: $SOURCE_DIR"
    exit 1
fi

# Find Python
PYTHON=$(command -v python || command -v python3)

if [ -z "$PYTHON" ]; then
    echo "Error: Python is not installed or not in PATH."
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR" || exit 1

# Generate filename
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FILENAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE="$BACKUP_DIR/$FILENAME"

# Get absolute source path
SOURCE_PATH=$(cd "$SOURCE_DIR" && pwd -P) || exit 1

# Convert paths for Windows Python
export WIN_SOURCE="$(cygpath -w "$SOURCE_PATH")"
export WIN_ARCHIVE="$(cygpath -w "$ARCHIVE")"

# Create compressed tar.gz using Python
"$PYTHON" - <<'PY'
import os
import tarfile

source = os.environ["WIN_SOURCE"]
archive = os.environ["WIN_ARCHIVE"]

with tarfile.open(archive, "w:gz") as tar:
    tar.add(source, arcname=os.path.basename(source.rstrip("\\/")))
PY

if [ $? -eq 0 ] && [ -f "$ARCHIVE" ]; then
    SIZE=$(du -h "$ARCHIVE" | awk '{print $1}')

    echo "======================================"
    echo "Backup created successfully!"
    echo "Backup filename: $FILENAME"
    echo "Backup location: $ARCHIVE"
    echo "Backup size: $SIZE"
    echo "======================================"

    echo "$TIMESTAMP - SUCCESS - $FILENAME - $SIZE" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup creation failed."
    echo "$TIMESTAMP - FAILED - $SOURCE_DIR" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
