# Backup & Restore

## Project Description

This project provides two main services:

- **Backup:** Keeps track of the latest changes in your working directory.  
- **Restore:** Allows you to switch between backup versions for greater flexibility while working.

Our project doesn’t depend on any external libraries, it only uses system libraries to ensure maximum reliability.  
You can start it easily without any prior setup.

## Structure

```bash
./
├── backupd.sh
├── restore.sh
├── Makefile
└── readme.MD
---

## How to Run

1. **Clone the repository** and navigate into the project folder:

2. **Backup**
    ```bash
    make backup dir="/path/to/source" backupDir="/path/to/backup" interval=10 maxBackup=5
3. **Restore**
    ```bash
    make restore dir="/path/to/restore/target" backupDir="/path/to/backup"


