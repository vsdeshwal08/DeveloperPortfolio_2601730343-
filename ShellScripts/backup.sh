#!/usr/bin/env bash
# Author: Visvender Singh Deshwal
# Description: Creates a timestamped tar.gz backup of a target folder and logs the result.

set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE_DIR="$1"

if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Source folder '$SOURCE_DIR' does not exist or is not a directory."
  exit 1
fi

BACKUP_ROOT="${HOME}/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_ROOT"

TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_ROOT}/${ARCHIVE_NAME}"
LOG_FILE="${BACKUP_ROOT}/backup.log"

SOURCE_PARENT="$(dirname "$SOURCE_DIR")"
SOURCE_BASE="$(basename "$SOURCE_DIR")"

tar -czf "$ARCHIVE_PATH" -C "$SOURCE_PARENT" "$SOURCE_BASE"

ARCHIVE_SIZE="$(du -h "$ARCHIVE_PATH" | awk '{print $1}')"

echo "Backup created successfully!"
echo "File : ${ARCHIVE_PATH}"
echo "Size : ${ARCHIVE_SIZE}"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: Backed up '${SOURCE_DIR}' -> '${ARCHIVE_PATH}' (${ARCHIVE_SIZE})" >> "$LOG_FILE"
