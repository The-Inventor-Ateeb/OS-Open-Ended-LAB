#!/bin/bash
# daily backup of the University directory

source_dir="/home/user/University"
backup_dir="/home/user/backups"
stamp=$(date +%Y-%m-%d_%H-%M)

mkdir -p "$backup_dir"
tar -czf "$backup_dir/university_$stamp.tar.gz" -C /home/user University
echo "Backup finished: university_$stamp.tar.gz" >> "$backup_dir/backup.log"
