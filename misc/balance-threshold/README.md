# Balance Threshold Trap (example)

This is a minimal Drosera Trap example that monitors the ETH balance of a target address and flags an incident if any collected snapshot is below a configured threshold.

## Files
- `BalanceThresholdTrap.sol` — Solidity trap contract.

## How it works
1. `collect()` returns the target address and its current ETH balance encoded as bytes.
2. `shouldRespond(bytes[] calldata data)` receives an array of previous `collect()` outputs and returns `(true, bytes)` when any `balance < threshold`. The returned bytes are `abi.encode(target, balance, index)`.

## Quick local test (recommended)
You can test this inside a Foundry trap project (use `forge init -t drosera-network/trap-foundry-template`), then copy `BalanceThresholdTrap.sol` into `src/` and run `forge build`.
