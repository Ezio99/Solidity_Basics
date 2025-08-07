// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18; // Stating version of solidity compiler to be used

import {SimpleStorage} from "contracts/SimpleStorage.sol";

//Inheritance
//AddFiveStorage is a child of SimpleStorage
contract AddFiveStorage is SimpleStorage {
    function sayHello() public pure returns (string memory) {
        return "Hello";
    }

    //override-Needs to be in child function signature to mention it is overriding a parent function
    //virtual - The base function needs to have virtual keyword in its signature to indicate it can be modified by a child contract
    function store(uint256 _favoriteNumber) public override {
        myFavoriteNumber = _favoriteNumber + 5;
    }
}
