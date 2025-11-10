// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract CBDC_BRICS is ERC20 {
    // admin address
    address public BRICS;
    mapping(address => uint) blacklists;

    event supplyDecrease (address BRICS, uint oldSupply, uint totalSupply);
    event supplyIncrease (address BRICS, uint oldSupply, uint totalSupply);
    event UpdateAdmin (address _newAdmin, address oldAdmin);

    modifier OnlyAdmin() {
        require(msg.sender == BRICS);
        _;
    }

    constructor(
        string memory _name,
        string memory _symbol,
        uint _amount
    ) ERC20(_name, _symbol) {
        msg.sender == BRICS;
        _mint(msg.sender, _amount);
    }

    // false ==> 0 (unblocking)| true ==> 1 (blocking)
    function Blacklist(address _criminal, uint _decision) internal {
        require(_decision <= 1, "not good");
        blacklists[_criminal] = _decision;
    }

    function ChangeAdmin(address _newAdmin) internal OnlyAdmin {
        require (_newAdmin != address(0), "address is not valid");
        address oldAdmin = BRICS;
        _newAdmin = BRICS;

        emit UpdateAdmin (_newAdmin, oldAdmin);
    }

    function PrintMoney(uint _amount) internal OnlyAdmin {
        uint oldSupply = totalSupply();
        _mint(msg.sender, _amount);

        emit supplyIncrease (msg.sender, oldSupply, totalSupply());
    }

    function BurnMoney(uint _amount) internal OnlyAdmin {
        uint oldSupply = totalSupply();
        _burn(msg.sender, _amount);

        emit supplyDecrease (msg.sender, oldSupply, totalSupply());
    }
}
