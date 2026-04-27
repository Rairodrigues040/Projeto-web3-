// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract DAO {

    struct Proposal {
        string descricao;
        uint256 votos;
    }

    Proposal[] public propostas;

    event PropostaCriada(uint256 id, string descricao);
    event VotoRegistrado(address usuario, uint256 id);

    function criarProposta(string memory _desc) public {
        propostas.push(Proposal(_desc, 0));
        emit PropostaCriada(propostas.length - 1, _desc);
    }

    function votar(uint256 index) public {
        require(index < propostas.length, "Proposta invalida");

        propostas[index].votos++;
        emit VotoRegistrado(msg.sender, index);
    }
}