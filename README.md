# BigBank & Admin Smart Contract Project

[![Solidity](https://img.shields.io/badge/Solidity-^0.8.20-blue)](https://soliditylang.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)
[![Ethereum](https://img.shields.io/badge/Ethereum-Smart%20Contract-purple)](https://ethereum.org/)

> An Ethereum-based bank management system with user deposits, admin control, and fund management

---

## 📖 Project Overview

This is an Ethereum-based smart contract project implementing a bank system with admin control. The project includes four core contracts:

| Contract | Description | Lines of Code |
|----------|-------------|---------------|
| **IBank** | Bank interface defining standard functions | 20 lines |
| **Bank** | Basic bank contract with deposit, withdraw, and leaderboard features | 80 lines |
| **BigBank** | Enhanced bank inheriting from Bank with minimum deposit requirement | 40 lines |
| **Admin** | Admin contract for managing BigBank funds | 50 lines |

---

## ✨ Core Features

### 🏦 Bank Contract
- ✅ User deposit functionality
- ✅ Admin withdrawal functionality
- ✅ Track each user's deposit amount
- ✅ Automatically maintain top 3 depositors leaderboard

### 💰 BigBank Contract
- ✅ Inherits all Bank features
- ✅ **Minimum deposit requirement: 0.001 ETH**
- ✅ Support ownership transfer

### 👨‍💼 Admin Contract
- ✅ Has independent Owner (admin)
- ✅ Calls BigBank through IBank interface
- ✅ Withdraw funds from BigBank to Admin contract
- ✅ Withdraw funds from Admin contract to admin address

---

## 🏗️ Contract Architecture


# BigBank & Admin 智能合约项目 / BigBank & Admin Smart Contract Project

[![Solidity](https://img.shields.io/badge/Solidity-^0.8.20-blue)](https://soliditylang.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)
[![Ethereum](https://img.shields.io/badge/Ethereum-Smart%20Contract-purple)](https://ethereum.org/)

> 一个基于以太坊的银行管理系统，支持用户存款、管理员控制和资金管理  
> An Ethereum-based bank management system with user deposits, admin control, and fund management

**[🇨🇳 中文](#chinese) | [🇺🇸 English](#english)**

---

<a name="chinese"></a>

## 🇨🇳 中文文档

### 📖 项目简介

这是一个基于以太坊的智能合约项目，实现了一个具有管理员控制的银行系统。项目包含四个核心合约：

| 合约 | 说明 | 代码行数 |
|------|------|---------|
| **IBank** | 银行接口，定义标准函数 | 20 行 |
| **Bank** | 基础银行合约，实现存款、取款、排行榜功能 | 80 行 |
| **BigBank** | 增强版银行，继承 Bank，添加最小存款限制 | 40 行 |
| **Admin** | 管理员合约，用于管理 BigBank 的资金 | 50 行 |

---

### ✨ 核心功能

#### 🏦 Bank 合约
- ✅ 用户存款功能
- ✅ 管理员取款功能
- ✅ 记录每个用户的存款金额
- ✅ 自动维护前三名存款用户排行榜

#### 💰 BigBank 合约
- ✅ 继承 Bank 的所有功能
- ✅ **最小存款限制：0.001 ETH**
- ✅ 支持管理员权限转移

#### 👨‍💼 Admin 合约
- ✅ 有独立的 Owner（管理员）
- ✅ 通过 IBank 接口调用 BigBank
- ✅ 从 BigBank 提取资金到 Admin 合约
- ✅ 从 Admin 合约提取资金到管理员地址

---

### 🏗️ 合约架构

算了，还是直接给我英文版的文档吧。帮我把这个文档翻译为英文
