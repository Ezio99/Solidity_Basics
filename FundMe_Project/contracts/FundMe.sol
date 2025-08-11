// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18; // Stating version of solidity compiler to be used

import {PriceConverter} from "FundMe_Project/contracts/PriceConverter.sol";

//Get funds from users
//Withdraw funds
//Set a min funding value in USD

//Custom error
error notOwner();

contract FundMe {
    // That’s a Solidity “using for” directive. It attaches all functions of the PriceConverter library that take a uint256 as their first parameter
    // to the uint256 type itself—so you can call them like methods.

    // Without using:
    // PriceConverter.getConversionRate(msg.value);

    // With using PriceConverter for uint256;
    // msg.value.getConversionRate();
    using PriceConverter for uint256;

    uint256 public val = 1;

    //Scaling to price feed
    //constant- Cant be changed once created
    //reduces gas required by not requiring a storage spot (during compilation the compiler replaces all spots that use the const with the actual value)
    uint256 public constant MIN_USD = 5 * 1e18;


    //Chain link for sepolia chain
    address public ETHTOUSD = 0x694AA1769357215DE4FAC081bf1f309aDC325306;

    address[] public funders;
    mapping(address => uint256) public addressToAmountFund;

    //Immutable is similar to constant except it can only be set within constructor
    address public immutable i_owner;

    constructor() {
        i_owner = msg.sender;
    }

    function fund() public payable {
        //value is in wei
        require(
            msg.value.getConversionRate() >= MIN_USD,
            "didnt send enough ETH"
        );
        funders.push(msg.sender);
        addressToAmountFund[msg.sender] =
            addressToAmountFund[msg.sender] +
            msg.value;
    }

    function withdraw() public onlyOwner {
        for (
            uint256 funderIndex = 0;
            funderIndex < funders.length;
            funderIndex++
        ) {
            address funder = funders[funderIndex];
            addressToAmountFund[funder] = 0;
        }
        funders = new address[](0);

        // 3 different ways to send ether or native blockchain currency
        // transfer and send are capped at 2300 gas (normal transfer takes around 2100)
        //transfer - Auto reverts if fail
        // payable(msg.sender) = payable address
        payable(msg.sender).transfer(address(this).balance);
        //send - similar to transfer except returns boolean
        bool sendSuccess = payable(msg.sender).send(address(this).balance);
        //Manually revert
        require(sendSuccess, "Send failed");
        //call - Lets us call any function (Not calling anything thats why ("")), but here we are just sending ether
        //dataReturned - any data returned by the function we called, none here
        // (bool callSuccess,bytes memory  dataReturned) = payable(msg.sender).call{value: address(this).balance }("");
        //Recommended way
        (bool callSuccess, ) = payable(msg.sender).call{
            value: address(this).balance
        }("");
        require(callSuccess, "Send failed");
    }

    //Payable functions in Solidity are functions that let a smart contract accept Ether
    function fundSample() public payable {
        //value is in wei
        //revert undoes any actions that have been made and sends remaining gas back
        //so if we send less than 1eth val changes back to its original value
        // Even if we revert a txn, the txn still uses gas so its better to revert earlier than to let more computations use more gas
        //If a transaction reverts, is defined as failed
        val += 1;
        require(msg.value > 1e18, "didnt send enough ETH"); // 1e18=1ETH
    }

    //Functions marked with this modifier will first execute this before executing the actual function
    //So to enforce the withdraw function to only allow owner we can add this modifier to the function and any other function that requires this
    modifier onlyOwner() {
        require(msg.sender == i_owner, "Only owner feature");
        //A new way of doing the require and is more gas efficient
        if (msg.sender != i_owner) {
            revert notOwner();
        }

        //Placeholder for rest of the function
        _;
        //If place holder was the first line of modifier, the function would execute first then the modifier condition
    }

    //What happens if someone tries to send this contract Eth without using the actual fund function? - Check FallBackExample.sol

    receive() external payable {
        fund();
    }

    fallback() external payable {
        fund();
    }
}
