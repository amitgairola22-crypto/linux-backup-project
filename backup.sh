#!/bin/bash

# =============================
# CONFIG1
# =============================
SOURCE="/home/user1/MyData"
DEST="/home/user1/backup"
ARCHIVE="$DEST/archive"
LOG_DIR="$DEST/logs"
LOG="$LOG_DIR/backup.log"
RETENTION=7

# =============================
# SETUP
# =============================
mkdir -p "$ARCHIVE"
mkdir -p "$LOG_DIR"

DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="MyData_$DATE.tar.gz"
FULL_PATH="$ARCHIVE/$BACKUP_FILE"

# =============================
# BACKUP PROCESS
# =============================
if tar -czf "$FULL_PATH" -C "$SOURCE" .; then
    
    echo "[$DATE] STATUS=CREATED FILE=$BACKUP_FILE" >> "$LOG"

    # =============================
    # VERIFY BACKUP
    # =============================
    if tar -tzf "$FULL_PATH" > /dev/null; then
        echo "[$DATE] STATUS=VERIFIED FILE=$BACKUP_FILE" >> "$LOG"
        echo "Backup successful: $BACKUP_FILE"
    else
        echo "[$DATE] STATUS=ERROR MESSAGE=Corrupted FILE=$BACKUP_FILE" >> "$LOG"
        echo "Backup corrupted!"
        exit 1
    fi

else
    echo "[$DATE] STATUS=ERROR MESSAGE=Backup_Failed" >> "$LOG"
    echo "Backup FAILED!"
    exit 1
fi

# =============================
# RETENTION POLICY
# Keep last N backups
# =============================
cd "$ARCHIVE" || exit

OLD_FILES=$(ls -tp | grep -v '/$' | tail -n +$((RETENTION+1)))

if [ ! -z "$OLD_FILES" ]; then
    echo "$OLD_FILES" | while read file; do
        rm -f "$file"
        echo "[$DATE] STATUS=DELETED OLD_FILE=$file" >> "$LOG"
    done
fi

echo "Cleanup done. Keeping last $RETENTION backups."

