// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract MathCheck {
    uint8 public a;
    uint8 public b;

    function check() public returns (uint8) {
        a = 255;
        return a + 1;
    }

    function unCheck() public returns(uint8) {
        b = 255;
        unchecked {
            return b + 1;
        }
    }
}