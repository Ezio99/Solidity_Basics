// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18; // Stating version of solidity compiler to be used


//Only importing this contract from the file
import {SimpleStorage} from "./SimpleStorage.sol";

contract StorageFactory{

    SimpleStorage[] public simpleStorageList;

    function createSimpleStorageContract() public{
        simpleStorageList.push(new SimpleStorage());
    }

    function sfStore(uint256 _index,uint256 _newSimpleStorageNumber) public{
        // To interact with a contract we need 2 things 
        //Address
        //ABI - Application Binary Interface (actually you just need the function selector)
        simpleStorageList[_index].store(_newSimpleStorageNumber);
    }

    function sfGet(uint256 _index) public view returns(uint256){
        return simpleStorageList[_index].retrieve();
    }
}