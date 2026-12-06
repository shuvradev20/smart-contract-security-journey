// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Test} from "forge-std/Test.sol";
import {Registry} from "../../src/day2/RegistryV2.sol";

contract RegistryTest is Test {
    Registry private registry;

    address private owner = address(this);
    address private alice = makeAddr("alice");
    address private bob = makeAddr("bob");

    event Registered(address indexed account, string name);
    event Suspended(address indexed account);

    function setUp() public {
        registry = new Registry();
    }

    function test_Register() public {
        vm.prank(alice);
        vm.expectEmit(true, false, false, true);
        emit Registered(alice, "Alice");

        registry.register("Alice");

        Registry.Entry memory entry = registry.getEntry(alice);
        assertEq(entry.name, "Alice");
        assertEq(uint256(entry.status), uint256(Registry.Status.Active));
        assertEq(entry.registeredAt, block.timestamp);
    }

    function test_Suspend() public {
        vm.prank(alice);
        registry.register("Alice");

        vm.expectEmit(true, false, false, false);
        emit Suspended(alice);

        registry.suspend(alice);

        Registry.Entry memory entry = registry.getEntry(alice);
        assertEq(uint256(entry.status), uint256(Registry.Status.Suspended));
        assertEq(uint256(registry.getStatus(alice)), uint256(Registry.Status.Suspended));
    }

    function test_RevertWhen_RegisterWithEmptyName() public {
        vm.prank(alice);
        vm.expectRevert(Registry.EmptyName.selector);
        registry.register("");
    }

    function test_RevertWhen_AlreadyRegistered() public {
        vm.startPrank(alice);
        registry.register("Alice");

        vm.expectRevert(abi.encodeWithSelector(Registry.AlreadyRegistered.selector, alice));
        registry.register("Alice Again");
        vm.stopPrank();
    }

    function test_RevertWhen_SuspendCalledByNonOwner() public {
        vm.prank(alice);
        registry.register("Alice");

        vm.prank(bob);
        vm.expectRevert(abi.encodeWithSelector(Registry.Unauthorized.selector, bob));
        registry.suspend(alice);
    }

    function test_RevertWhen_SuspendUnregisteredAccount() public {
        vm.expectRevert(abi.encodeWithSelector(Registry.NotRegistered.selector, alice));
        registry.suspend(alice);
    }

    function test_RevertWhen_SuspendAlreadySuspendedAccount() public {
        vm.prank(alice);
        registry.register("Alice");

        registry.suspend(alice);

        vm.expectRevert(abi.encodeWithSelector(Registry.AlreadySuspended.selector, alice));
        registry.suspend(alice);
    }

    function test_RevertWhen_SuspendedUserTriesToReRegister() public {
        vm.prank(alice);
        registry.register("Alice");

        registry.suspend(alice);

        vm.prank(alice);
        vm.expectRevert(abi.encodeWithSelector(Registry.AlreadyRegistered.selector, alice));
        registry.register("Alice New");
    }
}