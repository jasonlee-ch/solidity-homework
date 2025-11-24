// SPDX-License-Identifier: MIT

pragma solidity ^0.8.21;
import "@openzeppelin/contracts/token/ERC721/extensions/ERC721Enumerable.sol";
import {Strings} from "@openzeppelin/contracts/utils/Strings.sol";
import "@openzeppelin/contracts/access/Ownable.sol";


contract MyNFT is ERC721Enumerable, Ownable {

    using Strings for uint256;

    /// tokenId -> tokenURI
    mapping(uint256 => string) internal _tokenURIS;

    modifier onlyOwnerOrTokenOwner(uint256 tokenId) {
        require(
            msg.sender == owner() || ownerOf(tokenId) == msg.sender,
            "Only owner or token owner can call"
        );
        _;
    }

    constructor (string memory _name, string memory _symbol) ERC721(_name, _symbol) Ownable(msg.sender) {
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        _requireOwned(tokenId);
        return _tokenURIS[tokenId];
    }
    // 合约拥有者可以mint
    function mintNFT(string memory _tokenURI) external onlyOwner {
        /// 按照当前合约所拥有的id
        uint tokenId = totalSupply() + 1;
        _safeMint(msg.sender, tokenId);
        /// 成功铸造完成再存储
        _tokenURIS[tokenId] = _tokenURI;
    }

    // 仅token的拥有者或合约的owner可以销毁
    function burnNFT(uint256 tokenId) external onlyOwnerOrTokenOwner(tokenId) {
        _burn(tokenId);
        delete _tokenURIS[tokenId];
    }

}