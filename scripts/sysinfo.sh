#!/bin/bash
###############################################################################
# System Information Script
# Purpose: Display basic system information
# Author: DevOps Intern
# Date: March 6, 2026
###############################################################################

echo "=========================================="
echo "    SYSTEM INFORMATION REPORT"
echo "=========================================="
echo ""

echo "📅 Current Date & Time:"
date
echo ""

echo "👤 Current User:"
whoami
echo ""

echo "💾 Disk Usage:"
df -h
echo ""

echo "🖥️  System Uptime:"
if command -v uptime &> /dev/null; then
    uptime
else
    echo "Uptime command not available on this system"
fi
echo ""

echo "🔧 Operating System:"
if [ -f /etc/os-release ]; then
    . /etc/os-release
    echo "$PRETTY_NAME"
elif command -v uname &> /dev/null; then
    uname -a
else
    echo "OS information not available"
fi
echo ""

echo "💻 Memory Usage:"
if command -v free &> /dev/null; then
    free -h
else
    echo "Memory information not available on this system"
fi
echo ""

echo "=========================================="
echo "    END OF REPORT"
echo "=========================================="
