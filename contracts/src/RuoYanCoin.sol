// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract RuoYanCoin is ERC20, Ownable {
    event Mint(uint256 amount);
    event Burn(uint256 amount);

    constructor(address _owner) 
        ERC20("RuoYanCoin", "RYC")
        Ownable(_owner)
    {
        
    }

    function mint(uint256 _amount) public onlyOwner {
        _mint(owner(), _amount);
        emit Mint(_amount);
    }

    function burn(uint256 _amount) public onlyOwner {
        _burn(owner(), _amount);
        emit Burn(_amount);
    }

    // constructor() ERC20("RuoYanCoin", "RYC") Ownable(msg.sender) {
    //     _mint(msg.sender, 1000000000000000000000000);
    // }
}