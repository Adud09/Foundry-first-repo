// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../../src/fundme.sol";
import {DeployFundme} from "../../script/DeployFundme.s.sol";// imported the script contract so that it can automatically implemented changes made 
import {FundFundMe, WithdrawFundMe} from "../../script/interaction.s.sol";

contract FundMeTestIntergration is Test {
    FundMe fundme; 
    DeployFundme deployer; // we just make a variable for for the imported script contract
    address public  alice = makeAddr("alice");
    uint256 public constant STARTING_BALANCE = 10 ether; 
    uint256 public constant SEND_VALUE = 1 ether;


    function setUp() external {
       deployer = new DeployFundme(); // we just deployed the imported script contract and the contract on it is fundme Contract
       fundme = deployer.run(); // now that the fundme contract is being deployed we added the address to the contract variable 
       vm.deal(alice, STARTING_BALANCE);
    }

    function testUserCanFundAndWithdraw() public {
        FundFundMe fundFundMe = new FundFundMe();
        fundFundMe.fundfundMe{value: SEND_VALUE}(address(fundme));

        console.log("FundMe contract balance after funding:", address(fundme).balance);

        WithdrawFundMe withdrawFundMe = new WithdrawFundMe();
        withdrawFundMe.withdrawfundMe(address(fundme));
        console.log("FundMe contract balance after withdraw:", address(fundme).balance);

        assertEq(address(fundme).balance, 0);

        console.log("msg.sender:", msg.sender);
        console.log("owner:", fundme.getOwner());
    }
}