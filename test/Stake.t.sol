// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {Stake} from "../src/Stake.sol";
import {OrcaCoin} from "../src/OrcaCoin.sol";

contract StakeTest is Test {
    Stake stake;
    OrcaCoin orca;
    receive() external payable {}
    address orcaCoinAddress = 0x0000000000000000000000000000000000000000;
    function setUp() public {
        stake = new Stake(address(this), orcaCoinAddress);
        orca = new OrcaCoin(address(this));
    }

    function test_stake() public {
        stake.stake{value: 1 ether}();
        assertEq(stake.stakedAmount(address(this)), 1 ether);
        assert(stake.stakeTime(address(this)) > 0);
    }

    function test_withdraw() public {
        stake.stake{value: 2 ether}();
        vm.prank(address(this));
        stake.withdraw(1 ether);
        assert(stake.stakedAmount(address(this)) == 1 ether);
    }

    function test_redeemreward() public {
        stake.stake{value: 2 ether}();
        vm.warp(block.timestamp + 1 days);
        stake.redeemReward();
        assertGt(orca.balanceOf(address(this)), 0);
    }
}
