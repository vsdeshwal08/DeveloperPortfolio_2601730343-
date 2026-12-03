#!/usr/bin/env bash
# Author: Visvender Singh Deshwal
# Description: Generates a formatted system information report.

set -euo pipefail

STUDENT_NAME="Visvender Singh Deshwal"
ROLL_NUMBER="2601730343"
CURRENT_DATE="$(date '+%Y-%m-%d %H:%M:%S %Z')"

echo "============================================================"
echo "System Information Report"
echo "Name: ${STUDENT_NAME} | Roll No: ${ROLL_NUMBER} | Date: ${CURRENT_DATE}"
echo "============================================================"
echo ""

echo "--- CPU Information ---"
if command -v lscpu >/dev/null 2>&1; then
  CPU_MODEL="$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
  CPU_CORES="$(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
else
  CPU_MODEL="$(awk -F: '/model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo)"
  CPU_CORES="$(grep -c '^processor' /proc/cpuinfo)"
fi
echo "CPU Model : ${CPU_MODEL}"
echo "CPU Cores : ${CPU_CORES}"
echo ""

echo "--- Memory Usage ---"
if command -v free >/dev/null 2>&1; then
  free -h | awk 'NR==2 {printf "Total RAM : %s\nUsed RAM  : %s\nAvail RAM : %s\n", $2, $3, $7}'
else
  awk '
    /MemTotal:/     { total = $2 / 1024 / 1024 }
    /MemAvailable:/ { avail = $2 / 1024 / 1024 }
    /MemFree:/      { free  = $2 / 1024 / 1024 }
    END {
      if (avail == 0) avail = free
      used = total - avail
      printf "Total RAM : %.2f GiB\nUsed RAM  : %.2f GiB\nAvail RAM : %.2f GiB\n", total, used, avail
    }
  ' /proc/meminfo
fi
echo ""

echo "--- Top 3 Processes by CPU Usage ---"
if ps aux --sort=-%cpu >/dev/null 2>&1; then
  ps aux --sort=-%cpu | head -n 4
else
  # Fallback for environments (e.g. Git Bash / MSYS2) where ps does not support --sort
  ps aux | head -n 4
fi
echo ""

echo "============================================================"
echo "Report generated successfully."
echo "============================================================"
