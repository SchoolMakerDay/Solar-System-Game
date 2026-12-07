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
-- Struttura della tabella `risposte`
--

CREATE TABLE `risposte` (
  `id` int NOT NULL,
  `domanda_id` int NOT NULL,
  `testo` varchar(255) NOT NULL,
  `corretta` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dump dei dati per la tabella `risposte`
--

INSERT INTO `risposte` (`id`, `domanda_id`, `testo`, `corretta`) VALUES
(1, 1, 'Il Sole', 1),
(2, 1, 'La Luna', 0),
(3, 1, 'Giove', 0),
(4, 1, 'La Terra', 0),
(5, 2, '8', 1),
(6, 2, '7', 0),
(7, 2, '9', 0),
(8, 2, '10', 0),
(9, 3, 'Mercurio', 1),
(10, 3, 'Venere', 0),
(11, 3, 'Terra', 0),
(12, 3, 'Nettuno', 0),
(13, 4, 'Marte', 1),
(14, 4, 'Giove', 0),
(15, 4, 'Venere', 0),
(16, 4, 'Urano', 0),
(17, 5, 'Giove', 1),
(18, 5, 'Saturno', 0),
(19, 5, 'Terra', 0),
(20, 5, 'Marte', 0),
(21, 6, 'Saturno', 1),
(22, 6, 'Marte', 0),
(23, 6, 'Mercurio', 0),
(24, 6, 'Venere', 0),
(25, 7, 'La Luna', 1),
(26, 7, 'Phobos', 0),
(27, 7, 'Titano', 0),
(28, 7, 'Io', 0),
(29, 8, 'Una', 1),
(30, 8, 'Due', 0),
(31, 8, 'Quattro', 0),
(32, 8, 'Nessuna', 0),
(33, 9, 'Mercurio e Venere', 1),
(34, 9, 'Terra e Marte', 0),
(35, 9, 'Giove e Saturno', 0),
(36, 9, 'Urano e Nettuno', 0),
(37, 10, 'Phobos e Deimos', 1),
(38, 10, 'Io e Europa', 0),
(39, 10, 'Titano e Encelado', 0),
(40, 10, 'Tritone e Oberon', 0),
(41, 11, 'Nettuno', 1),
(42, 11, 'Urano', 0),
(43, 11, 'Saturno', 0),
(44, 11, 'Giove', 0),
(45, 12, 'Giove', 1),
(46, 12, 'Saturno', 0),
(47, 12, 'Marte', 0),
(48, 12, 'Terra', 0),
(49, 13, 'Ganimede', 1),
(50, 13, 'La Luna', 0),
(51, 13, 'Io', 0),
(52, 13, 'Encelado', 0),
(53, 14, 'Saturno', 1),
(54, 14, 'Giove', 0),
(55, 14, 'Urano', 0),
(56, 14, 'Nettuno', 0),
(57, 15, 'Venere', 1),
(58, 15, 'Mercurio', 0),
(59, 15, 'Marte', 0),
(60, 15, 'Giove', 0),
(61, 16, 'Urano', 1),
(62, 16, 'Nettuno', 0),
(63, 16, 'Marte', 0),
(64, 16, 'Terra', 0),
(65, 17, 'La Terra', 1),
(66, 17, 'Marte', 0),
(67, 17, 'Venere', 0),
(68, 17, 'Mercurio', 0),
(69, 18, 'Io', 1),
(70, 18, 'Europa', 0),
(71, 18, 'Callisto', 0),
(72, 18, 'La Luna', 0),
(73, 19, 'Europa', 1),
(74, 19, 'Io', 0),
(75, 19, 'La Luna', 0),
(76, 19, 'Phobos', 0),
(77, 20, 'Tritone', 1),
(78, 20, 'Titano', 0),
(79, 20, 'Oberon', 0),
(80, 20, 'Deimos', 0),
(81, 21, 'Ghiaccio e rocce', 1),
(82, 21, 'Solo gas', 0),
(83, 21, 'Acqua liquida', 0),
(84, 21, 'Fuoco e lava', 0),
(85, 22, 'Una tempesta gigantesca', 1),
(86, 22, 'Un grande vulcano', 0),
(87, 22, 'Un lago di lava', 0),
(88, 22, 'Una città spaziale', 0),
(89, 23, 'Un anno', 1),
(90, 23, 'Un giorno', 0),
(91, 23, 'Un mese', 0),
(92, 23, 'Dieci anni', 0),
(93, 24, 'Ne vediamo più o meno la parte illuminata dal Sole', 1),
(94, 24, 'Si scioglie e poi ricresce', 0),
(95, 24, 'Le nuvole la nascondono', 0),
(96, 24, 'Il Sole la spegne ogni sera', 0),
(97, 25, 'Mercurio, Venere, Terra e Marte', 1),
(98, 25, 'Giove, Saturno, Urano e Nettuno', 0),
(99, 25, 'Terra, Marte, Giove e Urano', 0),
(100, 25, 'Venere, Saturno, Nettuno e Marte', 0);

--
-- Indici per le tabelle scaricate
--

--
-- Indici per le tabelle `risposte`
--
ALTER TABLE `risposte`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_domanda` (`domanda_id`);

--
-- AUTO_INCREMENT per le tabelle scaricate
--

--
-- AUTO_INCREMENT per la tabella `risposte`
--
ALTER TABLE `risposte`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- Limiti per le tabelle scaricate
--

--
-- Limiti per la tabella `risposte`
--
ALTER TABLE `risposte`
  ADD CONSTRAINT `fk_risposte_domanda` FOREIGN KEY (`domanda_id`) REFERENCES `domande` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
