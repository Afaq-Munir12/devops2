#!/bin/bash

PROJECT_ID="lab10-80335"
BACKUP_FILE=$1

if [ -z "$BACKUP_FILE" ]; then
  echo "❌ Please provide backup file path"
  exit 1
fi

firebase database:set / \
  $BACKUP_FILE \
  --project $PROJECT_ID

echo "♻ Database restored successfully for $PROJECT_ID"
