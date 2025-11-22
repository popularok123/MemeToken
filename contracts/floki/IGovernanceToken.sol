//SPDX-License Indentifier:MIT

pragma solidity ^0.8.11;

/**
 * @title Governance token interface
 * @author 
 * @notice 
 */
interface IGovernanceToken {
    /// @notice A checkpoint for marking number of votes as of a given block.
    struct CheckPoint {
        // The 32-bit unsigned integer is valid until these estimated dates for these given chains:
        // 
        uint32 blockNumber;
        uint224 votes;
    }

    function getVotesAtBlock(address account,uint32 blockNumber) external view returns(uint224);

    event DelegateChanged(address delegator,address currentDelegate,address newDelegate);

    event DelegateVotedChanged(address delegatee,uint224 oldVotes,uint224 newVotes);
}