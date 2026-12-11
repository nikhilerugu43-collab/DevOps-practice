#!/bin/bash

THRESHOLD=80

echo "===== DISK MONITORING ====="

df -h | awk 'NR>1 {print $5, $6}' | while read usage mount
do
    usage=${usage%\%}

    echo "Mount: $mount"
    echo "Disk Usage: $usage%"

    if [ "$usage" -ge "$THRESHOLD" ]; then
        echo "WARNING: Disk usage is HIGH!"
    else
        echo "STATUS: Disk usage is NORMAL"
    fi

    echo "----------------------"
done

echo "===== MONITORING COMPLETED ====="