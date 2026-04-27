#!/bin/bash

SOURCE="/home/user1/MyData"
ARCHIVE="/home/user1/backup/archive"

echo "Available backups:"
ls $ARCHIVE

echo ""
read -p "Enter backup filename: " FILE

tar -xzf "$ARCHIVE/$FILE" -C "$SOURCE"

echo "Restore completed from $FILE"
