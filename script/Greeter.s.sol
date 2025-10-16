// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {Greeter} from "../src/Greeter.sol";

contract DeployGreeter is Script {
    function setUp() public virtual {}

    function run() public returns (Greeter) {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        
        vm.startBroadcast(deployerPrivateKey);
        
        Greeter greeter = new Greeter("Hello World from Foundry!");
        
        console.log("Greeter deployed to:", address(greeter));
        console.log("Initial Greeter:", greeter.getGreeter());
        
        vm.stopBroadcast();
        
        return greeter;
    }
}