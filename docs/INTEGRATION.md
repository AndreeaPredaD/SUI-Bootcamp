# Integration / Test Instructions

These steps show how to publish and run simple transactions to exercise the `Counter` module.

1) Build the package

```bash
cd /home/apreda/sui_projects/bootcamp/counter
sui move build
```

2) Publish to a network (Testnet example)

```bash
# Ensure your CLI is configured for testnet and your wallet has funds
sui client publish --path . --gas-budget 1000000

# Note the package id printed in the CLI output, e.g. 0x123... .
```

3) Create a counter

After publishing, call the `create_counter` function. Replace `<PACKAGE_ID>` and `<WALLET>` as needed.

```bash
# Example (replace placeholders):
sui client call --package <PACKAGE_ID> --module counter --function create_counter \
  --args <WALLET_ADDRESS> <CREATION_TIMESTAMP> --gas-budget 10000

# If the CLI on your machine uses different argument ordering, run `sui client --help` to adapt.
```

4) Increment the counter

```bash
# Use the object ID of the created Counter (returned from create_counter or visible in explorer)
sui client call --package <PACKAGE_ID> --module counter --function increment \
  --args <OBJECT_ID> --gas-budget 10000
```

5) Read the counter value

```bash
# You can use `sui client read` or inspect the object via explorer to view fields
sui client read --object <OBJECT_ID>
```

Notes
- CLI flags and command names may vary between Sui versions; if a command above errors, run `sui client --help`.
- The `create_counter` function in this package expects a `creation_ts` u64 (unix seconds) as an argument.
