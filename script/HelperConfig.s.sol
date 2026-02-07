//  1. Deploy mock contracts when we are on a local anvil chain
//  2. Keep track of contract addresses across different chains
// Sepolia ETH/USD Price 
// mainnet ETH/USD Price

// SPDX-License-Identifier: MIT


pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {MockV3Aggregator} from "../test/mocks/mockV3Aggregator.sol";

contract HelperConfig  is Script {

    struct NetworkConfig {  // this is a struct and the only reason we use struct here is only if we need to add many data in it or return many data
        address priceFeed; // this is the variable that we would to add the contract addrees

    }
    
    NetworkConfig public activeNetworkConfig; // thhis is the variable that old a singular struct data in it 
    uint8 public constant DECIMALS=8;
    int256 public constant INITIAL_AMOUNT=2000e8;



    constructor() { // the constructor is use because it is executed at deploy time so it can easily notice the block-chain-id
        if (block.chainid == 11155111) { 
            activeNetworkConfig = getSepoliaCOnfig();
        } else {
            activeNetworkConfig = getLocalNetworkConfig();
        }
    }

    function getSepoliaCOnfig() public pure returns (NetworkConfig memory) { // this give sepolia contract address
        NetworkConfig memory sepoliaConfig = NetworkConfig({priceFeed: address(0x694AA1769357215DE4FAC081bf1f309aDC325306)});
        return sepoliaConfig;
    }

    function getLocalNetworkConfig() public  returns (NetworkConfig memory) { // this give the local chain or Anvil mock contract 
        if (activeNetworkConfig.priceFeed != address(0)) {
            return activeNetworkConfig;
        }

        vm.startBroadcast(); // so we deployed the mock address so we can return the data
        MockV3Aggregator mockPriceFeed = new MockV3Aggregator(DECIMALS, INITIAL_AMOUNT);
        vm.stopBroadcast();

        NetworkConfig memory localConfig = NetworkConfig({priceFeed: address(mockPriceFeed)});
        return localConfig;
    }
}