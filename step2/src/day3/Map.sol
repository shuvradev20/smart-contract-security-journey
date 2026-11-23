// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Map {
    mapping(address => uint256) public balances;
    mapping(address => bool) public isAllowed;
}