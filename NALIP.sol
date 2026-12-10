// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// Generated with BitPulse
/// Self-contained ERC-20: no imports, ready to deploy as-is.
contract NaliPulse {
    string public name = "NaliPulse";
    string public symbol = "NALIP";
    uint8 public decimals = 18;
    uint256 public totalSupply;

    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    constructor(address recipient) {
        require(recipient != address(0), "ERC20: zero recipient");
        totalSupply = 1_000_000_000 * 10 ** uint256(decimals);
        balanceOf[recipient] = totalSupply;
        emit Transfer(address(0), recipient, totalSupply);
    }

    function transfer(address to, uint256 value) public returns (bool) {
        _transfer(msg.sender, to, value);
        return true;
    }

    function approve(address spender, uint256 value) public returns (bool) {
        allowance[msg.sender][spender] = value;
        emit Approval(msg.sender, spender, value);
        return true;
    }

    function transferFrom(address from, address to, uint256 value) public returns (bool) {
        require(allowance[from][msg.sender] >= value, "ERC20: allowance exceeded");
        allowance[from][msg.sender] -= value;
        _transfer(from, to, value);
        return true;
    }

    /// Burn your own tokens, removing them from supply.
    function burn(uint256 value) public {
        require(balanceOf[msg.sender] >= value, "ERC20: balance exceeded");
        balanceOf[msg.sender] -= value;
        totalSupply -= value;
        emit Transfer(msg.sender, address(0), value);
    }

    function _transfer(address from, address to, uint256 value) internal {
        require(to != address(0), "ERC20: zero address");
        require(balanceOf[from] >= value, "ERC20: balance exceeded");
        balanceOf[from] -= value;
        balanceOf[to] += value;
        emit Transfer(from, to, value);
    }
}
