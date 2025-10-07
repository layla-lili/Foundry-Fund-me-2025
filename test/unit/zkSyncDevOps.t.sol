// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

import {Test, console} from "../../lib/forge-std/src/Test.sol";
import {ZkSyncChainChecker} from "../../lib/foundry-devops/src/ZkSyncChainChecker.sol";
import {FoundryZkSyncChecker} from "../../lib/foundry-devops/src/FoundryZkSyncChecker.sol";


contract ZkSyncDevopsTest is Test, ZkSyncChainChecker, FoundryZkSyncChecker {
    function testZkSyncChainFails() public skipZkSync {
        address ripmed = address(uint160(30));

        bool success;
        assembly {
            success := call(gas(), ripmed, 0, 0, 0, 0, 0)
        }

        assertFalse(success);
        
    }
}