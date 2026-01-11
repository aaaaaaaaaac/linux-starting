#!/bin/bash

check_disk(){
usage=$(df -h / | awk 'NR == 2 {print $5}'| sed 's/%//')
if [ "$usage" -gt 80 ]; then
 echo "Usage is TOO HIGH: $usage%"
fi
}

check_logs(){
total=$(wc -l < "$1")
error=$(grep -c "error" $1)
echo "There are total of $error error lines out of $total lines."
}

check_service(){
if systemctl is-active --quiet "$1"; then
        echo "$1: RUNNING"
        return 0
else
        echo "$1: STOPPED"
        return 3
fi
}
echo "===== SYSTEM PRE-CHECK ====="
check_disk

LOGFILE="$1"
SERVICE="$2"

check_logs "$LOGFILE"
check_service "$SERVICE"
