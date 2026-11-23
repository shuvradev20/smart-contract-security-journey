// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract DataLoc {
    uint256[] public nums;

    constructor() {
        nums.push(10);
    }

    function changeMemory() public returns (uint256) {
        uint256[] memory temp = nums;
        temp[0] = 999;
        return temp[0];
    }

    function changeStorage() public {
        uint256[] storage ptr = nums;
        ptr[0] = 999;
    }

    function readMemory(uint256[] memory arr) external pure returns (uint256){
        return arr[0];
    }

    function readCalldata(uint256[] calldata arr) external pure returns (uint256){
        return arr[0];
    }
}