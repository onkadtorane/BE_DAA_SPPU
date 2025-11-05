// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Student{
    struct Student{
        string name;
        uint256 rollNo;
    }
    Student[] public Studentarr;
    function addStudent(string memory name,uint256 rollNo) public {
        for(uint256 i=0;i<Studentarr.length;i++){
            if(Studentarr[i].rollNo==rollNo){
                revert("Student already exists");
            }
        }
        Studentarr.push(Student(name,rollNo));
    }
    function displayAllStudent() public view returns (Student[] memory){
        return Studentarr;
    }
    function getStudentByIndex(uint indx) public returns(Student memory){
        require(indx<Studentarr.length,"Index out of bound");
        return Studentarr[indx];
    }
    fallback() external payable { 
        //revert("Please send only ETH");
    }
    receive() external payable {
        //revert("Please send only ETH");
    }
}