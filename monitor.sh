#!/bin/bash

clear

GREEN="\033[0;32m"
RED="\033[0;31m"
BLUE="\033[0;34m"
NC="\033[0m"

echo -e "${BLUE}======================================"
echo -e "        MAC CLI SYSTEM MONITOR"
echo -e "======================================${NC}"

echo ""
echo -e "${GREEN}User:${NC} $(whoami)"

echo ""
echo -e "${GREEN}System Uptime:${NC}"
uptime

echo ""
echo -e "${GREEN}CPU Usage:${NC}"
CPU=$(top -l 1 | grep "CPU usage" | awk '{print $3}' | sed 's/%//')

echo "CPU: $CPU%"

if [ "$CPU" -gt 80 ]; then
    echo -e "${RED}WARNING: CPU usage above 80%!${NC}"
fi

echo ""
echo -e "${GREEN}Memory Usage:${NC}"
vm_stat | head -5

echo ""
echo -e "${GREEN}Disk Usage:${NC}"
df -h /

echo ""
echo -e "${GREEN}Network IP:${NC}"
ipconfig getifaddr en0

echo ""
echo -e "${GREEN}Battery Status:${NC}"
pmset -g batt | grep "%"

echo ""
echo -e "${GREEN}Top Processes:${NC}"
ps -Ao pid,comm,%cpu --sort=-%cpu | head -6

echo ""
echo -e "${BLUE}======================================${NC}"
