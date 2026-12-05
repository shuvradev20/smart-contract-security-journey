// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Test} from "forge-std/Test.sol";
import {ItemRegistry} from "../../src/day1/ItemRegistry.sol";

contract ItemRegistryTest is Test {
    ItemRegistry public registry;

    function setUp() public {
        registry = new ItemRegistry();
    }

    function test_AddAndGetReturnsSameData() public {
        uint256 firstIndex = registry.add("Sword", 100);
        assertEq(firstIndex, 0);

        ItemRegistry.Item memory item = registry.get(firstIndex);
        assertEq(item.name, "Sword");
        assertEq(item.value, 100);
    }

    function test_UpdateAndGetNewValue() public {
        uint256 idx = registry.add("Armor", 500);
        registry.update(idx, 100);
        ItemRegistry.Item memory item = registry.get(idx);
        assertEq(item.value, 100);
        assertEq(item.name, "Armor");
    }

    function test_RevertWhen_GetOutOfBounds() public {
        vm.expectRevert(ItemRegistry.OutOfBounds.selector);
        registry.get(0);

        registry.add("Potion", 50);
        vm.expectRevert(ItemRegistry.OutOfBounds.selector);
        registry.get(1);
    }

    function test_RevertWhen_UpdateOutOfBounds() public {
        vm.expectRevert(ItemRegistry.OutOfBounds.selector);
        registry.update(0, 123);
        vm.expectRevert(ItemRegistry.OutOfBounds.selector);
        registry.update(1, 200);
    }

    function test_UpdateIsolatesOtherItems() public {
        registry.add("Sword", 100);
        registry.add("Sheild", 250);

        registry.update(1, 999);
        assertEq(registry.get(1).value, 999);
        assertEq(registry.get(0).name, "Sword");
        assertEq(registry.get(0).value, 100);
    }

    function test_RevertWhen_UpdateAtExactLengthOnNonEmpty() public {
        registry.add("Sword", 100);
        registry.add("Shield", 250);
        
        vm.expectRevert(ItemRegistry.OutOfBounds.selector);
        registry.update(2, 500);
    }
}
