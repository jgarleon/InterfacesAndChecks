//Licencia
// SPDX-License-Identifier: LGPL-3.0-only

//version solidity
pragma solidity 0.8.24;

error SenderNotAdmin(address);

contract RequireTest{
    //Function: msg.sender equal to admin
    address public admin;

    constructor(address admin_){
        admin = admin_;
    }

    //Function + if chech: msg.sender equal to admin
    function checkAdmin() public view{
        if(msg.sender != admin) revert();
    }

    //Function + require check
    function checkAdminRequire() public view{
        require(msg.sender == admin, "msg.sender is not admin");
    }

    //Function + if + custom Error
    function checkAdminCustomError() public view{
        if(msg.sender != admin) revert SenderNotAdmin(msg.sender);
    }

}