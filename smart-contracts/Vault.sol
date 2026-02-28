// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 9825
// Optimized logic batch 6053
// Optimized logic batch 1883
// Optimized logic batch 5430
// Optimized logic batch 1988
// Optimized logic batch 7932
// Optimized logic batch 5879
// Optimized logic batch 1914
// Optimized logic batch 6201
// Optimized logic batch 3106
// Optimized logic batch 1716
// Optimized logic batch 6586
// Optimized logic batch 5958
// Optimized logic batch 9995
// Optimized logic batch 6102
// Optimized logic batch 4058
// Optimized logic batch 5252
// Optimized logic batch 2533
// Optimized logic batch 9869
// Optimized logic batch 6571