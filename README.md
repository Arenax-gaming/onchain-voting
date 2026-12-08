# On-Chain Voting System

> A transparent on-chain voting system with weighted votes and tamper-proof results.

## Overview

**On-Chain Voting System** is a Web3 decentralized application built on Ethereum-compatible blockchains. This project leverages smart contracts to provide trustless, transparent, and decentralized functionality.

## Features

- Feature 1
- Feature 2
- Feature 3

## Architecture

```
onchain-voting/
├── contracts/           # Solidity smart contracts
│   └── OnChainVoting.sol
├── frontend/            # Web3 frontend (HTML/JS)
│   └── index.html
├── scripts/             # Deployment & interaction scripts
│   └── deploy.js
├── test/                # Smart contract tests
│   └── OnChainVoting.test.js
├── .gitignore
├── hardhat.config.js
├── package.json
└── README.md
```

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Smart Contracts | Solidity ^0.8.20 |
| Development Framework | Hardhat |
| Frontend | HTML5, Ethers.js, Web3.js |
| Testing | Chai, Mocha |
| Network | Ethereum / EVM-compatible |

## Installation

```bash
git clone https://github.com/Arenax-gaming/onchain-voting.git
cd onchain-voting
npm install
npx hardhat compile
npx hardhat test
```

## Smart Contract

The core contract `OnChainVoting` is located in `contracts/OnChainVoting.sol`.

## Deployment

```bash
npx hardhat run scripts/deploy.js --network localhost
npx hardhat run scripts/deploy.js --network goerli
```

## License

MIT License

## Links

- **Organization:** [Arenax-gaming](https://github.com/Arenax-gaming)
- **Repository:** [onchain-voting](https://github.com/Arenax-gaming/onchain-voting)

---

Built for the decentralized future.
