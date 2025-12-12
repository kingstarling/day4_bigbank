// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./IBank.sol";

/**
 * @title Admin
 * @dev 管理员合约，管理 Bank / Admin contract to manage Bank
 */
contract Admin {
    // 管理员地址 / Admin address
    address public admin;

    // 构造函数 / Constructor
    constructor() {
        admin = msg.sender;  // 部署者是管理员 / Deployer is admin
    }

    /**
     * @dev 从 Bank 提款到 Admin 合约 / Withdraw from Bank to Admin contract
     * @param bank Bank 合约地址 / Bank contract address
     */
    function adminWithdraw(IBank bank) public {
        // 检查权限 / Check permission
        require(msg.sender == admin, "Only admin");

        // 检查 Admin 是否是 Bank 的 owner / Check if Admin is Bank's owner
        require(bank.owner() == address(this), "Not bank owner");

        // 调用 Bank 的 withdraw / Call Bank's withdraw
        bank.withdraw();
    }

    /**
     * @dev 提款到管理员地址 / Withdraw to admin address
     * @param amount 金额（0 = 全部）/ Amount (0 = all)
     */
    function withdrawToAdmin(uint256 amount) public {
        // 检查权限 / Check permission
        require(msg.sender == admin, "Only admin");

        // 计算提款金额 / Calculate withdraw amount
        uint256 balance = address(this).balance;
        uint256 withdrawAmount = amount == 0 ? balance : amount;

        // 检查余额 / Check balance
        require(withdrawAmount <= balance, "Insufficient balance");

        // 转账 / Transfer
        payable(admin).transfer(withdrawAmount);
    }

    /**
     * @dev 查询 Admin 合约余额 / Get Admin contract balance
     */
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    /**
     * @dev 接收 ETH / Receive ETH
     */
    receive() external payable {}
}
