#!/bin/bash

# ========================
# Devops Health Check Script
# Author : Vishnukant Biradar
# Date : 22 April 2026
# ========================

echo "=================================="
echo " System Health Report"
echo " $(date)"
echo "=================================="

echo ""
echo " System INFO"
echo "Hostname " : $(hostname)"
echo "User"      : $(whoami)"
echo "OS"        : $(cat /etc/os-release | greap PRETTY | cut -d = -f2)"
echo "Uptime"    : $(uptime -p)"

#--- CPU LOAD----
echo""
echo "CPU LOAD"
echo " $(uptime | awk -F'load average:' '{print "Load Average: "$2"}')"


# ---- MEMORY ----
echo ""
echo "💾 MEMORY USAGE"
free -m | awk 'NR==2{printf "  Used: %sMB / Total: %sMB (%.1f%%)\n", $3, $2, $3*100/$2}'

# ---- DISK ----
echo ""
echo "📦 DISK USAGE"
df -h | grep -v tmpfs | grep -v udev | awk 'NR>1{printf "  %-20s %s used of %s\n", $6, $5, $2}'

# ---- TOP 5 PROCESSES ----
echo ""
echo "🔥 TOP 5 PROCESSES (by CPU)"
ps aux --sort=-%cpu | awk 'NR==1{print "  "$0} NR>1 && NR<=6{print "  "$0}'

# ---- NETWORK ----
echo ""
echo "🌐 NETWORK"
echo "  Private IP : $(hostname -I | awk '{print $1}')"
echo "  Public IP  : $(curl -s ifconfig.me)"

# ---- OPEN PORTS ----
echo ""
echo "🔓 LISTENING PORTS"
ss -tuln | grep LISTEN | awk '{print "  "$1, $5}'

echo ""
echo "======================================"
echo "✅ Health Check Complete!"
echo "======================================"
