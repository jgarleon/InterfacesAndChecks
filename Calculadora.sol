//Licencia
// SPDX-License-Identifier: LGPL-3.0-only

//version solidity
pragma solidity 0.8.24;


//palabras reservadas
//msg.sender Persona que ejecuta la transacción
//msg.value

//contrato
contract Calculadora{

    //varibales
    uint256 public resultado = 10;

    //modifiers
    modifier checkNumbers(uint256 num1_){
        if(num1_ != 10) revert();
        _;
    }

    //events
    event Addition(uint256 number1, uint256 number2, uint256 resultado);
    event Substraction(uint256 num1_,uint256 num2_,uint256 resultado);
    
    // external Functions 
    // function nombre (argumentos) visibilidad + modificadores + return(valor)
    function suma(uint256 num1_, uint256 num2_) public returns(uint256 result_){
        result_ = num1_ + num2_;

        emit Addition(num1_, num2_,result_);
    }
    
    function substraction(uint256 num1_, uint256 num2_)public returns(uint256 result_){
        result_ = substraction_login(num1_,num2_);

        emit Substraction(num1_, num2_, result_);
    }

    function substraction2(int256 num1_, int256 num2_)public pure returns(int256 result_){
        result_ = substraction_login2(num1_,num2_);

    }

    function multiplier(uint256 num1_) public {
        resultado = resultado * num1_;
    }

    function multiplier2(uint256 num1_) public checkNumbers(num1_){
        resultado = resultado * num1_;
    }

    // internal Functions
    function substraction_login(uint256 num1_, uint256 num2_) internal pure returns(uint256 result_){
        result_ = num1_ - num2_;
    }

    function substraction_login2(int256 num1_, int256 num2_) internal pure returns(int256 result_){
        result_ = num1_ - num2_;
    }

}