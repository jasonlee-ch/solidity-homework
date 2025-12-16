// SPDX-License-Identifier: MIT

pragma solidity ^0.8.21;
import "@openzeppelin/contracts/access/Ownable.sol";

contract BeggingContract is Ownable {

    constructor () Ownable(msg.sender) {
        donationStart = 0;
        // 以最大值作为时间段终点
        donationEnd = type(uint256).max;
    }

    //  Optional: Donation event 
    event Donation(address donor, uint256 amount);

    uint256 public donationStart;
    uint256 public donationEnd;

    /// 捐赠者金额
    mapping(address => uint) usersToDonate;

    function donate() payable external {
        require(msg.value > 0, "No ETH sent");
        usersToDonate[msg.sender] += msg.value;
        emit Donation(msg.sender, msg.value);
    }

    function withdraw() external onlyOwner {
        uint256 val = address(this).balance;
        require(val > 0, "Insufficient balance");
        (bool success, ) = payable(owner()).call{value: val}("");
        require(success, "Withdraw failed");
    }

    function getDonation(address donor) external view returns(uint) {
        return usersToDonate[donor];
    }
    // Optional: 设置可donate时间段
    function setDonationWindow(uint256 start, uint256 end) external onlyOwner {
        require(start < end, "Invalid window");
        donationStart = start;
        donationEnd = end;
    }

    // Optional: 获取捐赠排行榜（显示最高的前三个地址）- 前端实现
}
