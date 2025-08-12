// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./GameToken.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract PlayGame is Ownable {
    GameToken public gameToken;

    struct Match {
        address player1;
        address player2;
        uint256 stakeAmount;
        bool completed;
    }

    mapping(uint256 => Match) public matches;

    address public apiGateway;

    modifier onlyApiGateway() {
        require(msg.sender == apiGateway, "Only API Gateway can call this");
        _;
    }

    constructor(address _gameToken) Ownable(msg.sender) {
        gameToken = GameToken(_gameToken);
    }

    function setApiGateway(address _gateway) external onlyOwner {
        apiGateway = _gateway;
    }

    function startMatch(uint256 matchId, address opponent, uint256 stakeAmount) external {
        require(matches[matchId].player1 == address(0), "Match exists");

        gameToken.transferFrom(msg.sender, address(this), stakeAmount);
        gameToken.transferFrom(opponent, address(this), stakeAmount);

        matches[matchId] = Match({
            player1: msg.sender,
            player2: opponent,
            stakeAmount: stakeAmount,
            completed: false
        });
    }

    function submitResult(uint256 matchId, address winner) external onlyApiGateway {
        Match storage m = matches[matchId];
        require(!m.completed, "Match already completed");
        require(winner == m.player1 || winner == m.player2, "Invalid winner");

        uint256 total = m.stakeAmount * 2;
        gameToken.transfer(winner, total);
        m.completed = true;
    }
}
