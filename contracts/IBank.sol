// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title IBank
 * @dev Bank 合约的接口 / Interface for Bank contract
 */
interface IBank {
    // 存款 / Deposit
    function deposit() external payable;

    // 取款 / Withdraw
    function withdraw() external;

    // 查询合约余额 / Get contract balance
    function getContractBalance() external view returns (uint256);

    // 查询管理员 / Get owner
    function owner() external view returns (address);
}
