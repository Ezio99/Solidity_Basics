// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18; // Stating version of solidity compiler to be used


contract FallbackExample{
    uint256 public result;


    //Special function
    //The receive function is executed on a call to the contract with empty calldata and not triggering any specific function. 
    // This is the function that is executed on plain Ether transfers (e.g. via .send() or .transfer()).
    receive() external payable { 
        result=1;
    }


    //Also a special function
    //Its triggered when there is some call data in the transaction but no specific function is specified to be triggered.
    //Doc - The fallback function is executed on a call to the contract if none of the other functions match the given function signature, 
    // or if no data was supplied at all and there is no receive Ether function. 
    // The fallback function always receives data, but in order to also receive Ether it must be marked payable.
    fallback() external payable {
        result =2;
     }
}