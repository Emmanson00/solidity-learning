// SPDX-License-Identifier: MIT
pragma solidity ^0.8.16;

contract LearnFunction{
    string Name = "john";
    int age = 32;
    uint favNum = 10;
    bool question = true;

    function storeFavNum(uint _favNum) public {
        favNum = _favNum;
    }

    function getFavNum() public view returns(uint){
        return favNum;
    }

    function storeName(string memory _Name) public {
        Name = _Name;
}
function getName() public view returns(string memory){
        return Name;
}
}