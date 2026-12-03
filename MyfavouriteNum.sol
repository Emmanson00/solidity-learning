// SPDX-License-Identifier: MIT
pragma solidity ^0.8.16;
contract MyFavNum{
     uint[] MySetOfNum;
     uint[4] MyMainNum;
     function AsignNum() public{
        MyMainNum[0] =10;
        MyMainNum[1]=20;
        MyMainNum[2]=30;
        MyMainNum[3] =40;
     }  
     function AddAnyNum( uint NewNum)public {
        MySetOfNum.push(NewNum);
     }
     function getLength( )public view  returns (uint, uint){
       return  (MySetOfNum.length,MyMainNum.length);

     }
     function PopSetofNum()public {
        MySetOfNum.pop();
     }
     
     function PopMainNum()public {
        delete MyMainNum[3];
    
     }
     function getEachsetItem(uint index)public view returns (uint){
        return MySetOfNum[index];
     }
     function getEachMainItem(uint index)public view returns (uint){
        return MyMainNum [index];
     }
  function getAllsetItem()public view returns (uint[] memory){
        return MySetOfNum;
     }
     function getAllMainItem()public view returns (uint[4] memory){
        return MyMainNum;
}
}
