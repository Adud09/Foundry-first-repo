// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../../src/fundme.sol";
import {DeployFundme} from "../../script/DeployFundme.s.sol";// imported the script contract so that it can automatically implemented changes made 

contract FundMeTest is Test {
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

    function testDemo() public {
        console.log("minimum USD:", fundme.MINIMUM_USD());
        assertEq(fundme.MINIMUM_USD(), 5e18);
    }

    function testOwnerIsMsgSender() public{
        console.log("Owner:", fundme.getOwner());
        console.log("Deployer address:", msg.sender);
        assertEq(fundme.getOwner(),address(msg.sender));
    }

    function testGetVersion() public{
        uint256 version = fundme.getVersion();
        console.log("Version:", version);
        assertEq(version, 4);
    }

    function testFundfailsWithoutEnoughETH() public {
        vm.expectRevert(); // this is use when you expect the call to revert
        fundme.fund();
    }

    function testFundUpdatesFundedDataStructure() public {
        vm.prank(alice); // this is use to change the msg.sender to alice
        fundme.fund{value: SEND_VALUE}();
        uint256 amountFunded = fundme.getAddressToAmountFunded(alice);
        assertEq(amountFunded, SEND_VALUE);
    }

    function testAddFundersToArrayOfFunders() public {
        vm.prank(alice); 
        fundme.fund{value: SEND_VALUE}();
        address User = fundme.getFunder(0);
        assertEq(alice, User);
    }

    modifier funds() {
        vm.prank(alice); 
        fundme.fund{value: SEND_VALUE}();
        _;
    }

    function testOnlyOwnerFunction() public funds {
        vm.prank(alice); 
        vm.expectRevert();
        fundme.withdraw();  
        
    }

    function testWithdrawWithSingleFunder() public funds {
        // arrange
        uint256 startingFundmeBalance = address(fundme).balance;
        uint256 startingOwnerBalance = fundme.getOwner().balance;

        // act 
        vm.prank(fundme.getOwner());
        fundme.withdraw();

        // assert 
        uint256 endingFundmeBalance = address(fundme).balance;
        uint256 endingOwnerBalance = fundme.getOwner().balance;

        assertEq(endingFundmeBalance, 0);
        assertEq(endingOwnerBalance, startingOwnerBalance + startingFundmeBalance);
    }

    function testWithdrawFromMultipleFunders() public {

        //arrange 
        uint160 numberOfFunders = 10;
        uint160 startingFundmeIndex = 1;

        for (uint160 i = startingFundmeIndex; i < numberOfFunders; i++) {
            hoax(address(i), SEND_VALUE);
            fundme.fund{value: SEND_VALUE}();

        }

        uint256 startingFundmeBalance = address(fundme).balance;
        uint256 startingOwnerBalance = fundme.getOwner().balance;

        //act
        vm.prank(fundme.getOwner());
        fundme.withdraw();


        console.log(tx.gasprice);
        console.log( gasleft());
        //assert
        uint256 endingFundmeBalance = address(fundme).balance;
        uint256 endingOwnerBalance = fundme.getOwner().balance;

        assertEq(endingFundmeBalance, 0);
        assertEq(startingFundmeBalance + startingOwnerBalance,endingOwnerBalance);
    }



    function testcheapWithdrawFromMultipleFunders() public {

        //arrange 
        uint160 numberOfFunders = 10;
        uint160 startingFundmeIndex = 1;

        for (uint160 i = startingFundmeIndex; i < numberOfFunders; i++) {
            hoax(address(i), SEND_VALUE);
            fundme.fund{value: SEND_VALUE}();

        }

        uint256 startingFundmeBalance = address(fundme).balance;
        uint256 startingOwnerBalance = fundme.getOwner().balance;

        //act
        vm.prank(fundme.getOwner());
        fundme.Cheaperwithdraw();


        console.log(tx.gasprice);
        console.log( gasleft());
        //assert
        uint256 endingFundmeBalance = address(fundme).balance;
        uint256 endingOwnerBalance = fundme.getOwner().balance;

        assertEq(endingFundmeBalance, 0);
        assertEq(startingFundmeBalance + startingOwnerBalance,endingOwnerBalance);
    }

}