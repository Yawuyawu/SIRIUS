// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
contract SIRIUS {
    string public name = "SIRIUS"; string public symbol = "SRS"; uint8 public decimals = 18;
    uint256 public totalSupply = 1000000 * 10**18; mapping(address => uint256) public balanceOf;
    event Transfer(address indexed from, address indexed to, uint256 value);
    constructor() { balanceOf[msg.sender] = totalSupply; emit Transfer(address(0), msg.sender, totalSupply); }
    function transfer(address to, uint256 amount) public returns (bool) {
        require(balanceOf[msg.sender] >= amount, "Solde insuffisant");
        balanceOf[msg.sender] -= amount; balanceOf[to] += amount; emit Transfer(msg.sender, to, amount); return true;
    }
}
