                              # System Audit Script

## What it does
Its a script that checks basic system security info - who's logged in, whether any files have 
unsafe permissions, and whether there have been logging in and failed, which will be reported in 
in the file

## Why I built this
I built this to be safe, so that someone else can not get in the system and even if they do, all 
the info is in the report file

## How to run it
1. Clone this repository
2. Run: chmod + x system_audit.sh
2. Run: ./system_audit.sh
3. Check the audit_report_[date-time].txt file for results

## What it checks for
1. Identity(whoami, uname -a)
2. All the file permissions in home (flags)
3.Scans (/var/log/auth.log) and Failed/unautherised logins

## What I would do to improve
I would let the user specify which directory/file to check instead

