// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Test} from "forge-std/Test.sol";
import {TodoList} from "../../src/day2/TodoListV2.sol";

contract TodoListTest is Test {
    TodoList private todoList;

    event TaskCreated(uint256 indexed taskId, string description);
    event TaskCompleted(uint256 indexed taskId);
    event TaskRemoved(uint256 indexed taskId);

    function setUp() public {
        todoList = new TodoList();
    }

    function test_CreateTask() public {
        vm.expectEmit(true, false, false, true);
        emit TaskCreated(0, "Audit smart contract");

        uint256 taskId = todoList.createTask("Audit smart contract");

        assertEq(taskId, 0);
        assertEq(todoList.getTaskCount(), 1);

        TodoList.Task memory task = todoList.getTask(0);
        assertEq(task.description, "Audit smart contract");
        assertFalse(task.completed);
    }

    function test_CompleteTask() public {
        todoList.createTask("Write Foundry tests");

        vm.expectEmit(true, false, false, false);
        emit TaskCompleted(0);

        todoList.completeTask(0);

        TodoList.Task memory task = todoList.getTask(0);
        assertTrue(task.completed);
    }

    function test_RemoveTask_EmitsEvent() public {
        todoList.createTask("Task 0");

        vm.expectEmit(true, false, false, false);
        emit TaskRemoved(0);

        todoList.removeTask(0);
        assertEq(todoList.getTaskCount(), 0);
    }

    function test_RevertWhen_CompleteTaskWithInvalidId() public {
        vm.expectRevert(abi.encodeWithSelector(TodoList.InvalidTaskId.selector, 0));
        todoList.completeTask(0);
        todoList.createTask("Only task");
        vm.expectRevert(abi.encodeWithSelector(TodoList.InvalidTaskId.selector, 1));
        todoList.completeTask(1);
    }

    function test_RevertWhen_RemoveTaskWithInvalidId() public {
        vm.expectRevert(abi.encodeWithSelector(TodoList.InvalidTaskId.selector, 0));
        todoList.removeTask(0);
        todoList.createTask("Task 0");
        todoList.createTask("Task 1");

        vm.expectRevert(abi.encodeWithSelector(TodoList.InvalidTaskId.selector, 2));
        todoList.removeTask(2);
    }

    function test_RevertWhen_AccessingOldIndexAfterRemoval() public {
        todoList.createTask("Task 0");
        todoList.createTask("Task 1");

        todoList.removeTask(0);

        vm.expectRevert(abi.encodeWithSelector(TodoList.InvalidTaskId.selector, 1));
        todoList.completeTask(1);
    }


    function test_RemoveTask_SwapAndPopOrderAndLength() public {
        todoList.createTask("Task A");
        todoList.createTask("Task B");
        todoList.createTask("Task C");
        todoList.completeTask(2);

        assertEq(todoList.getTaskCount(), 3);
        todoList.removeTask(0);

        assertEq(todoList.getTaskCount(), 2);

        TodoList.Task memory index0 = todoList.getTask(0);
        TodoList.Task memory index1 = todoList.getTask(1);

        assertEq(index0.description, "Task C");
        assertTrue(index0.completed);

        assertEq(index1.description, "Task B");
        assertFalse(index1.completed);
    }

    function test_RemoveTask_LastElementPreservesOrder() public {
        todoList.createTask("Task A");
        todoList.createTask("Task B");
        todoList.createTask("Task C");
        todoList.removeTask(2);

        assertEq(todoList.getTaskCount(), 2);
        assertEq(todoList.getTask(0).description, "Task A");
        assertEq(todoList.getTask(1).description, "Task B");
    }
}