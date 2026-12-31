#!/bin/bash

REPORT="audit_report_$(date +%Y-%m-%d_%H-%M-%S).txt"

exec > "$REPORT" 2>&1

echo "----- System Info -----"
whoami
uname -a

echo ""

echo "----- Permission Check (World-Writable Files) -----"

if [ -d /home ]; then
    find /home -type f -perm -0002 -print
else
    echo "/home directory does not exist"
fi

echo ""

echo "----- Failed Login Attempts -----"

if [ -r /var/log/auth.log ]; then
    sudo grep -i "authentication failure" /var/log/auth.log
else
    echo "Authentication log unavailable at /var/log/auth.log"
fi

echo ""
echo "----- Audit Complete -----"
