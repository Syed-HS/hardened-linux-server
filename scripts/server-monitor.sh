#!/usr/bin/env bash
set -euo pipefail
# Logs ISO timestamp, hostname, 1-minute load average, and root filesystem usage
echo "$(date -Iseconds) host=$(hostname) load=$(awk '{print $1}' /proc/loadavg) root_used=$(df -h / | awk 'NR==2 {print $5}')"
