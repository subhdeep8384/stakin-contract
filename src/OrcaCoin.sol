// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "../lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol";

contract OrcaCoin is ERC20 {
    address owner;
    address stakingContract;
    constructor(address _owner) ERC20("ORCA", "ORCA") {
        owner = _owner;
    }
    function updateStakingContract(address _stakingContract) public {
        require(
            msg.sender == owner,
            "only owner can chnage the staking contract address"
        );
        stakingContract = _stakingContract;
    }

    function mint(address _to, uint256 _amount) public {
        require(
            msg.sender == stakingContract,
            "Minting can be done by the staking contract only"
        );
        _mint(_to, _amount);
    }
}
