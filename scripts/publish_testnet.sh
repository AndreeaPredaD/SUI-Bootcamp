#!/usr/bin/env bash
set -euo pipefail

echo "Publish Counter package to network (Testnet by default)."

NETWORK=${1:-testnet}
echo "Using network: $NETWORK"

cd "$(dirname "$0")/.." || exit 2

echo "Running sui client publish..."
# Use positional package path (sui client publish expects the package path as a positional arg)
# Adjust gas budget and flags as needed. Defaults to Testnet.
sui client publish . --gas-budget 1000000

echo "Publish complete. Save the package ID from the CLI output."
