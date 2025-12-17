//SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;
import "forge-std/Script.sol";
import {OurToken} from "../src/OurToken.sol";

contract DeployOurToken is Script {
    uint256 public constant INITAIL = 1000 ether;

    function run() external returns (OurToken) {
        vm.startBroadcast();
        OurToken ourToken = new OurToken(INITAIL);
        vm.stopBroadcast();
        return ourToken;
    }
}
