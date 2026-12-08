const { ethers } = require("hardhat");

async function main() {
  console.log("Deploying OnChainVoting...");

  const Factory = await ethers.getContractFactory("OnChainVoting");
  const contract = await Factory.deploy();
  await contract.deployed();

  console.log("OnChainVoting deployed to:", contract.address);
}

main().then(() => process.exit(0)).catch((error) => { console.error(error); process.exit(1); });
