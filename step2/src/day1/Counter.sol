// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Counter {
    uint256 public count;

    error Counter__Zero();

    constructor(uint256 _initialCount) {
        count = _initialCount;
    }

    function increment() external {
        ++count;
    }

    function decrement() external {
        if (count == 0) revert Counter__Zero();

        unchecked {
            --count;
        }
    }

    function reset() external {
        count = 0;
    }
}
