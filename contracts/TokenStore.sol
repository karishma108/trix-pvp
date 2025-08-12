// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./GameToken.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract TokenStore is Ownable {
    IERC20 public usdt;
    GameToken public gameToken;
    uint256 public constant RATE = 1e18; // 1 USDT = 1 GT

    constructor(address _usdt, address _gameToken) Ownable(msg.sender) {
        usdt = IERC20(_usdt);
        gameToken = GameToken(_gameToken);
    }

    function buyGT(uint256 usdtAmount) external {
        require(usdt.transferFrom(msg.sender, address(this), usdtAmount), "USDT transfer failed");
        gameToken.mint(msg.sender, usdtAmount * 1e18);
    }
}
