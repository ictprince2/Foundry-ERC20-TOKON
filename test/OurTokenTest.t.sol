//SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;
import {Test} from "forge-std/Test.sol";
import {OurToken} from "../src/OurToken.sol";
import {DeployOurToken} from "../script/DeployOurToken.s.sol";

contract OurTokenTest is Test {
    OurToken public ourToken;
    DeployOurToken public deployer;
    address public deployAddress;

    address Bob = makeAddr("Bob");
    address Alice = makeAddr("Alice");

    uint256 public constant STARTING_BALANCE = 100 ether;

    function setUp() public {
        deployer = new DeployOurToken();
        ourToken = deployer.run();
        vm.prank(msg.sender);
        ourToken.transfer(Bob, STARTING_BALANCE);
    }

    function testBobBalance() public {
        assertEq(STARTING_BALANCE, ourToken.balanceOf(Bob));
    }

    function testTransfer() public {
        uint256 INITIAL_SUPPLY = 1000; // Example amount

        uint256 initialSenderBalance = ourToken.balanceOf(msg.sender);

        vm.prank(msg.sender);
        ourToken.transfer(Bob, INITIAL_SUPPLY);

        assertEq(ourToken.balanceOf(Bob), INITIAL_SUPPLY);
        assertEq(
            ourToken.balanceOf(msg.sender),
            initialSenderBalance - INITIAL_SUPPLY
        );
    }

    function testTransferFrom() public {
        uint256 amount = 500; // Example amount
        uint256 initialBalance = ourToken.balanceOf(msg.sender);
        vm.prank(msg.sender);
        ourToken.approve(Bob, amount);

        vm.prank(Bob);
        ourToken.transferFrom(msg.sender, Alice, amount);

        assertEq(ourToken.balanceOf(Alice), amount);
        assertEq(ourToken.allowance(msg.sender, Bob), 0);
    }

    // function testRevertsIfTransferFromExceedsBalance() public {
    //     uint256 Balance_Amount = 1000 ether; // Example amount
    //     address sender = deployAddress;
    //     uint256 initialSenderBalance = ourToken.balanceOf(sender);
    //     uint256 amount = initialSenderBalance + 1;

    //     vm.prank(sender);
    //     ourToken.transfer(Bob, Balance_Amount);

    //     vm.prank(Bob);
    //     vm.expectRevert();
    //     ourToken.transferFrom(sender, Bob, Balance_Amount);
    //     // This should fail
    // }

    // function testRevertsIfApproveExceedsBalance() public {
    //     address sender = deployAddress;
    //     uint256 initialSenderBalance = ourToken.balanceOf(sender);
    //     uint256 amount = initialSenderBalance + 1;
    //     vm.prank(sender);
    //     vm.expectRevert();
    //     ourToken.approve(Bob, amount);
    //     // This should fail
    }

    // function testTransferEvent() public {
    //     uint256 amount = 1000 * 10 ** 18; // Example amount
    //     vm.prank(msg.sender);
    //     vm.expectEmit(true, true, false, true);
    //     emit Transfer(msg.sender, Bob, amount);
    //     ourToken.transfer(Bob, amount);
    // }

    // function testApprovalEvent() public {
    //     uint256 amount = 1000 * 10 ** 18; // Example amount
    //     vm.prank(msg.sender);
    //     vm.expectEmit(true, true, false, true);
    //     emit Approval(msg.sender, Bob, amount);
    //     ourToken.approve(Bob, amount);
    // }

    //     //
    // ### Explanation

    // - **testAllowance**: Tests the `approve` function by setting an allowance and checking if it is recorded correctly.
    // - **testTransfer**: Tests the `transfer` function by transferring tokens from the deployer to `user1` and verifying the balances.
    // - **testTransferFrom**: Tests the `transferFrom` function by approving `user1` to transfer tokens on behalf of the deployer and verifying the balances and allowance.
    // - **testFailTransferExceedsBalance**: Ensures that transferring more than the balance fails.
    // - **testFailApproveExceedsBalance**: Ensures that approving more than the balance fails.
    // - **testTransferEvent**: Verifies that the `Transfer` event is emitted correctly during a transfer.
    // - **testApprovalEvent**: Verifies that the `Approval` event is emitted correctly during an approval.
}
