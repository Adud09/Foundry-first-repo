// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";

import {FundMe} from "../src/fundme.sol";

import {HelperConfig} from "./HelperConfig.s.sol";
import {checkScript} from "./myHelperConfig.s.sol";


contract DeployFundme is Script{

    function run() external returns (FundMe)   {

        checkScript helperConfig = new checkScript();
        address ethUsdAddress = helperConfig.ActiveChainConfig();
        vm.startBroadcast();
        FundMe fundMe = new FundMe(helperConfig.ActiveChainConfig());
        vm.stopBroadcast();
        return (fundMe);// we just returned the fundme address so it can be used on our test contract
    }

}