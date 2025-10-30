// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import {Test, console} from "forge-std/Test.sol";
import {SimpleBank} from "../src/SimpleBank.sol";

contract SimpleBankTest is Test {
    SimpleBank public bank;
    address public alice = address(0x1);
    address public bob = address(0x2);
    
    function setUp() public {
        bank = new SimpleBank();
        vm.deal(alice, 100 ether);
        vm.deal(bob, 100 ether);
    }
    
    function test_Deposit() public {
        vm.prank(alice);
        bank.deposit{value: 10 ether}();
        
        assertEq(bank.balances(alice), 10 ether);
        assertEq(bank.totalDeposits(), 10 ether);
    }
    
    function test_MultipleDeposits() public {
        vm.prank(alice);
        bank.deposit{value: 10 ether}();
        
        vm.prank(bob);
        bank.deposit{value: 5 ether}();
        
        assertEq(bank.balances(alice), 10 ether);
        assertEq(bank.balances(bob), 5 ether);
        assertEq(bank.totalDeposits(), 15 ether);
    }
    
    function test_Withdraw() public {
        vm.prank(alice);
        bank.deposit{value: 10 ether}();
        
        vm.prank(alice);
        bank.withdraw(3 ether);
        
        assertEq(bank.balances(alice), 7 ether);
        assertEq(bank.totalDeposits(), 7 ether);
    }
    
    function test_CannotWithdrawMoreThanBalance() public {
        vm.prank(alice);
        bank.deposit{value: 5 ether}();
        
        vm.prank(alice);
        vm.expectRevert("Insufficient balance");
        bank.withdraw(10 ether);
    }
    
    function test_CannotDepositZero() public {
        vm.prank(alice);
        vm.expectRevert("Must deposit some ETH");
        bank.deposit{value: 0}();
    }
    
    function test_DepositEmitsEvent() public {
        vm.prank(alice);
        
        vm.expectEmit(true, false, false, true);
        emit SimpleBank.Deposit(alice, 10 ether);
        
        bank.deposit{value: 10 ether}();
    }
    
    function testFuzz_Deposit(uint256 amount) public {
        amount = bound(amount, 1, 1000 ether);
        
        vm.deal(alice, amount);
        vm.prank(alice);
        bank.deposit{value: amount}();
        
        assertEq(bank.balances(alice), amount);
    }
}

