#!/usr/bin/env bash
set -euo pipefail

echo "Checking developer environment for Counter DApp..."

cmd_exists() { command -v "$1" >/dev/null 2>&1; }

if cmd_exists sui; then
  echo "sui: $(sui --version)"
else
  echo "sui: not found"
fi

if cmd_exists rustc; then
  echo "rustc: $(rustc --version)"
else
  echo "rustc: not found - install via 'curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh'"
fi

if cmd_exists cargo; then
  echo "cargo: $(cargo --version)"
fi

if cmd_exists node; then
  echo "node: $(node --version)"
else
  echo "node: not found"
fi

if cmd_exists npm; then
  echo "npm: $(npm --version)"
fi

echo "\nTo build the Move package run:"
echo "  cd $(dirname "$0")/.."
echo "  sui move build"

exit 0
