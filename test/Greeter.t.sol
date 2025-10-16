// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test, console} from "forge-std/Test.sol";
import {Greeter} from "../src/Greeter.sol";

contract GreeterTest is Test {
    Greeter public greeter;
    string constant INITIAL_MSG = "Hello Mich!";
    string constant NEW_MSG = "Updated Greeter";

    function setUp() public {
        greeter = new Greeter(INITIAL_MSG);
    }

    function test_InitialGreeter() public {
        assertEq(keccak256(abi.encode(greeter.getGreeter())), 
                 keccak256(abi.encode(INITIAL_MSG)));
    }

    function test_UpdateGreeter() public {
        greeter.updateGreeter(NEW_MSG);
        assertEq(keccak256(abi.encode(greeter.getGreeter())), 
                 keccak256(abi.encode(NEW_MSG)));
    }

    function test_GetGreeterView() public {
        // View function should not modify state
        string memory msgBefore = greeter.getGreeter();
        greeter.getGreeter();
        string memory msgAfter = greeter.getGreeter();
        
        assertEq(keccak256(abi.encode(msgBefore)), 
                 keccak256(abi.encode(msgAfter)));
    }

    function testFuzz_UpdateGreeter(string calldata newMsg) public {
        // Fuzz test: any string should be accepted
        greeter.updateGreeter(newMsg);
        assertEq(keccak256(abi.encode(greeter.getGreeter())), 
                 keccak256(abi.encode(newMsg)));
    }

    function test_ConstructorFailure_EmptyString() public {
        vm.expectRevert(); 
        new Greeter("");
    }

    function testGas_UpdateGreeter() public {
        greeter.updateGreeter(NEW_MSG);
        
        // Measure gas for update
        uint256 gasStart = gasleft();
        greeter.updateGreeter(NEW_MSG);
        uint256 gasUsed = gasStart - gasleft();
        
        console.log("Gas used for updateGreeter:", gasUsed);
        assertTrue(gasUsed < 100000); 
    }
}