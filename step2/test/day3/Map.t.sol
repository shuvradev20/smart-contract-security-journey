// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Test, console} from "../../lib/forge-std/src/Test.sol";
import {Map} from "../../src/day3/Map.sol";

contract MapTest is Test {
    Map public mapContract;

    function setUp() public {
        mapContract = new Map();
    }

    function testDefaultValues() public view {
        address randomUser = address(0x123);

        uint256 bal = mapContract.balances(randomUser);
        bool allowed = mapContract.isAllowed(randomUser);

        console.log("Default uint256 balance:", bal);
        console.log("Default bool isAllowed:", allowed);
    }
}