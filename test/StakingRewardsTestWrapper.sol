// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.26;

import {StakingRewards} from "../src/Staking.sol";

/// @notice Exposes internal functions for testing
contract StakingRewardsTestWrapper is StakingRewards {
    constructor(address _stakingToken, address _rewardToken)
        StakingRewards(_stakingToken, _rewardToken)
    {}

    function exposed_min(uint256 a, uint256 b) external pure returns (uint256) {
        return _min(a, b);
    }
}
