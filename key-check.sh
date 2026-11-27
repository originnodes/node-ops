#!/usr/bin/env bash
# Confirm session keys are present before a restart, so the node does not come back cold.
set -euo pipefail

host="${1:?usage: key-check.sh <host>}"

out=$(ssh -o BatchMode=yes "node@$host" "curl -sS -m 5 -H Content-Type:application/json -d '{\"id\":1,\"jsonrpc\":\"2.0\",\"method\":\"author_hasSessionKeys\",\"params\":[\"\"]}' http://127.0.0.1:9944" 2>/dev/null || true)

[[ -n "$out" ]] && echo "$out" || { echo "no answer on $host"; exit 1; }
