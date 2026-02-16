# FundMe — Foundry Smart Contract

## Description

This project implements a funding smart contract that accepts ETH contributions only if they meet a minimum USD value based on a Chainlink price feed. It demonstrates price feed integration, custom errors, ownership restrictions, withdrawal patterns, and deployment scripting using Foundry.

The project includes helper configuration for selecting price feeds depending on network, mock feeds for local development, and scripts for funding and withdrawing from the contract.

---

## Requirements

* Foundry
* Git
* Make (optional)
* RPC endpoint access for testnet deployment

Install Foundry:

```bash
curl -L https://foundry.paradigm.xyz | bash
foundryup
```

---

## Setup

Clone repository and install dependencies:

```bash
git clone git@github.com:panea-catalin/foundry-smart-contract-fund.git
cd foundry-smart-contract-fund
make install
```

Environment configuration:

Create `.env`

```
SEPOLIA_RPC_URL=<rpc_url>
```

Import wallet keys:

```
cast wallet import defaultKey --interactive
cast wallet import sepolia-wallet --interactive
```

Start local node when testing locally:

```bash
anvil
```

---

## Commands

Build contracts:

```bash
make build
```

Run tests:

```bash
make test
```

Deploy contract:

```bash
forge script script/DeployFundMe.s.sol \
--rpc-url $SEPOLIA_RPC_URL \
--account sepoliaKey \
--broadcast
```

OR

```bash
make deploy-spolia
```

Deploy locally:

```bash
forge script script/DeployFundMe.s.sol \
--rpc-url http://localhost:8545 \
--account defaultKey \
--broadcast
```

OR

```bash
make deploy-local
```

---

## Interacting with the Contract (Foundry Tools)

Set environment variables:

```bash
export CONTRACT_ADDRESS=0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512
export RPC_URL=http://localhost:8545
```

Fund contract:

```bash
cast send $CONTRACT_ADDRESS \
"fund()" \
--value 0.01ether \
--rpc-url $RPC_URL \
--account defaultKey
```

Check contribution amount:

```bash
cast call $CONTRACT_ADDRESS \
"getAddressToAmountFunded(address)(uint256)" \
0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266 \
--rpc-url $RPC_URL
```

Read owner address:

```bash
cast call $CONTRACT_ADDRESS \
"getOwner()(address)" \
--rpc-url $RPC_URL
```

Withdraw funds (owner only):

```bash
cast send $CONTRACT_ADDRESS \
"withdraw()" \
--rpc-url $RPC_URL \
--account defaultKey
```

Get price feed version:

```bash
cast call $CONTRACT_ADDRESS \
"getVersion()(uint256)" \
--rpc-url $RPC_URL
```

---

## License

MIT License
