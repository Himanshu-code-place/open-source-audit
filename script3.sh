#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Himanshu Gautam

# List of critical directories to audit for Git environment integrity
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "Directory Audit Report"
echo "----------------------"

# Loop through each directory and collect details
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Capture critical security details: Permissions, Owner, Group
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')
        
        # Capture utilization data: Directory Size (mask errors)
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        
        # Report findings in a single, clean line
        echo "$DIR -> Permissions: $PERMS | Size: $SIZE"
    else
        # Critical Audit finding: Directory is missing from infrastructure
        echo "[!] WARNING: $DIR does not exist on this system."
    fi
done
