#!/bin/bash

# Yield Optimizer Script using DefiLlama free API

set -euo pipefail

while [[ $# -gt 0 ]]; do
  case $1 in
    --action) ACTION="$2"; shift 2 ;;
    --chain)  CHAIN="$2";  shift 2 ;;
    --min_apr) MIN_APR="$2"; shift 2 ;;
    *) echo "Unknown arg: $1"; echo "Usage: $0 --action scan_yields --chain <chain> [--min_apr <num>]"; exit 1 ;;
  esac
done

CHAIN=${CHAIN:-ethereum}
MIN_APR=${MIN_APR:-5.0}

if [ -z "${ACTION:-}" ]; then
  echo "Error: --action required"
  exit 1
fi

case "$ACTION" in
  scan_yields)
    URL="https://yields.llama.fi/pools?chain=${CHAIN}&apy_gt=${MIN_APR}"
    RESPONSE=$(curl -s -m 15 "$URL" || echo "")
    ;;
  *)
    echo "{\"error\": \"Action not supported: ${ACTION}\"}"
    exit 1
    ;;
esac

if [ -z "$RESPONSE" ]; then
  echo "{\"error\": \"DefiLlama API failed (timeout/network)\"}"
  exit 1
fi

# Sort top 5 by APY descending (jq preferred)
if command -v jq >/dev/null; then
  echo "$RESPONSE" | jq '[.data[] | select(.tvlUsd > 1000000) | {pool: .pool, project: .project, apy: .apy, tvlUsd: .tvlUsd}] | sort_by(.apy) | reverse | .[:5]'
else
  echo "$RESPONSE"
fi
