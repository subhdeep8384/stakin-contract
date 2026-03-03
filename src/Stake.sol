// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "../lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol";

interface IOrcaCoin {
    function mint(address _to, uint256 amount) external;
}
contract Stake {
    IOrcaCoin public orca;
    address public owner;
    mapping(address => uint256) public stakedAmount;
    mapping(address => uint256) public stakeTime;

    uint public rewardRate = 1e18;
    constructor(address _owner, address _orca) {
        owner = _owner;
        orca = IOrcaCoin(_orca);
    }

    function stake() public payable {
        require(
            msg.value > 0,
            "Please make sure you are staking more than 0 ETH"
        );
        stakedAmount[msg.sender] += msg.value;
        stakeTime[msg.sender] = block.timestamp;
    }
    function withdraw(uint256 _amount) external {
        require(_amount > 0, "Amount must be greater than 0");
        require(_amount <= stakedAmount[msg.sender], "Insufficient balance");

        stakedAmount[msg.sender] -= _amount;

        (bool success, ) = payable(msg.sender).call{value: _amount}("");
        require(success, "ETH transfer failed");
    }
    function redeemReward() external {
        require(stakedAmount[msg.sender] > 0 && stakeTime[msg.sender] > 0);
        uint256 timeStaked = block.timestamp - stakeTime[msg.sender];
        uint256 reward = timeStaked * rewardRate;
        orca.mint(msg.sender, reward);
    }

    function chnageOrcaCoinAddress(address _orcaCoinAddress) public {
        require(
            owner == msg.sender,
            "Only owner of the contract can change the orca coin address"
        );
        orca = IOrcaCoin(_orcaCoinAddress);
    }
}
