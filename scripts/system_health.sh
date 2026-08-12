#!/bin/bash

CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80

echo "========================================"
echo "       SYSTEM HEALTH MONITOR"
echo "========================================"
echo "Date: $(date)"
echo ""

# CPU Usage
CPU_USAGE=$(top -bn1 | awk '/Cpu\(s\)/ {print 100 - $8}' | cut -d. -f1)

echo "CPU Usage: ${CPU_USAGE}%"

if [ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ]; then
    echo "ALERT: CPU usage is above ${CPU_THRESHOLD}%!"
else
    echo "CPU usage is within normal limits."
fi

echo ""

# Memory Usage
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

echo "Memory Usage: ${MEMORY_USAGE}%"

if [ "$MEMORY_USAGE" -gt "$MEMORY_THRESHOLD" ]; then
    echo "ALERT: Memory usage is above ${MEMORY_THRESHOLD}%!"
else
    echo "Memory usage is within normal limits."
fi

echo ""

# Disk Usage
DISK_USAGE=$(df / | awk 'NR==2 {gsub("%",""); print $5}')

echo "Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    echo "ALERT: Disk usage is above ${DISK_THRESHOLD}%!"
else
    echo "Disk usage is within normal limits."
fi

echo ""

# Running Processes
PROCESS_COUNT=$(ps -e --no-headers | wc -l)

echo "Running Processes: $PROCESS_COUNT"

echo ""
echo "========================================"
echo "Health monitoring completed."
echo "========================================"
