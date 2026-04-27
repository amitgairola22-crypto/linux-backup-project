# 🧠 Linux Backup Automation System

A simple yet powerful DevOps-style automated backup system built using Bash scripting on Linux.  
It performs scheduled backups, compression, verification, logging, and automatic cleanup of old backups.

---

## 🚀 Features

- 📦 Automated backups using Bash scripts  
- ⏱️ Scheduled execution using Cron jobs  
- 🗜️ Compressed backups using `tar.gz`  
- 🧾 Timestamp-based versioning  
- 🔍 Backup integrity verification  
- 📜 Logging system for tracking operations  
- 🧹 Retention policy (auto-delete old backups)  
- 🔄 Manual restore functionality  
- 🧠 Clean and modular project structure  

---

## 🏗️ Project Structure

linux-backup-project/
├── backup/
│   ├── archive/      # Stored backups
│   └── logs/         # Logs (backup & cron)
├── backup.sh         # Backup automation script
├── restore.sh        # Restore script
├── .gitignore        # Ignored files configuration
└── README.md

---

## ⚙️ How It Works

1. Script reads source data folder  
2. Creates compressed `.tar.gz` backup  
3. Stores backup in archive folder  
4. Verifies backup integrity  
5. Logs all operations  
6. Deletes old backups based on retention policy  

---

## 📜 Backup Script (backup.sh)

#!/bin/bash

SOURCE="/home/user1/MyData"
DEST="/home/user1/backup"
ARCHIVE="$DEST/archive"
LOG="$DEST/logs/backup.log"

mkdir -p "$ARCHIVE"
mkdir -p "$DEST/logs"

DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="MyData_$DATE.tar.gz"

tar -czf "$ARCHIVE/$BACKUP_FILE" -C "$SOURCE" .

if tar -tzf "$ARCHIVE/$BACKUP_FILE" > /dev/null; then
    echo "[$DATE] STATUS=VERIFIED FILE=$BACKUP_FILE" >> "$LOG"
else
    echo "[$DATE] STATUS=ERROR FILE=$BACKUP_FILE" >> "$LOG"
fi

---

## 🔄 Restore Script (restore.sh)

#!/bin/bash

SOURCE="/home/user1/MyData"
ARCHIVE="/home/user1/backup/archive"

ls "$ARCHIVE"

read -p "Enter backup file: " FILE

tar -xzf "$ARCHIVE/$FILE" -C "$SOURCE"

echo "Restore completed from $FILE"

---

## ⏱️ Cron Job Setup

crontab -e

*/2 * * * * /bin/bash /home/user1/backup.sh >> /home/user1/backup/logs/cron.log 2>&1

---

## 🧹 Retention Policy

Keeps only last 7 backups:

ls -tp | grep -v '/$' | tail -n +8 | xargs rm -f

---

## 🛠️ Tech Stack

- Linux  
- Bash Scripting  
- Cron Jobs  
- Git & GitHub  

---

## 📚 What I Learned

- Linux automation fundamentals  
- Bash scripting for DevOps tasks  
- System scheduling using cron  
- Logging and monitoring techniques  
- Backup verification methods  
- Git version control workflow  
- GitHub repository management  
- Clean repository practices (.gitignore)  

---

## 🚀 Future Improvements

- Add email/Slack notifications for failures  
- Encrypt backups using GPG  
- Upload backups to cloud storage (AWS S3)  
- Convert into Docker-based system  
- Add CI/CD pipeline using GitHub Actions  

---

## 👨‍💻 Author

Built as a DevOps learning project to simulate real-world backup automation workflows.

---

⭐ If you like this project, feel free to star the repository!
