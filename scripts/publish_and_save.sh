#!/usr/bin/env bash
set -euo pipefail

# Publish the Move package to the configured network (Testnet by default)
# Usage: ./scripts/publish_and_save.sh [--account ALIAS] [--gas GAS]

ACCOUNT=""
GAS=${2:-1000000}
if [ "$1" == "--account" ]; then
  ACCOUNT="$2"
  GAS=${3:-1000000}
fi

echo "Publishing package (network: Testnet by default)"
echo "Account: ${ACCOUNT:-<default active account>}"
echo "Gas budget: $GAS"

CMD=(sui client publish . --gas-budget "$GAS")
if [ -n "$ACCOUNT" ]; then
  CMD+=(--account "$ACCOUNT")
fi

echo "Running: ${CMD[*]}"
"${CMD[@]}" 2>&1 | tee publish-output.txt

echo
echo "Publish finished. If successful, inspect 'publish-output.txt' for the transaction digest and package id." 
echo "If parsing is needed you can paste the relevant lines here and I will extract package id + digest for you."
