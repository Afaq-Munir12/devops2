#!/bin/bash

DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_DIR="backups"
PROJECT_ID="lab10-80335"

mkdir -p $BACKUP_DIR

firebase database:get / \
  --project $PROJECT_ID \
  > $BACKUP_DIR/db_backup_$DATE.json

echo "✅ Backup created for project $PROJECT_ID at $DATE"
