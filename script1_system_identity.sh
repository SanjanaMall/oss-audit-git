#!/bin/bash
# Script 1: System Identity Report
# Author: Sanjana

echo "=============================================================="
echo "          OPEN SOURCE AUDIT — Sanjana"
echo "          Chosen Software: Git"
echo "=============================================================="
echo "Hostname           : $(hostname)"
echo "Kernel Version     : $(uname -r)"
echo "Logged-in User     : $(whoami)"
echo "Home Directory     : $HOME"
echo "System Uptime      : $(cat /proc/uptime 2>/dev/null | awk '{print int($1/3600)" hours, "int(($1%3600)/60)" minutes"}') since boot"
echo "Current Date/Time  : $(date)"
echo ""
echo "This environment uses Git Bash (Linux-like shell on Windows)"
echo "=============================================================="
