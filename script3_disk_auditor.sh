#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Sanjana

DIRS=("/etc" "/var/log" "/home" "$HOME" "/usr/bin")

echo "Directory Audit Report"
echo "======================"

for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        PERMS=$(ls -ld "$DIR" 2>/dev/null | awk '{print $1, $3, $4}')
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        echo "$DIR => Permissions: $PERMS | Size: $SIZE"
    else
        echo "$DIR => Directory not found"
    fi
done
echo "=============================="
