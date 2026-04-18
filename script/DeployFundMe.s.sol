// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {HelperConfig} from "./HelperConfig.s.sol";
import{FundMe} from "src/FundMe.sol";

contract DeployFundMe is Script{
    function run() external returns (FundMe){
        //Before startBroadcast -> not a "real" tx
        HelperConfig helperConfig = new HelperConfig();
        (address ethUsdPriceFeed)  = helperConfig.activeNetworkConfig();

        //After startBroadcast -> Read tx!
        vm.startBroadcast();
        FundMe fundMe = new FundMe(ethUsdPriceFeed);
        vm.stopBroadcast();
        return fundMe;
    }
}
