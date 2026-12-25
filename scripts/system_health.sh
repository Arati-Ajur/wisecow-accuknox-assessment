#!/bin/bash

echo "=================================="
echo "       SYSTEM HEALTH REPORT"
echo "=================================="

# CPU usage
CPU=$(vmstat 1 2 | tail -1 | awk '{print 100-$15}')

# Memory usage
MEMORY=$(free | awk '/Mem:/ {printf "%.2f", $3/$2 * 100}')

# Disk usage
DISK=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

# Running processes
PROCESSES=$(ps -e --no-headers | wc -l)

echo "CPU Usage:       ${CPU}%"
echo "Memory Usage:    ${MEMORY}%"
echo "Disk Usage:      ${DISK}%"
echo "Running Processes: ${PROCESSES}"

echo "=================================="

if (( $(echo "$CPU > 80" | bc -l) )); then
    echo "WARNING: High CPU usage!"
fi

if (( $(echo "$MEMORY > 80" | bc -l) )); then
    echo "WARNING: High Memory usage!"
fi

if [ "$DISK" -gt 80 ]; then
    echo "WARNING: High Disk usage!"
fi

echo "System health check completed."
