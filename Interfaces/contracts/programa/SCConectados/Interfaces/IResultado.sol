//Licencia
// SPDX-License-Identifier: LGPL-3.0-only

//version solidity
pragma solidity 0.8.24;

interface IResultado {
    
    function setResultado(uint256 num1_) external;
    function setFee(uint256 newFee_) external;

}