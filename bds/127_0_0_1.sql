-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 26/09/2025 às 21:51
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
(10, 'Frango com catupiry', 10.99, './imgs/0600ee0b749157a8c8397a6058d579d9.jpg'),
(11, 'Nordestino', 10.99, './imgs/9c5bcffab67e7d3add24ca55bd89880a.jpg'),
(12, 'Pizza de apapel', 10.99, './imgs/bfc651c52c53e657da1edd4d7da8fc7b.jpg   '),
(13, 'Portuguesa', 10.99, './imgs/2c845e333ca70b8770f8b70e88e36856.jpg'),
(14, 'Calabresa com queijo', 11.99, './imgs/5fab180ca630555e5acce26aecf6bbf9.jpg'),
(15, 'Banana real', 11.99, './imgs/711ecba4717fb20abc3791fbb1fe4518.jpg'),
(16, 'Vento', 4.99, './imgs/6bf7f4f6b2495c5e9cc00d68b09fbfac.jpg'),
(17, 'Bacon com chedar', 11.99, './imgs/bab676fa0bc14586133dae79ef6e872a.jpg'),
(18, 'Especial de carne ', 13.99, './imgs/4e88a7abd7230751cbaf7b3697125499.jpg'),
(19, 'Especial de Frango', 13.99, './imgs/d683a402af829028df1a958039c3be26.jpg'),
(20, 'Carne ', 10.99, './imgs/c42e64ec43374a58a64e142f5714b796.jpg'),
(21, 'Strogonoff', 12.99, './imgs/d3cbb99d65a3dcf34f74d1d1f341cd7b.jpg'),
(22, 'Salsicha', 6.99, './imgs/6767a34baf184297aa6b3f33cfb8b886.jpg'),
(23, 'Salmão', 15.99, './imgs/3715507ebbbd529e1efae1ad9c61506b.jpg'),
(24, 'Churrasco', 13.99, './imgs/1d8beda510e6eda5d1673fa2114813d8.jpg'),
(25, 'Sorvete', 13.99, './imgs/4758e92bfa086cb8d99d8029c957a9f7.jpg'),
(26, 'Romeu e Julieta', 13.99, './imgs/8d8f63240152ddad75e1c7504166cc6e.jpg'),
(27, 'Maçã', 11.99, './imgs/c290f59a050fedc34e77fa4ead671bbb.jpg'),
(28, 'Chocolate', 12.99, './imgs/daec1dd9c4f7081928cd70af9397fac7.jpg'),
(29, 'Banoffe', 13.99, './imgs/0867ef0c2c65b1a0d699f5c5bd5070e2.jpg'),
(30, 'Lendário ', 999.99, './imgs/fce74199eca97b8e66d0a23d9c0f5703.jpg '),
(31, 'Whatsapp', 999.99, './imgs/df1be73055e8e7f6a49b9add27765e33.jpg'),
(32, 'Minecraft', 999.99, './imgs/cecf45df3bf0ca7d59421855c4394539.jpg'),
(33, 'Pou', 999.99, './imgs/8adad7af1e9591aba02b2ab22b836546.jpg'),
(34, 'Teto', 999.99, './imgs/7a5aaaf680474c3d0c2c86715432b533.jpg'),
(35, 'TUNG TUNG TUNG TUNG TUNG SAHUR', 999.99, './imgs/d339284b9690fcec634b8892184af0c7.jpg'),
(36, 'Beatles', 999.99, './imgs/16556db22968f4c77cb9e7e6cb174f8b.jpg'),
(38, 'Ippo', 999.99, './imgs/e5fc074917a7b4924ac99b16d21b680a.jpg'),
(39, 'coiso', 987, './imgs/31855d60a197c9e65283f2f03075a69f.jpg '),
(40, 'Gyro Zeppeli', 999.99, './imgs/ca0c4bc0c9b3af2c11b79016417db904.jpg'),
(41, 'Johnny Joestar', 999.99, './imgs/0cb47093430376fac80aee43524b1395.jpg');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_user`
--

CREATE TABLE `tb_user` (
  `codigo` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(100) NOT NULL,
  `foto` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_user`
--

INSERT INTO `tb_user` (`codigo`, `nome`, `email`, `senha`, `foto`) VALUES
(4, 'Nyggerlas', 'nyggerlas@gmail.com', '$2y$10$Oia0U3X2iOPBE8nnX1GXPuQVmG3hiNYMPpC61iqE36UQX06ep6b/2', './imgUser/92cc3e1e5bb12a77aa8a217ff5805166.jpg');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `bd_pastel`
--
ALTER TABLE `bd_pastel`
  ADD PRIMARY KEY (`codigo_pastel`);

--
-- Índices de tabela `tb_user`
--
ALTER TABLE `tb_user`
  ADD PRIMARY KEY (`codigo`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `bd_pastel`
--
ALTER TABLE `bd_pastel`
  MODIFY `codigo_pastel` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT de tabela `tb_user`
--
ALTER TABLE `tb_user`
  MODIFY `codigo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
