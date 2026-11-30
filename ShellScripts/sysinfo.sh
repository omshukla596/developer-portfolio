#!/bin/bash

# Author: Om Shukla

echo "======================================"
echo "System Information Report"
echo "Name: Om Shukla"
echo "Roll Number: 2601730339"
echo "Date: $(date)"
echo "======================================"

echo ""
echo "CPU Information:"
lscpu | grep -E "Model name|^CPU\(s\):"

echo ""
echo "Memory Information:"
free -h | awk 'NR==1 || NR==2 {print}'

echo ""
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo ""
echo "Report generated successfully."
