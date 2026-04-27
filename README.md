# EduChain - Sistema Educacional Descentralizado

## 📚 Descrição do Projeto

O **EduChain** é um projeto acadêmico desenvolvido com foco na aplicação da tecnologia blockchain no ambiente educacional.

A proposta do sistema é utilizar contratos inteligentes para incentivar a participação de alunos em cursos, oficinas, projetos acadêmicos e atividades extracurriculares, por meio de recompensas em tokens digitais e emissão de certificados NFT.

Além disso, o projeto implementa mecanismos modernos do ecossistema Web3, como staking, governança descentralizada (DAO) e integração com oráculos Chainlink.

---

# 🎯 Objetivo

Criar um protocolo descentralizado capaz de:

- Registrar participantes no sistema
- Recompensar alunos com tokens ERC-20
- Emitir certificados digitais NFT (ERC-721)
- Permitir staking de tokens
- Implementar votação em propostas (DAO)
- Consumir dados externos via Chainlink
- Realizar deploy em rede Ethereum de testes

---

# 🧩 Problema Resolvido

Muitas instituições educacionais possuem dificuldade em:

- Engajar alunos em atividades extracurriculares
- Emitir certificados confiáveis
- Criar sistemas transparentes de recompensa
- Incentivar participação contínua
- Modernizar processos acadêmicos

O EduChain resolve esses desafios utilizando blockchain.

---

# ⚙️ Funcionalidades

## 🪙 Token ERC-20

Token utilizado como recompensa para alunos participantes.

Exemplos de uso:

- Conclusão de cursos
- Participação em oficinas
- Entrega de atividades
- Engajamento em projetos

---

## 🖼️ NFT ERC-721

Certificados digitais emitidos como NFT para comprovação pública e imutável.

---

## 🔒 Staking

Usuários podem bloquear tokens no contrato e receber recompensas.

---

## 🗳️ DAO (Governança)

Sistema simples de votação para decisões da comunidade.

Exemplo:

- Aprovação de novos cursos
- Alteração de recompensas
- Propostas internas

---

## 🌐 Oráculo Chainlink

Consulta de preço ETH/USD utilizando contrato oficial Chainlink na rede Sepolia.

---

# 🛠️ Tecnologias Utilizadas

- Solidity ^0.8.x
- OpenZeppelin
- Remix IDE
- MetaMask
- Ethereum Sepolia
- Chainlink
- ethers.js
- HTML / JavaScript

---

# 📁 Estrutura dos Contratos

```text
EduToken.sol
EduNFT.sol
EduSystem.sol
Staking.sol
DAO.sol
PriceConsumer.sol
