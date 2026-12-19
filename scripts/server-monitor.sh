#!/usr/bin/env bash
set -euo pipefail
echo "$(date -Iseconds) host=$(hostname) load=$(awk '{print $1}' /proc/loadavg) root_used=$(df -h / | awk 'NR==2 {print $5}')"
