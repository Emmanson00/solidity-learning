// SPDX-License-Identifier: MIT
pragma solidity ^0.8.16;
    contract Calculator {

    uint a;
    uint b;

    function setValues(uint _a, uint _b) public {
        a = _a;
        b = _b;
    }

    function add() public view returns(uint) {
        return a + b;
    }

    function multiply() public view returns(uint) {
        return a * b;
    }

    function divide() public view returns(uint) {
        return a / b;
    }
}
