require("@nomiclabs/hardhat-ethers");

module.exports = {
  solidity: "0.8.20",
  networks: {
    bsc: {
      url: "https://bsc-dataseed1.binance.org/",
      accounts: ["0x36b377d2e2668128606a691f5f135802369d7ddfae943d92a859a5076d058736"]
    }
  }
};
