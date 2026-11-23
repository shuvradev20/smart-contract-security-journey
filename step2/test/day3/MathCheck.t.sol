// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Test, console} from "../../lib/forge-std/src/Test.sol";
import {MathCheck} from "../../src/day3/MathCheck.sol";

contract MathCheckTest is Test {
    MathCheck public myContract;

    function setUp() public {
        myContract = new MathCheck();
    }

    function testUncheckedWrap() public {
        uint8 res = myContract.unCheck();
        assertEq(res, 0);
    }

    function testCheckedRevert() public {
        vm.expectRevert();
        myContract.check();
    }
}