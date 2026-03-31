#!/bin/bash
# Script 1: System Identity Report

DISTRO=$(lsb_release -ds 2>/dev/null || cat /etc/os-release | grep PRETTY_NAME | cut -d'"' -f2)
KERNEL=$(uname -r)
USER=$(whoami)
HOME_DIR=$HOME
UPTIME=$(uptime -p)
DATE_TIME=$(date "+%A, %B %d, %Y at %I:%M %p")

echo "=============================================="
echo "     WELCOME TO LINUX SYSTEM"
echo "=============================================="
echo ""
echo "System Information:"
echo "-------------------"
echo "Distribution: $DISTRO"
echo "Kernel Version: $KERNEL"
echo ""
echo "User Information:"
echo "----------------"
echo "Logged in as: $USER"
echo "Home Directory: $HOME_DIR"
echo ""
echo "System Status:"
echo "--------------"
echo "Uptime: $UPTIME"
echo "Current Date/Time: $DATE_TIME"
echo ""
echo "=============================================="