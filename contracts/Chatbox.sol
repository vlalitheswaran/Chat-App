// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Chatbox {

    //user struct
    struct user{
        string name;
        friend[] friendList;
    }

    struct friend{
        address pubkey;
        string name;
    }
    struct message{
        address sender;
        uint256 timestamp;
        string msg;
    }

    mapping(address => user) userList;
    mapping(bytes32 => message[]) allMessages;

    //check if user exists

    function checkUserExists(address pubkey) public view returns (bool){
        return bytes(userList[pubkey].name).length > 0;
    }

    //create account

    function createAccount(string calldata name) external{
        require(checkUserExists(msg.sender) == false, "User already exists");
        require(bytes(name).length > 0, "Name is required");

        userList[msg.sender].name = name;
    }
    
    //get username

    function getUsername(address pubkey) external view returns (string memory){
        require(checkUserExists(pubkey), "User does not exist");
        return userList[pubkey].name;
    }

    // add message

    function addMessage(string calldata msg) external{
        require(checkUserExists(msg.sender), "User does not exist");
        allMessages[msg.sender].push(message(msg.sender, block.timestamp, msg));
    }

    // get messages

    function getMessages(address pubkey) external view returns (message[] memory){
        return allMessages[pubkey];
    }

}