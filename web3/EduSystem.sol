// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./EduToken.sol";
import "./EduNFT.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract EduSystem is Ownable {

    EduToken public token;
    EduNFT public nft;

    mapping(address => bool) public alunos;

    event AlunoRegistrado(address aluno);
    event ParticipacaoRegistrada(address aluno, string atividade);
    event RecompensaEnviada(address aluno, uint256 valor);
    event CertificadoEmitido(address aluno);

    constructor(address _token, address _nft) Ownable(msg.sender) {
        token = EduToken(_token);
        nft = EduNFT(_nft);
    }

    function registrarAluno(address aluno) public onlyOwner {
        alunos[aluno] = true;
        emit AlunoRegistrado(aluno);
    }

    function registrarParticipacao(address aluno, string memory atividade) public onlyOwner {
        require(alunos[aluno], "Aluno nao registrado");
        emit ParticipacaoRegistrada(aluno, atividade);
    }

    function recompensar(address aluno, uint256 valor) public onlyOwner {
        require(alunos[aluno], "Aluno nao registrado");
        token.reward(aluno, valor);
        emit RecompensaEnviada(aluno, valor);
    }

    function emitirCertificado(address aluno) public onlyOwner {
        require(alunos[aluno], "Aluno nao registrado");
        nft.emitirCertificado(aluno);
        emit CertificadoEmitido(aluno);
    }
}