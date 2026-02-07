// SPDX-License-Identifier: MIT
// fund
//withdraw

pragma solidity ^0.8.19;

import {Script, console} from "forge-std/Script.sol";
import {FundMe} from "../src/fundme.sol";


contract FundFundMe is Script {

    uint256 SEND_VALUE = 0.1 ether;
    function fundfundMe(address mostRecentlyDeployed) public payable {
        vm.startBroadcast();
        FundMe(payable(mostRecentlyDeployed)).fund{value: SEND_VALUE}();
        vm.stopBroadcast();
        console.log("Funded FundMe contract with %s ETH", SEND_VALUE);       
    }

    function run() external {
        
        address mostRecentlyDeployed = address(0x34A1D3fff3958843C43aD80F30b94c510645C316);

        vm.startBroadcast();
        fundfundMe(mostRecentlyDeployed);
        vm.stopBroadcast();
    }
}

contract WithdrawFundMe is Script {    

    function withdrawfundMe(address mostRecentlyDeployed) public {
        vm.startBroadcast();
        FundMe(payable(mostRecentlyDeployed)).withdraw();
        vm.stopBroadcast();
        console.log("Withdrew from FundMe contract");
    }

    function run() external {
        
        address mostRecentlyDeployed = address(0x34A1D3fff3958843C43aD80F30b94c510645C316);

        vm.startBroadcast();
        withdrawfundMe(mostRecentlyDeployed);
        vm.stopBroadcast();
    }
    }