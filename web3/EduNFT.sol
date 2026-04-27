// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract EduNFT is ERC721, Ownable {

    uint256 public tokenId;

    constructor() ERC721("EduNFT", "ENFT") Ownable(msg.sender) {}

    function emitirCertificado(address aluno) public onlyOwner {
        _safeMint(aluno, tokenId);
        tokenId++;
    }
}