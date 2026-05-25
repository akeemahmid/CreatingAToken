// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.19;
import {Script} from "forge-std/Script.sol";
// import {AutoToken} from "../src/AutoToken.sol";
import {ManualToken} from "../src/Token.sol";

contract Ourtoken is Script {
    function run() external {
        vm.startBroadcast();
        new ManualToken();
        vm.stopBroadcast();
    }
}
