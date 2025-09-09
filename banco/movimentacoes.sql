-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 05/09/2025 às 21:01
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `controle_bens`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `movimentacoes`
--

CREATE TABLE `movimentacoes` (
  `id` int(11) NOT NULL,
  `id_movel` int(11) NOT NULL,
  `tipo_acao` varchar(20) DEFAULT NULL,
  `descricao_acao` text DEFAULT NULL,
  `local_anterior` varchar(100) DEFAULT NULL,
  `local_novo` varchar(100) DEFAULT NULL,
  `data_movimentacao` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `movimentacoes`
--

INSERT INTO `movimentacoes` (`id`, `id_movel`, `tipo_acao`, `descricao_acao`, `local_anterior`, `local_novo`, `data_movimentacao`) VALUES
(1, 9, 'edicao', 'Edição de informações. Motivo: so um teste\nAlterações: Nome: \'teste\' → \'mesa de professor\'', 'teste', NULL, '2025-09-01 13:58:59'),
(2, 22, 'exclusao', 'erro', 'sala 02', NULL, '2025-09-01 13:59:08'),
(3, 20, 'transferencia', 'Transferência de local. Motivo: so um teste\nLocal anterior: sala 01 → Novo local: sala02', 'sala 01', 'sala02', '2025-09-01 13:59:19'),
(4, 5, 'transferencia', 'Transferência de local. Motivo: so um teste\nLocal anterior: rgdfg → Novo local: sala de testes', 'rgdfg', 'sala de testes', '2025-09-01 13:59:38'),
(5, 9, 'transferencia', 'Transferência de local. Motivo: mudanças\nLocal anterior: teste → Novo local: sala de informática', 'teste', 'sala de informática', '2025-09-03 14:26:43'),
(6, 24, 'cadastro', 'Item cadastrado: Geladeira. Código: GD4021. Local: cozinha', NULL, 'cozinha', '2025-09-05 14:33:49'),
(7, 20, 'exclusao', 'parou de funcionar', 'sala02', NULL, '2025-09-05 14:34:19');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `movimentacoes`
--
ALTER TABLE `movimentacoes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_movel` (`id_movel`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `movimentacoes`
--
ALTER TABLE `movimentacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `movimentacoes`
--
ALTER TABLE `movimentacoes`
  ADD CONSTRAINT `movimentacoes_ibfk_1` FOREIGN KEY (`id_movel`) REFERENCES `moveis` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
