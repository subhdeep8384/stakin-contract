// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {OrcaCoin} from "../src/OrcaCoin.sol";

contract OrcaCoinTest is Test {
    OrcaCoin orcacoin;

    function setUp() public {
        orcacoin = new OrcaCoin(address(this));
    }

    function test_TotalSupply() public view {
        assert(orcacoin.totalSupply() == 0);
    }

    function test_Mint() public {
        orcacoin.updateStakingContract(address(this));
        vm.prank(address(this));
        orcacoin.mint(0xeD5b4Dc4DA48c56E6983A584c98cBE47C123f1B9, 500);
        assertEq(
            orcacoin.balanceOf(0xeD5b4Dc4DA48c56E6983A584c98cBE47C123f1B9),
            500
        );
    }

    function test_Revert_If_Not_mint() public {
        vm.expectRevert("Minting can be done by the staking contract only");
        orcacoin.mint(0xeD5b4Dc4DA48c56E6983A584c98cBE47C123f1B9, 300);
    }
}
