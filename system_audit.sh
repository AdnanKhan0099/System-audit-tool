#!/bin/bash
REPORT="audit_report_$(date +%Y-%m-%d_%H-%M-%S).txt"
exec > "$REPORT" 2>&1
echo "----- System Info -----"
whoami
uname -a

echo""

echo "-----Permission Check (World-Writable Files) -----"
find /home -type f -perm -o+w

echo""

echo "-----Failed Login Attempts-----"
sudo grep "authentication failure" /var/log/auth.log
