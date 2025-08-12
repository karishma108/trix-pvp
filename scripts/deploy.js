const hre = require("hardhat");

async function main() {
  const [deployer] = await hre.ethers.getSigners();

  console.log("Deploying contracts with:", deployer.address);

  // Deploy GameToken
  const GameToken = await hre.ethers.getContractFactory("GameToken");
  const gameToken = await GameToken.deploy();
  await gameToken.deployed();
  console.log("GameToken deployed to:", gameToken.address);

  // USDT mock for testing (can use an existing address on testnet)
  const USDT = await hre.ethers.getContractFactory("GameToken"); // using GameToken as mock
  const usdt = await USDT.deploy();
  await usdt.deployed();

  // Deploy TokenStore
  const TokenStore = await hre.ethers.getContractFactory("TokenStore");
  const tokenStore = await TokenStore.deploy(usdt.address, gameToken.address);
  await tokenStore.deployed();
  console.log("TokenStore deployed to:", tokenStore.address);

  // Deploy PlayGame
  const PlayGame = await hre.ethers.getContractFactory("PlayGame");
  const playGame = await PlayGame.deploy(gameToken.address);
  await playGame.deployed();
  console.log("PlayGame deployed to:", playGame.address);

  // Link TokenStore to GameToken
  await gameToken.setTokenStore(tokenStore.address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
