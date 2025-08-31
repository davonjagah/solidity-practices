// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {HelloWorld} from "../src/HelloWorld.sol";

contract HelloWorldTest is Test {
    HelloWorld public helloWorld;

    function setUp() public {
        helloWorld = new HelloWorld("Hello, World!");
    }

    function testInitialMessage() public view {
        assertEq(helloWorld.getMessage(), "Hello, World!");
    }

    function testUpdateMessage() public {
        helloWorld.updateMessage("Hello, Solidity!");
        assertEq(helloWorld.getMessage(), "Hello, Solidity!");
    }

    function testMessageUpdatedEvent() public {
        vm.expectEmit(true, true, false, true);
        emit HelloWorld.MessageUpdated("New Message", address(this));
        helloWorld.updateMessage("New Message");
    }
}
