#!/bin/bash
read -p "Enter directory to backup: " dir

if [ -d "$dir" ]; then
    timestamp=$(date +"%Y%m%d_%H%M%S")
    tar -czf backup_${timestamp}.tar.gz "$dir"
    echo "Backup created: backup_${timestamp}.tar.gz"
else
    echo "Directory does not exist."
fi

