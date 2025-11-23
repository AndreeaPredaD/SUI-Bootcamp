#!/usr/bin/env bash
set -euo pipefail

# Integration helper script to run example calls against a published package.
# This script does not attempt to discover object IDs automatically in every
# CLI/version combination; it helps run calls and suggests commands to list
# objects so you can paste the object id when required.
#
# Usage:
#   ./scripts/integration_run_calls.sh <PACKAGE_ID> --owner-account <ALIAS|ADDRESS> [--other-account <ALIAS|ADDRESS>]
# Example:
#   ./scripts/integration_run_calls.sh 0xabc... --owner-account rotated-key --other-account other-key

PACKAGE_ID=${1:-}
if [ -z "$PACKAGE_ID" ]; then
  echo "Usage: $0 <PACKAGE_ID> --owner-account <ALIAS|ADDRESS> [--other-account <ALIAS|ADDRESS>]"
  exit 2
fi

OWNER_ACCOUNT=""
OTHER_ACCOUNT=""

shift
while [ $# -gt 0 ]; do
  case "$1" in
    --owner-account) OWNER_ACCOUNT="$2"; shift 2 ;;
    --other-account) OTHER_ACCOUNT="$2"; shift 2 ;;
    *) echo "Unknown arg: $1"; exit 2 ;;
  esac
done

echo "PACKAGE_ID: $PACKAGE_ID"
echo "OWNER_ACCOUNT: ${OWNER_ACCOUNT:-<none>}"
echo "OTHER_ACCOUNT: ${OTHER_ACCOUNT:-<none>}"

echo
echo "1) Create a counter as owner (this will transfer the new object to the owner)."
echo "Running example create call (signed by owner) --- output will include transaction digest/effects."
if [ -n "$OWNER_ACCOUNT" ]; then
  sui client call --package "$PACKAGE_ID" --module counter --function create_counter --args 42 --gas-budget 100000 --account "$OWNER_ACCOUNT" 2>&1 | tee create-output.txt || true
else
  sui client call --package "$PACKAGE_ID" --module counter --function create_counter --args 42 --gas-budget 100000 2>&1 | tee create-output.txt || true
fi

echo
echo "2) Find the created object id."
echo "Run the following command and locate the Counter object id in the output (type will include 'counter::Counter'):
  sui client objects <OWNER_ADDRESS_OR_ACTIVE>
If you used an alias for --account, you can get the address with 'sui keytool list' or make the alias active and run the above command."

echo
echo "3) Once you have the created object id, run the increment tests:" 
echo "  # increment as owner (should succeed)"
echo "  sui client call --package $PACKAGE_ID --module counter --function increment --args <OBJECT_ID> --gas-budget 100000 --account $OWNER_ACCOUNT"
echo
echo "  # increment as non-owner (should abort with E_NOT_OWNER)")
echo "  sui client call --package $PACKAGE_ID --module counter --function increment --args <OBJECT_ID> --gas-budget 100000 --account $OTHER_ACCOUNT"

echo
echo "Note: replace <OBJECT_ID> above with the actual object id you found from 'sui client objects'."
