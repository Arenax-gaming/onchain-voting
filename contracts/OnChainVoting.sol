// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

/// @title On-Chain Voting System
/// @notice Transparent on-chain voting with token-weighted votes
contract OnChainVoting {
    IERC20 public votingToken;

    struct Ballot { uint256 id; string title; string description; uint256 startTime; uint256 endTime; uint256 yesVotes; uint256 noVotes; bool finalized; bool anonymous; }
    struct VoteRecord { uint256 weight; uint8 choice; uint256 timestamp; }

    mapping(uint256 => Ballot) public ballots;
    mapping(uint256 => mapping(address => VoteRecord)) public votes;
    mapping(uint256 => mapping(address => bool)) public hasVoted;

    uint256 public ballotCount;
    uint256 public constant MIN_HOLDING = 1e18;

    event BallotCreated(uint256 indexed id, string title, bool anonymous);
    event VoteCast(uint256 indexed ballotId, address voter, uint8 choice, uint256 weight);
    event BallotFinalized(uint256 indexed id, bool passed);

    constructor(address _votingToken) { votingToken = IERC20(_votingToken); }

    function createBallot(string memory title, string memory description, uint256 duration, bool anonymous) external returns (uint256) {
        ballotCount++;
        ballots[ballotCount] = Ballot(ballotCount, title, description, block.timestamp, block.timestamp + duration, 0, 0, false, anonymous);
        emit BallotCreated(ballotCount, title, anonymous);
        return ballotCount;
    }

    function castVote(uint256 ballotId, uint8 choice) external {
        Ballot storage b = ballots[ballotId];
        require(block.timestamp >= b.startTime && block.timestamp <= b.endTime, "Not active");
        require(!hasVoted[ballotId][msg.sender], "Already voted");
        require(choice <= 1, "Invalid choice");
        uint256 weight = votingToken.balanceOf(msg.sender);
        require(weight >= MIN_HOLDING, "Insufficient tokens");
        votes[ballotId][msg.sender] = VoteRecord(weight, choice, block.timestamp);
        hasVoted[ballotId][msg.sender] = true;
        if (choice == 0) b.noVotes += weight; else b.yesVotes += weight;
        emit VoteCast(ballotId, msg.sender, choice, weight);
    }

    function finalizeBallot(uint256 ballotId) external {
        Ballot storage b = ballots[ballotId];
        require(block.timestamp > b.endTime, "Not ended");
        require(!b.finalized, "Already finalized");
        b.finalized = true;
        emit BallotFinalized(ballotId, b.yesVotes > b.noVotes);
    }

    function getResults(uint256 ballotId) external view returns (uint256, uint256, bool) {
        Ballot storage b = ballots[ballotId];
        return (b.yesVotes, b.noVotes, b.finalized ? b.yesVotes > b.noVotes : false);
    }
}
