#!/usr/bin/env bash
#
# run_teleop.sh — Launch LeRobot teleoperation with preconfigured ports.
#
# Usage:
#   ./run_teleop.sh [LEADER_PORT]
#
# LEADER_PORT defaults to /dev/leader (symlink recommended).

set -euo pipefail

LEADER_PORT="${1:-/dev/leader}"

lerobot-teleoperate \
  --robot.type=so101_follower \
  --robot.port=/dev/ttyFOLLOWER \
  --robot.id=follower \
  --teleop.type=so101_leader \
  --teleop.port="${LEADER_PORT}" \
  --teleop.id=leader