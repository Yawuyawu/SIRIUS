async function main() {
  const SIRIUS = await ethers.getContractFactory("SIRIUS");
  const sirius = await SIRIUS.deploy();
  await sirius.waitForDeployment();
  console.log("SIRIUS deployed to:", await sirius.getAddress());
}
main();
