// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {MerkleAirdrop} from "../src/MerkleAirdrop.sol";
import {PhantomToken} from "../src/PhantomToken.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract DeployMerkleAirdrop is Script {
    bytes32 s_merkleRoot = 0x911c50023226daf7de71c6fc431e535d9c24e941e5e8db4e208ad018530d1940;
    uint256 s_amountToTransfer = 4 * 25 * 1e18;

    function deployMerkleAirdrop() public returns (MerkleAirdrop, PhantomToken) {
        vm.startBroadcast();
        PhantomToken phantomToken = new PhantomToken();
        MerkleAirdrop merkleAirdrop = new MerkleAirdrop(s_merkleRoot, IERC20(address(phantomToken)));
        phantomToken.mint(phantomToken.owner(), s_amountToTransfer);
        phantomToken.transfer(address(merkleAirdrop), s_amountToTransfer);
        vm.stopBroadcast();

        return (merkleAirdrop, phantomToken);
    }

    function run() external returns (MerkleAirdrop, PhantomToken) {
        return deployMerkleAirdrop();
    }
}
