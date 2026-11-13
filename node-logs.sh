#!/usr/bin/env bash
# Tail the unit log for one host with a bounded line count.
set -euo pipefail

host="${1:?usage: node-logs.sh <host> [lines]}"
lines="${2:-200}"

ssh -o BatchMode=yes "node@$host" "sudo journalctl -u node -n $lines --no-pager"
