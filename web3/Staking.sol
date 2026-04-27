// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./EduToken.sol";

contract Staking {

    EduToken public token;
    mapping(address => uint256) public balance;

    event StakeRealizado(address usuario, uint256 valor);
    event RecompensaStaking(address usuario, uint256 valor);

    constructor(address _token) {
        token = EduToken(_token);
    }

    function stake(uint256 amount) public {
        require(amount > 0, "Valor invalido");

        token.transferFrom(msg.sender, address(this), amount);
        balance[msg.sender] += amount;

        emit StakeRealizado(msg.sender, amount);
    }

    function withdraw() public {
        uint256 amount = balance[msg.sender];
        require(amount > 0, "Sem saldo");

        balance[msg.sender] = 0;

        uint256 recompensa = amount + 10;

        token.transfer(msg.sender, recompensa);

        emit RecompensaStaking(msg.sender, recompensa);
    }
}