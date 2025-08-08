// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import {RuoYanCoin} from "../src/RuoYanCoin.sol";

contract RuoYanCoinTest is Test {
    
    RuoYanCoin public ryc;
    address owner = vm.addr(1);
    address user  = vm.addr(2);

    function setUp() public {
        ryc = new RuoYanCoin(owner);
        vm.deal(owner, 10 ether);   
    }

    function testSuccessIfOwnerMint() public {
        vm.startPrank(owner);
        ryc.mint(10 ether);
        vm.stopPrank();
        assertEq(ryc.balanceOf(owner), 10 ether);
    }

    function testRevertIfUserMint() public {
        vm.startPrank(user);
        vm.expectRevert();
        ryc.mint(10 ether);
        vm.stopPrank();
        assertEq(ryc.balanceOf(user), 0 ether);
    }

    function testSuccessIfOwnerBurn() public {
        vm.startPrank(owner);
        ryc.mint(10 ether);
        vm.stopPrank();
        assertEq(ryc.balanceOf(owner), 10 ether);

        vm.startPrank(owner);
        ryc.burn(5 ether);
        vm.stopPrank();
        assertEq(ryc.balanceOf(owner), 5 ether);
    }

    function testRevertIfUserBurn() public {
        vm.startPrank(owner);
        ryc.mint(10 ether);
        vm.stopPrank();
        assertEq(ryc.balanceOf(owner), 10 ether);

        vm.startPrank(user);
        vm.expectRevert();
        ryc.burn(5 ether);
        vm.stopPrank();

        assertEq(ryc.balanceOf(owner), 10 ether);
        assertEq(ryc.balanceOf(user), 0 ether);
    }

}