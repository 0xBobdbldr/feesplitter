// SPDX-License-Identifier: UNLICENSED

pragma solidity ^0.8.29;

import {FeesDistribution} from "../structs/FeesDistribution.sol";

interface IFeeSplitter {
    /**
     * @dev Sets the fees distribution for the contract.
     * @param _distributions An array of FeesDistribution structs representing the fees distribution.
     */
    function setFeesDistribution(FeesDistribution[] calldata _distributions) external;

    /**
     * @dev Collects the fees for a specific receiver.
     * @param _receiver The address of the receiver.
     */
    function collectReceiverFees(address _receiver) external;

    /**
     * @dev Splits the fees for all receivers.
     */
    function splitFees() external;

    /**
     * @dev Splits the fees for a specific token.
     * @param _token The address of the token.
     */
    function splitTokenFees(address _token) external;

    /**
     * @dev Sets the tokens eligible for fees distribution.
     * @param _tokens An array of addresses representing the tokens.
     */
    function setFeeEligibleTokens(address[] calldata _tokens) external;

    /**
     * @dev Retrieves the fee eligible tokens.
     * @return _feeEligibleTokens An array of addresses representing the fee eligible tokens.
     */
    function getFeeEligibleTokens() external view returns (address[] memory _feeEligibleTokens);
}
