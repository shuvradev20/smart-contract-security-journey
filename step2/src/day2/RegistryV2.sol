// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Registry {
    enum Status {
        Unregistered,
        Active,
        Suspended
    }

    struct Entry {
        string name;
        Status status;
        uint256 registeredAt;
    }

    error Unauthorized(address caller);
    error EmptyName();
    error AlreadyRegistered(address account);
    error NotRegistered(address account);
    error AlreadySuspended(address account);

    event Registered(address indexed account, string name);
    event Suspended(address indexed account);

    address public immutable i_owner;
    mapping(address account => Entry entry) private s_entries;

    constructor() {
        i_owner = msg.sender;
    }

    function register(string calldata name) external {
        if (bytes(name).length == 0) {
            revert EmptyName();
        }
        if (s_entries[msg.sender].status != Status.Unregistered) {
            revert AlreadyRegistered(msg.sender);
        }

        s_entries[msg.sender] = Entry({
            name: name,
            status: Status.Active,
            registeredAt: block.timestamp
        });

        emit Registered(msg.sender, name);
    }

    function suspend(address account) external {
        if (msg.sender != i_owner) {
            revert Unauthorized(msg.sender);
        }

        Status currentStatus = s_entries[account].status;
        if (currentStatus == Status.Unregistered) {
            revert NotRegistered(account);
        }
        if (currentStatus == Status.Suspended) {
            revert AlreadySuspended(account);
        }

        s_entries[account].status = Status.Suspended;

        emit Suspended(account);
    }

    function getEntry(address account) external view returns (Entry memory) {
        return s_entries[account];
    }

    function getStatus(address account) external view returns (Status) {
        return s_entries[account].status;
    }
}