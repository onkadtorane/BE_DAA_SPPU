// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Bank{
    uint256 balance = 0;
    address public accOwner;
    constructor(){
        accOwner=msg.sender;
    }
    function Deposit() public payable {
        require(accOwner==msg.sender,"You are not account holder");
        require(msg.value>0,"amount should be greater than 0");
        balance+=msg.value;
    }
    function Withdraw() public payable {
        require(accOwner==msg.sender,"You are not account holder");
        require(balance-msg.value>1000,"Insuffiecient balance");
        balance-=msg.value;
    }
    function ShowBalance() public view returns(uint256) {
        require(accOwner==msg.sender,"You are not account holder");
        return balance;
    }
}