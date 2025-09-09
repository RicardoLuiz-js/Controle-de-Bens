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
-- Estrutura para tabela `moveis`
--

CREATE TABLE `moveis` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` text DEFAULT NULL,
  `localizacao` varchar(100) DEFAULT NULL,
  `numero_tombo` varchar(50) DEFAULT NULL,
  `data_cadastro` date DEFAULT curdate(),
  `excluido` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `moveis`
--

INSERT INTO `moveis` (`id`, `nome`, `descricao`, `localizacao`, `numero_tombo`, `data_cadastro`, `excluido`) VALUES
(1, 'Mesa de Reunião', 'Mesa grande de madeira com 8 lugares', 'Sala de Reunião', 'TMB001', '2025-08-01', 1),
(2, 'Cadeira Giratória', 'Cadeira preta com rodinhas e ajuste de altura', 'Escritório 2', 'TMB002', '2025-08-02', 1),
(3, 'Armário de Arquivos', 'Armário metálico com 4 gavetas', 'Arquivo Central', 'HGTY0', '2025-08-03', 1),
(4, 'Projetor Epson', 'Projetor multimídia modelo X200', 'Sala de Treinamento', 'TMB008', '2025-08-04', 1),
(5, 'Estante de Livros', 'Estante de madeira com 5 prateleiras', 'sala de testes', 'TMB004', '2025-08-05', 0),
(6, 'fgfdgfdgdfg', 'dfgdfgdfgd', 'gdgdgd', 'dfgdgdg', '2025-08-27', 1),
(7, 'Computador de ultima geração', 'Computador tecnológico', 'sala de informática', 'PC100', '2025-08-27', 1),
(8, 'egfhfgdsfds', 'dfsdgfds', 'gfdsadfdg', 'gdfsfgfh', '2025-08-27', 1),
(9, 'mesa de professor', 'teste', 'sala de informática', 'teste', '2025-08-27', 0),
(10, 'dfsgfhgdfsd', 'sdghjgfgdfsd', 'dsfghgdfs', 'sdfghfd', '2025-08-27', 1),
(11, 'Computador', 'computador positivo', 'sala de informatica', 'pc40029877', '2025-08-27', 0),
(12, 'jtuy6tergdthy44 t', '43t ergr aet4', '43trfd', '4trgdf', '2025-08-27', 1),
(13, 'ffdgdfggregdf', 'gfhdgsfsgdh', 'fdterfgtd', 'ggetwefddtwe', '2025-08-27', 1),
(14, 'dfghjgdfsd', 'dfgfhgfdd', 'asdfghgf', 'sasdsfgdf', '2025-08-27', 1),
(15, 'dfghjgdfsd', 'dfgfhgfdd', 'asdfghgf', 'sasdsfgdfggh', '2025-08-27', 1),
(16, 'ventilador', 'um ventilador de teto', 'sala 01', '456', '2025-08-27', 0),
(17, 'computador', 'testetstetses', 'sala 01', 'pc57t', '2025-08-27', 0),
(18, 'ventilador', 'ventilador de tetto', 'sala 01', 'vb5647', '2025-08-27', 0),
(19, 'ventilador', 'ventilador de tetto', 'sala 01', 'vb5646', '2025-08-27', 0),
(20, 'ventilador', 'ventilador de tetto', 'sala02', 'vb5644', '2025-08-27', 1),
(21, 'mesa de professor', 'uma mesa de professor', 'sala 01', 'mesa404', '2025-08-27', 0),
(22, 'cadeira', 'cadeira azul', 'sala 02', 'cd0', '2025-08-27', 1),
(23, 'cadeira', 'cadiera preta', 'sala 03', 'cd89', '2025-08-27', 0),
(24, 'Geladeira', 'uma geladeira 2 portas', 'cozinha', 'GD4021', '2025-09-05', 0);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `moveis`
--
ALTER TABLE `moveis`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero_tombo` (`numero_tombo`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `moveis`
--
ALTER TABLE `moveis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
