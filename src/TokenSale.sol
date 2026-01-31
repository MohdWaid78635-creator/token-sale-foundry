// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IERC20 {
    function transfer(address to, uint amount) external returns (bool);
    function balanceOf(address user) external view returns (uint);
}


contract TokenSale {
   

    address public owner;
    IERC20 public saleToken;
    uint public pricePerToken;
    uint public hardCap;
    uint public deadline;
    uint public totalRaised;

    mapping(address => uint) public ethContributed;

    constructor(
        address _owner,
        address _saleToken,
        uint _pricePerToken,
        uint _hardCap,
        uint _deadlineDays
    ) {
        owner = _owner;
        saleToken = IERC20(_saleToken);
        pricePerToken = _pricePerToken;
        hardCap = _hardCap;
        deadline = block.timestamp + (_deadlineDays * 1 days);
    }

    function buyToken() external payable {
        require(block.timestamp < deadline, "ended");
        require(msg.value > 0, "zero");
        require(totalRaised + msg.value <= hardCap, "cap");

        uint tokenAmount = msg.value * pricePerToken;
        totalRaised += msg.value;
        ethContributed[msg.sender] += msg.value;

        require(saleToken.transfer(msg.sender, tokenAmount), "transfer failed");
    }
}
