.PHONY: test deployA

-include .env

test:
	 forge test


deployA:
	forge script script/DeployFundme.s.sol:DeployFundme --broadcast -vvvv

deployS:
	forge script script/DeployFundme.s.sol:DeployFundme --rpc-url $(SEPOLIA_URL) --private-key $(PRIVATE_KEY)  --broadcast --verify --etherscan-api-key $(ETHERSCAN_API_KEY) -vvvv
