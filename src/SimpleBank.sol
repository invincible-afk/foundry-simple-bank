// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

contract SimpleBank {
    // Mapeo de direcciones a balances
    mapping(address => uint256) public balances;
    
    // Total depositado en el banco
    uint256 public totalDeposits;
    
    // Eventos
    event Deposit(address indexed user, uint256 amount);
    event Withdrawal(address indexed user, uint256 amount);
    
    // Depositar ETH
    function deposit() public payable {
        require(msg.value > 0, "Must deposit some ETH");
        
        balances[msg.sender] += msg.value;
        totalDeposits += msg.value;
        
        emit Deposit(msg.sender, msg.value);
    }
    
    // Retirar ETH
    function withdraw(uint256 amount) public {
        require(amount > 0, "Must withdraw some ETH");
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        balances[msg.sender] -= amount;
        totalDeposits -= amount;
        
        // Transferir ETH
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "Transfer failed");
        
        emit Withdrawal(msg.sender, amount);
    }
    
    // Ver balance del contrato
    function getContractBalance() public view returns (uint256) {
        return address(this).balance;
    }
    
    // Ver balance de un usuario
    function getBalance(address user) public view returns (uint256) {
        return balances[user];
    }
}


