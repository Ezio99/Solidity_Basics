// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18; // Stating version of solidity compiler to be used


//Library class
import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";


//Cant have state variables and all functions have to be marked internal
library PriceConverter{

        address private constant ETHTOUSD = 0x694AA1769357215DE4FAC081bf1f309aDC325306;


       function getPrice() public view returns (uint256) {
        // We want to get the ETH to USD price using Chainlink's price feed.
        // The contract address for the ETH/USD feed on Sepolia is:
        // 0x694AA1769357215DE4FAC081bf1f309aDC325306
        // This address points to a deployed contract that implements the Chainlink AggregatorV3Interface.
        //Note: The contract is not calling any api, oracle clients are updating this contract with values and we get the latest value when we call it import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

        // We use the interface as an ABI and pass in the address:
        // AggregatorV3Interface priceFeed = AggregatorV3Interface(0x694...5306);

        // This lets us call methods like latestRoundData() to get the price.
        // The logic is already on-chain; we're just interacting with it via the interface.
        // ABI (Basically list of functions a contract offers)
        AggregatorV3Interface priceFeed = AggregatorV3Interface(ETHTOUSD);
        (, int256 price, , , ) = priceFeed.latestRoundData();
        //Solidity does not work with decimal places out of the box
        //Price has 8 decimal places(Given in the repo function or we can call the function to find out) while msg.value has 18
        // e.g. price = 322134000000 = $3221.34
        //322134000000 * 1e10(1 × 10¹⁰) = 3221340000000000000000
        return uint256(price * 1e10);
    }

    function getConversionRate(uint256 ethAmount)
        public
        view
        returns (uint256)
    {
        //1ETH
        //2000_000000000000000000 (scaled to 18 decmal places)
        uint256 ethPrice = getPrice();
        // 1eth USD value * amount of eth sent (3 ETH)
        //(2000_000000000000000000  * 3_000000000000000000)/10^18 = 6000_000000000000000000
        //6000_000000000000000000 → $6000 with 18 decimals
        uint256 ethAmountInUsd = (ethPrice * ethAmount) / 1e18;
        return ethAmountInUsd;
    }

    function getPriceFeedVersion() private view returns (uint256) {
        return AggregatorV3Interface(ETHTOUSD).version();
    }

}