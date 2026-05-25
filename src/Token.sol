// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.19;

contract ManualToken {
    mapping(address => uint256) balances;

    function name() public pure returns (string memory) {
        return "Manual Token";
    }

    function totalSupply() public pure returns (uint256) {
        return 100 ether;
    }

    function decimals() public pure returns (uint8) {
        return 18;
    }

    function balanceOf(address account) public view returns (uint256) {
        return balances[account];
    }

    function transfer(address to, uint256 amount) public returns (bool) {
        require(balances[msg.sender] >= amount, "Not enough balance");
        uint256 previousBalances = balances[msg.sender] + balances[to];
        balances[msg.sender] -= amount;
        balances[to] += amount;
        require(balances[msg.sender] + balances[to] == previousBalances);
        return true;
    }

    // getter function
    function checkNameOfToken(
        string memory nameofToken
    ) public pure returns (string memory) {
        return nameofToken;
    }

    function checkTotalSupply(
        uint256 totalSupply
    ) public pure returns (uint256) {
        return totalSupply;
    }

    function checkDecimals(uint8 decimals) public pure returns (uint8) {
        return decimals;
    }

    function checkBalanceOf(
        address account,
        uint256 balance
    ) public view returns (uint256) {
        return balances[account];
    }

    function checkTransfer(address to, uint256 amount) public returns (bool) {
        require(balances[msg.sender] >= amount, "Not enough balance");
        uint256 previousBalances = balances[msg.sender] + balances[to];
        balances[msg.sender] -= amount;
        balances[to] += amount;
        require(balances[msg.sender] + balances[to] == previousBalances);
        return true;
    }

    // function checkAllowances(
    //     address owner,
    //     address spender,
    //     uint256 amount
    // ) public pure returns (bool) {
    //     return true;
    // }
}
