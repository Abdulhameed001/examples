// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.12;

/// A tiny Drosera Trap that monitors an address' ETH balance and reports an incident
/// if any collected snapshot shows the balance below a configured threshold.

import {ITrap} from "drosera-contracts/interfaces/ITrap.sol";

struct CollectOutput {
    address target;
    uint256 balance; // wei
}

contract BalanceThresholdTrap is ITrap {
    address public target;
    uint256 public threshold;

    constructor(address _target, uint256 _threshold) {
        target = _target;
        threshold = _threshold;
    }

    function collect() external view returns (bytes memory) {
        return abi.encode(CollectOutput({ target: target, balance: target.balance }));
    }

    function shouldRespond(bytes[] calldata data) external view returns (bool, bytes memory) {
        for (uint256 i = 0; i < data.length; i++) {
            CollectOutput memory out = abi.decode(data[i], (CollectOutput));
            if (out.balance < threshold) {
                return (true, abi.encode(out.target, out.balance, i));
            }
        }
        return (false, bytes(""));
    }
}
