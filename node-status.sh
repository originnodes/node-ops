#!/usr/bin/env bash
# One-shot health summary of a validator host.
set -uo pipefail

host="${1:?usage: node-status.sh <host>}"
port="${P2P_PORT:-30333}"

echo "== $host =="
if timeout 3 bash -c "</dev/tcp/$host/$port" 2>/dev/null; then
  echo "p2p $port: reachable"
else
  echo "p2p $port: CLOSED"
fi

curl -sS -m 5 "http://$host:9615/metrics" \
  | awk "/substrate_block_height|substrate_libp2p_peers|substrate_finalized_head/ {print}"

ssh -o BatchMode=yes -o ConnectTimeout=5 "node@$host" \
  "systemctl is-active node; df -h /var/lib | tail -1" 2>/dev/null || echo "ssh: unavailable"
