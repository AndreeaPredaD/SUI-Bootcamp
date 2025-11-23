
# Counter Smart Contract on Sui

## Package Deployment

* **Package ID:** `0xb858823d20ce0819ac45b2890a5ade5b0140271c6d6ee7b6b3dd0c83ccca241e`
* **Published by:** `0x67e91f4a93ff58c4acb37b6da5dd53b85c21a2b60b9df6ea18a1cbc59e238799`
* **Network:** Testnet

---

## Build Instructions

1. **Clone the repository** (if not already):

   ```bash
   git clone <your-repo-url>
   cd sui_projects/bootcamp/counter
   ```

2. **Check your Sui CLI version** (ensure ≥ 1.61.1):

   ```bash
   sui --version
   ```

3. **Build and publish the package**:

   ```bash
   sui client publish --gas-budget 20000000
   ```

4. **Create a new counter object**:

   ```bash
   DATE=$(date +%s)
   sui client call \
     --package 0xb858823d20ce0819ac45b2890a5ade5b0140271c6d6ee7b6b3dd0c83ccca241e \
     --module counter \
     --function create_counter \
     --args $DATE \
     --gas-budget 20000000
   ```

5. **Check your counter object**:

   ```bash
   sui client object <COUNTER_OBJECT_ID>
   ```

6. **Increment your counter**:

   ```bash
   sui client call \
     --package 0xb858823d20ce0819ac45b2890a5ade5b0140271c6d6ee7b6b3dd0c83ccca241e \
     --module counter \
     --function increment \
     --args <COUNTER_OBJECT_ID> \
     --gas-budget 20000000
   ```

---

## Implementation Overview

The **Counter** contract is a simple on-chain counter with ownership and basic events:

* **Counter struct:** Holds the `id`, `owner`, `value`, and `created_at` timestamp.
* **create_counter():** Creates a new counter object for the sender. Emits a `CounterCreatedEvent`.
* **increment():** Increments the counter value by 1. Only the owner can increment. Emits a `CounterIncrementedEvent`.
* **get_value():** Read-only function to get the current counter value.
* **Overflow & Ownership checks:**

  * Prevents incrementing beyond `u64::MAX`.
  * Ensures only the owner can increment their counter.

Events allow tracking on-chain state changes, while the modular structure separates creation and mutation logic.

---

## Unit Tests

The contract includes several unit tests in **`sources/Counter.move`** and in **`counter_tests` module**:

* **`test_checked_increment_value_from_tests_file`**: Checks that `checked_increment_value()` increments correctly.
* **`test_smoke_from_tests_file`**: Basic sanity check for addition.
* **`test_would_overflow`**: Verifies that `would_overflow()` correctly detects `u64::MAX` and zero.
* **`test_is_owner_u64`**: Tests the helper for ownership equality using numeric address aliases.

To run tests with the Sui CLI:

```bash
sui client move unit-test
```

---

## Example Events Output

After creating a counter:

```json
{
  "object_id": "0x1bc970b9daed54eafcaf10a5e968bd0339bbc58b189f49b3996aa64527bf4a46",
  "owner": "0x67e91f4a93ff58c4acb37b6da5dd53b85c21a2b60b9df6ea18a1cbc59e238799",
  "created_at": 1763917251
}
```

After incrementing:

```json
{
  "object_id": "0x1bc970b9daed54eafcaf10a5e968bd0339bbc58b189f49b3996aa64527bf4a46",
  "owner": "0x67e91f4a93ff58c4acb37b6da5dd53b85c21a2b60b9df6ea18a1cbc59e238799",
  "old": 0,
  "new": 1
}
```

Can be checked here in SuiVision:

https://testnet.suivision.xyz/account/0x67e91f4a93ff58c4acb37b6da5dd53b85c21a2b60b9df6ea18a1cbc59e238799?tab=Assets

---

This README now has **deployment info, build instructions, implementation details, and unit tests** 

