// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol"; 

// Why is this a library and not abstract?
// Why not an interface?
library PriceConverter {
    // We could make this public, but then we'd have to deploy it
    function getPrice(address _priceFeed) internal view returns (int256) {
        // Sepolia ETH / USD Address
        // https://docs.chain.link/data-feeds/price-feeds/addresses
        AggregatorV3Interface priceFeed = AggregatorV3Interface(_priceFeed);
        (, int256 answer, , , ) = priceFeed.latestRoundData();
        // ETH/USD rate in 18 digit
        uint8 decimal = priceFeed.decimals();
        int256 usdEthPrice = answer *  int256(10 ** (18 - decimal));
        return usdEthPrice ;
    }

    // 1000000000
    function getConversionRate(
        uint256 ethAmount, AggregatorV3Interface _priceFeed
    ) internal view returns (uint256) {
        uint256 ethPrice = uint256(getPrice(address(_priceFeed)));
        uint256 ethAmountInUsd = (ethPrice * ethAmount) / 1000000000000000000;
        // the actual ETH/USD conversion rate, after adjusting the extra 0s.
        return ethAmountInUsd;
    }
}