// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./Bank.sol";

/**
 * @title BigBank
 * @dev 继承 Bank，添加最小存款限制 / Extends Bank, adds minimum deposit
 */
contract BigBank is Bank {
    // 最小存款金额 / Minimum deposit amount
    uint256 public constant MIN_DEPOSIT = 0.001 ether;

    /**
     * @dev 存款（最小 0.001 ETH）/ Deposit (minimum 0.001 ETH)
     */
    function deposit() public payable override {
        // 检查最小金额 / Check minimum amount
        require(msg.value >= MIN_DEPOSIT, "Minimum 0.001 ETH");

        // 调用父合约存款 / Call parent deposit
        super.deposit();
    }

    /**
     * @dev 转移管理员 / Transfer ownership
     * @param newOwner 新管理员地址 / New owner address
     */
    function transferOwnership(address newOwner) public {
        // 检查权限 / Check permission
        require(msg.sender == owner, "Only owner");

        // 检查地址 / Check address
        require(newOwner != address(0), "Invalid address");

        // 转移 / Transfer
        owner = newOwner;
    }
}
