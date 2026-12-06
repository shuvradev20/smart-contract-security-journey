// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract TodoList {
    struct Task {
        string description;
        bool completed;
    }

    error InvalidTaskId(uint256 taskId);

    event TaskCreated(uint256 indexed taskId, string description);
    event TaskCompleted(uint256 indexed taskId);
    event TaskRemoved(uint256 indexed taskId);

    Task[] private s_tasks;

    function createTask(string calldata description) external returns (uint256 taskId) {
        taskId = s_tasks.length;
        s_tasks.push(Task({description: description, completed: false}));

        emit TaskCreated(taskId, description);
    }

    function completeTask(uint256 taskId) external {
        if (taskId >= s_tasks.length) {
            revert InvalidTaskId(taskId);
        }

        s_tasks[taskId].completed = true;

        emit TaskCompleted(taskId);
    }

    function removeTask(uint256 taskId) external {
        uint256 length = s_tasks.length;
        if (taskId >= length) {
            revert InvalidTaskId(taskId);
        }

        uint256 lastIndex = length - 1;
        if (taskId != lastIndex) {
            s_tasks[taskId] = s_tasks[lastIndex];
        }
        s_tasks.pop();

        emit TaskRemoved(taskId);
    }

    function getTask(uint256 taskId) external view returns (Task memory) {
        if (taskId >= s_tasks.length) {
            revert InvalidTaskId(taskId);
        }
        return s_tasks[taskId];
    }

    function getTaskCount() external view returns (uint256) {
        return s_tasks.length;
    }

    function getAllTasks() external view returns (Task[] memory) {
        return s_tasks;
    }
}