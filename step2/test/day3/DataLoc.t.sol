// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Test, console} from "../../lib/forge-std/src/Test.sol";
import {DataLoc} from "../../src/day3/DataLoc.sol";

contract DataLocTest is Test {
    DataLoc public myContract;

    function setUp() public {
        myContract = new DataLoc();
    }

    function testDataLocations() public {
        uint256 memVal = myContract.changeMemory();
        assertEq(memVal, 999);
        assertEq(myContract.nums(0), 10);
        console.log("After memory:", myContract.nums(0));

        myContract.changeStorage();
        assertEq(myContract.nums(0), 999);
        console.log("After storage:", myContract.nums(0));
    }

    function testCalldataGas() public view {
        uint256[] memory input = new uint256[](100);
        input[0] = 42;

        uint256 g2 = gasleft();
        uint256 resCall = myContract.readCalldata(input);
        uint256 callGas = g2 - gasleft();
        
        uint256 g1 = gasleft();
        uint256 resMem = myContract.readMemory(input);
        uint256 memGas = g1 - gasleft();

       assertEq(resMem, 42);
       assertEq(resCall, 42);

       console.log("Memory gas:", memGas);
       console.log("Calldata gas:", callGas);
    }
}
