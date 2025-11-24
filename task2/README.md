# MyNFT 合约说明

基于 OpenZeppelin 的简单 ERC-721 实现，合约文件： [task2/MyNFT.sol](task2/MyNFT.sol)。

主要特性
- 合约名称：`MyNFT`（参见 [`MyNFT`](task2/MyNFT.sol)）。
- 继承自 `ERC721Enumerable` 和 `Ownable`。
- 仅合约拥有者可铸造（mint），合约拥有者或 token 拥有者可销毁（burn）。
- 每个 tokenId 关联一个可读写的 tokenURI，存储在映射 [`_tokenURIS`](task2/MyNFT.sol) 中。
- 提供可见性：[`MyNFT.mintNFT`](task2/MyNFT.sol)、[`MyNFT.burnNFT`](task2/MyNFT.sol)、[`MyNFT.tokenURI`](task2/MyNFT.sol) 及修饰器 [`onlyOwnerOrTokenOwner`](task2/MyNFT.sol)。

合约接口（摘要）
- constructor(string name, string symbol)：部署时设置名称和符号（参见 [task2/MyNFT.sol](task2/MyNFT.sol)）。
- mintNFT(string _tokenURI)：仅合约拥有者可调用，按照 totalSupply()+1 分配 tokenId 并 _safeMint，随后在 [`_tokenURIS`](task2/MyNFT.sol) 中保存 URI。
- burnNFT(uint256 tokenId)：合约拥有者或该 token 的拥有者可调用，销毁 NFT 并删除其 URI。
- tokenURI(uint256 tokenId)：返回存储的 URI（会检查 token 是否存在）。

部署与使用（简要）
1. 使用 Solidity ^0.8.21 编译，确保安装 OpenZeppelin Contracts（在合约中通过 import 引入）。
2. 部署合约时传入 name 和 symbol，例如 "MyNFT", "MYNFT"。
3. 合约拥有者调用 [`MyNFT.mintNFT`](task2/MyNFT.sol) 铸造并传入 tokenURI（可指向 [task2/metadata.json](task2/metadata.json) 中描述的 metadata）。
4. 拥有者或合约拥有者可调用 [`MyNFT.burnNFT`](task2/MyNFT.sol) 销毁指定 tokenId。

metadata 示例
- 项目目录包含示例元数据文件： [task2/metadata.json](task2/metadata.json)，可直接作为 tokenURI 使用或上传至IPFS存储后使用返回的 URI。

参考文件
- 合约源码： [task2/MyNFT.sol](task2/MyNFT.sol)
- 示例元数据： [task2/metadata.json](task2/metadata.json)