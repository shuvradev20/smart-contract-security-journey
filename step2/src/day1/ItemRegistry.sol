// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

// === ItemRegistry Specification ===

// [Data & Functions]
// - State: Ekta Item struct (string name, uint256 value) ebong private Item[] items array.
// - add(name, value): Notun Item array-te push korbe.
// - get(i): i index-er Item memory copy return korbe.
// - update(i, newValue): Storage pointer use kore i index-er value update korbe.

// [3 Behavior Rules - Contract ki korbe]
// 1. Index Rule: add() call korle notun item-er index hobe push korar ঠিক ager items.length.
// 2. Isolation Rule: update() call korle shudhu oi item-er 'value' bodlabe; 'name' ba onno index-er item-e kono change hobe na.
// 3. Guard Rule: get() ba update()-e index i >= items.length hole custom error OutOfBounds() diye revert korbe.

// [3 Design Decisions - Edge-case rule]
// 1. Events: Ei version-e add() ba update() hole kono event emit kora hobe na.
// 2. Access Control: Contract-ta permissionless — jekono address add() ebong update() call korte parbe (owner restriction nei).
// 3. Empty Name: add("", 100) diye khali string name dileo sheta valid dhora hobe, revert korbe na.

contract ItemRegistry {
    error OutOfBounds();

    struct Item {
        string name;
        uint256 value;
    }

    Item[] private items;

    function add(string calldata name, uint256 value) external returns (uint256) {
        uint256 index = items.length;
        items.push(Item({name: name, value: value}));
        return index;
    }

    function get(uint256 i) external view returns (Item memory) {
        if (i >= items.length) revert OutOfBounds();
        return items[i];
    }

    function update(uint256 i, uint256 newValue) external {
        if (i >= items.length) revert OutOfBounds();
        Item storage item = items[i];
        item.value = newValue;
    }
}
