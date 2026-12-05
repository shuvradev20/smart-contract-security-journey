// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Test, stdError} from "forge-std/Test.sol";

import {Counter} from "../../src/day1/Counter.sol";

contract CounterTest is Test {
    Counter public counter;
    uint256 public constant INITIAL_VALUE = 10;

    function setUp() public {
        counter = new Counter(INITIAL_VALUE);
    }

    function test_IncrementIncreasesByOne() public {
        counter.increment();
        assertEq(counter.count(), INITIAL_VALUE + 1);
    }

    function test_DecrementDecreasesByOne() public {
        counter.decrement();
        assertEq(counter.count(), INITIAL_VALUE - 1);
    }

    function test_RevertWhen_DecrementAtZero() public {
        Counter zeroCounter = new Counter(0);
        vm.expectRevert(Counter.Counter__Zero.selector);
        zeroCounter.decrement();
    }

    function test_ResetSetsCountToZero() public {
        counter.reset();
        assertEq(counter.count(), 0);
    }

    function test_RevertWhen_IncrementOverflows() public {
        Counter maxCounter = new Counter(type(uint256).max);
        vm.expectRevert(stdError.arithmeticError);
        maxCounter.increment();
    }
}
