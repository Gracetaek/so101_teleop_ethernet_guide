#!/usr/bin/env bash
#
# run_socat.sh — Launch socat to create a local PTY that forwards to the Pi’s ser2net port.
#
# Usage:
#   ./run_socat.sh [PI_IP] [PI_PORT]
#
# Default Pi IP is 192.168.10.86 and default port is 15000.

set -euo pipefail

PI_IP="${1:-192.168.10.86}"
PI_PORT="${2:-15000}"

echo "Starting socat to forward to ${PI_IP}:${PI_PORT}..."

sudo socat -d -d \
  PTY,link=/dev/ttyFOLLOWER,raw,echo=0,mode=666 \
  TCP:${PI_IP}:${PI_PORT}