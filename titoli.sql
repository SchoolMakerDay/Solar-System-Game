-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 31.11.38.53:3306
-- Creato il: Dic 07, 2026 alle 10:18
-- Versione del server: 8.0.46-37
-- Versione PHP: 8.2.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `Sql936232_5`
--

-- --------------------------------------------------------

--
-- Struttura della tabella `titoli`
--

CREATE TABLE `titoli` (
  `punti` tinyint UNSIGNED NOT NULL,
  `titolo` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `titoli`
--

INSERT INTO `titoli` (`punti`, `titolo`) VALUES
(0, 'Recluta Spaziale in Addestramento'),
(1, 'Apprendista Osservatore Spaziale'),
(2, 'Cadetto dell\'Accademia Stellare'),
(3, 'Pilota della Flotta Spaziale'),
(4, 'Ufficiale Scientifico di Bordo'),
(5, 'Comandante Galattico Supremo');

--
-- Indici per le tabelle scaricate
--

--
-- Indici per le tabelle `titoli`
--
ALTER TABLE `titoli`
  ADD PRIMARY KEY (`punti`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
