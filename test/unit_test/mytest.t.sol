// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../../src/fundme.sol";
import {DeployFundme} from "../../script/DeployFundme.s.sol";// imported the script contract so that it can automatically implemented changes made 


contract myNewTest is Test {
    FundMe fundme;
    DeployFundme deployer;
    address alice = makeAddr("alice");
    uint256 INITIALBALANCE = 79228162514 ether;

    function setUp() external virtual {
        deployer = new DeployFundme();
        fundme = deployer.run();
        vm.deal(alice,INITIALBALANCE);
    }

    function testMINIMUM() public  {
        console.log ("minimum: ", fundme.MINIMUM_USD());
        assertEq(fundme.MINIMUM_USD(), 5e18);
    }

    function testOwner() public {
        console.log ("deployer:", fundme.getOwner());
        console.log ("Signe:", msg.sender);

        assertEq(fundme.getOwner(),msg.sender);
    }

    function testVersion() public {
        console.log ("version:", fundme.getVersion());
        assertEq( fundme.getVersion(), 4);
    }

    function testSendEtherWithoutEnoughEther() public {
        vm.expectRevert();
        fundme.fund();
    }

    function testCallWithFundAndMAping () public {

        vm.prank(alice);
        fundme.fund{value:INITIALBALANCE}();

        uint256 Amount = fundme.getAddressToAmountFunded(alice);

        console.log("spender:",alice);
        assertEq(Amount,INITIALBALANCE);

    }

    function testCallWithFundWithArray() public {
        vm.prank(alice);
        fundme.fund{value:INITIALBALANCE}();

        address index = fundme.getFunder(0);

        console.log("index:", index);

        assertEq(index, alice);
    }


    function testOnlyOwnerCanWith() public {
        vm.prank(alice);
        vm.expectRevert();
        fundme.withdraw();
    }


    modifier fundss() {
        vm.prank(alice);
        fundme.fund{value:INITIALBALANCE}(); 
        _;       
    } 

    function testwithdrawSingle() public fundss{
        uint256 initialContractbalances = address(fundme).balance;
        console.log ("Contract initialBalances: ",initialContractbalances);
        uint256 intialOwnerBalances  = fundme.getOwner().balance;
        console.log ("Contract intialOwnerBalances: ",intialOwnerBalances );

        vm.prank(fundme.getOwner());
        fundme.withdraw();

        uint256 laterContractbalance = address(fundme).balance;
        console.log ("Contract laterContractbalance: ",laterContractbalance );
        uint256 laterOwnerBalance  = fundme.getOwner().balance;
        console.log ("Contract laterOwnerBalance: ",laterOwnerBalance );

        assertEq (laterContractbalance, 0);
        assertEq (laterOwnerBalance, initialContractbalances + intialOwnerBalances );
        
    }


    function testWwithMultiple() public {


        for (uint160 i=1; i < 10; i++){
            hoax(address(i), INITIALBALANCE);
            fundme.fund{value:INITIALBALANCE}();
            console.log("Funder: ", address(i));
        }

        uint256 initialContractbalances = address(fundme).balance;
        console.log ("Contract initialBalances: ",initialContractbalances);
        uint256 intialOwnerBalances  = fundme.getOwner().balance;
        console.log ("Contract intialOwnerBalances: ",intialOwnerBalances );

        vm.prank(fundme.getOwner());
        fundme.withdraw();

        uint256 laterContractbalance = address(fundme).balance;
        console.log ("Contract laterContractbalance: ",laterContractbalance );
        uint256 laterOwnerBalance  = fundme.getOwner().balance;
        console.log ("Contract laterOwnerBalance: ",laterOwnerBalance );

        assertEq (laterContractbalance, 0);
        assertEq (laterOwnerBalance, initialContractbalances + intialOwnerBalances );



    }
}