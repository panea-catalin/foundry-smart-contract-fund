-include .env

.PHONY: all test deploy

build :; forge build

test :; forge test

install :; forge install cyfrin/foundry-devops@0.2.2 --no-commit && forge install smartcontractkit/foundry-chainlink-toolkit --no-commit && forge install foundry-rs/forge-std@v1.8.2 --no-commit

remove :; rm -rf .gitmodules && rm -rf .git/modules/* && rm -rf lib

deploy-local :
	@forge script script/DeployFundMe.s.sol:DeployFundMe --rpc-url http://localhost:8545 --account defaultKey --broadcast -vvvv

deploy-sepolia :
	@forge script script/DeployFundMe.s.sol:DeployFundMe --rpc-url $(SEPOLIA_RPC_URL) --account sepolia-wallet --broadcast --verify -vvvv