# Setup instructions for Counter DApp

Prerequisites:

- Sui CLI installed and configured (`sui --version`)
- Rust toolchain (recommended: installed via `rustup`)
- Node.js and npm (for optional frontend)

Install Rust (recommended):

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source $HOME/.cargo/env
rustup default stable
```

Install Node.js (example using NodeSource on Ubuntu):

```bash
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs
```

Verify tools:

```bash
sui --version
rustc --version
cargo --version
node --version
npm --version
```

Build the Move package:

```bash
cd /home/apreda/sui_projects/bootcamp/counter
sui move build
```

Publish to Testnet (when ready):

```bash
# Make sure your wallet is configured and funded for Testnet
sui client publish --path . --gas-budget 1000000
```

After publishing, record the package ID reported by the CLI for your submission.
