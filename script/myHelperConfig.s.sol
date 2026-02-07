// SPDX-License-Identifier: MIT

// we need a way 


pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {MockV3Aggregator} from "../test/mocks/mockV3Aggregator.sol";

contract checkScript is Script {


    constructor () {
        if (block.chainid == 11155111) {
            ActiveChainConfig = SepoliaChainAddress();
        } else {
            ActiveChainConfig = AnvilLocalChainAddress();
        }
    }

    struct ChainConfig {
        address priceFeed;
    }

    address public ActiveChainConfig;

    uint8 public constant DECIMALS=8;
    int256 public constant INITIAL_AMOUNT=2000e8;

    address priceFeed;


    function SepoliaChainAddress() public returns (address) {
        ChainConfig memory chainConfig = ChainConfig({priceFeed:0x694AA1769357215DE4FAC081bf1f309aDC325306});
        return chainConfig.priceFeed;
    }

    function AnvilLocalChainAddress() public returns (address ) {
        vm.startBroadcast();
        MockV3Aggregator MockPriceFeed = new MockV3Aggregator(DECIMALS,INITIAL_AMOUNT);
        vm.stopBroadcast();
        ChainConfig memory chainConfig = ChainConfig({priceFeed:address(MockPriceFeed)});
        return chainConfig.priceFeed;
    }
}