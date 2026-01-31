// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "src/TokenSale.sol";

contract TokenSaleTest is Test {
    TokenSale sale;
    address owner = address(1);
    address buyer = address(2);

    function setUp() public {
        // give buyer some ETH
        vm.deal(buyer, 10 ether);

        // deploy a dummy ERC20 for testing
        MockERC20 token = new MockERC20();
        token.mint(address(this), 1_000_000 ether);

        // deploy TokenSale
        sale = new TokenSale(
            owner,
            address(token),
            100,        // price per ETH
            100 ether,  // hard cap
            7           // days
        );

        // fund sale with tokens
        token.transfer(address(sale), 500_000 ether);
    }

    function testBuyTokenIncreasesTotalRaised() public {
        vm.prank(buyer);
        sale.buyToken{value: 1 ether}();

        assertEq(sale.totalRaised(), 1 ether);
    }

   function testBuyAfterDeadlineReverts () public {

   //arrange
    vm.warp(block.timestamp + 8 days); //move time forward past deadline
    vm.deal(buyer , 10 ether);

   // tell foundry next call must revert
     vm.expectRevert();

    // act (this should failed);

      vm.prank(buyer);
      sale.buyToken{value : 1 ether}(); 



}


}

/* ---------- MOCK TOKEN ---------- */
contract MockERC20 {
    string public name = "Mock";
    string public symbol = "MOCK";
    uint8 public decimals = 18;

    mapping(address => uint) public balanceOf;

    function mint(address to, uint amount) external {
        balanceOf[to] += amount;
    }

    function transfer(address to, uint amount) external returns (bool) {
        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;
        return true;
    }
}


