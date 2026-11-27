#!/usr/bin/env bash
# Restart a unit across a small batch, one at a time, waiting for peers between.
set -euo pipefail

hosts="${*:?usage: rolling-restart.sh host [host...]}"
for h in $hosts; do
  echo "restarting $h"
  ssh -o BatchMode=yes "node@$h" "sudo systemctl restart node"
  sleep 20
done
echo "done, verify peer counts with node-status.sh"
