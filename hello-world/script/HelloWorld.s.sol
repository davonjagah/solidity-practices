// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "forge-std/Script.sol";
import "../src/HelloWorld.sol";

contract HelloWorldScript is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(deployerPrivateKey);

        HelloWorld helloWorld = new HelloWorld("Hello from Sepolia!");

        vm.stopBroadcast();

        console.log("HelloWorld deployed at:", address(helloWorld));
    }
}
