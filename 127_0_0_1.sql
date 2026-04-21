-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 22/08/2025 às 22:38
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
-- Banco de dados: `pastelaria_pedrenzo`
--
CREATE DATABASE IF NOT EXISTS `pastelaria_pedrenzo` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `pastelaria_pedrenzo`;

-- --------------------------------------------------------

--
-- Estrutura para tabela `bd_pastel`
--

CREATE TABLE `bd_pastel` (
  `codigo_pastel` int(11) NOT NULL,
  `sabor_pastel` varchar(40) NOT NULL,
  `preco` double NOT NULL,
  `imagem` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `bd_pastel`
--

INSERT INTO `bd_pastel` (`codigo_pastel`, `sabor_pastel`, `preco`, `imagem`) VALUES
(1, 'carne', 11, 'imagem'),
(4, 'escarola', 11, ''),
(5, 'Frango com catupiry', 11, ''),
(8, 'Calabresa com queijo(melhor pastel)', 10, ''),
(9, 'banana real', 6, '');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `bd_pastel`
--
ALTER TABLE `bd_pastel`
  ADD PRIMARY KEY (`codigo_pastel`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `bd_pastel`
--
ALTER TABLE `bd_pastel`
  MODIFY `codigo_pastel` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
