// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.19;
import {ManualToken} from "../src/Token.sol";
import {Test} from "forge-std/Test.sol";
import {Ourtoken} from "../script/Ourtoken.s.sol";

contract Generaltest is Test {
    ManualToken token = new ManualToken();
    Ourtoken ourtoken = new Ourtoken();
    uint256 public InitialAllowance = 100 ether;

    function setUp() public {
        ourtoken.run();
    }

    function testToKnowtheNameOfToken() public {
        string memory nameOfToken = token.checkNameOfToken("Manual Token");
        assertEq(nameOfToken, "Manual Token");
    }

    function testToKnowtheTotalSupply() public {
        uint256 totalSupply = token.checkTotalSupply(100 ether);
        assertEq(totalSupply, 100 ether);
    }

    function testToKnowBalanceOf() public {
        uint256 balance = token.checkBalanceOf(address(this), 0);
        assertEq(balance, 0);
    }
    // function testToKnowAllowance() public {
    //     // uint256 allowance = token.checkBalanceOf(address(this), 0);
    //     // assertEq(allowance, 0);
    //     vm.Prank(address(this));
    //     token.transfer(address(0x123), 10 ether);
    //     uint256 balance = token.checkBalanceOf(address(0x123), 10 ether);
    //     assertEq(balance, 10 ether);

    // }
}
