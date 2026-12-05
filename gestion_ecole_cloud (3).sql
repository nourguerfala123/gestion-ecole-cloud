-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 02 déc. 2026 à 08:49
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `gestion_ecole_cloud`
--

-- --------------------------------------------------------

--
-- Structure de la table `absence_justifications`
--

CREATE TABLE `absence_justifications` (
  `s_no` int(11) NOT NULL,
  `attendence_id` int(11) NOT NULL,
  `student_id` varchar(40) NOT NULL,
  `parent_id` varchar(40) NOT NULL,
  `motif` varchar(500) NOT NULL,
  `statut` varchar(12) NOT NULL DEFAULT 'en_attente',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `acces_log`
--

CREATE TABLE `acces_log` (
  `s_no` int(11) NOT NULL,
  `user_id` varchar(40) NOT NULL,
  `message_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `admins`
--

CREATE TABLE `admins` (
  `s_no` int(20) NOT NULL,
  `id` varchar(30) NOT NULL,
  `fname` varchar(100) NOT NULL,
  `lname` varchar(100) NOT NULL,
  `dob` varchar(20) NOT NULL,
  `image` varchar(40) NOT NULL DEFAULT '1701517055user.png',
  `phone` varchar(20) NOT NULL,
  `gender` varchar(20) NOT NULL,
  `address` varchar(700) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Déchargement des données de la table `admins`
--

INSERT INTO `admins` (`s_no`, `id`, `fname`, `lname`, `dob`, `image`, `phone`, `gender`, `address`) VALUES
(2, 'A9876543210', 'Admin', 'Nour Guerfala', '12/11/2024', 'A98765432101718792069.png', '1234567890', 'male', 'no where');

-- --------------------------------------------------------

--
-- Structure de la table `affectations`
--

CREATE TABLE `affectations` (
  `s_no` int(11) NOT NULL,
  `teacher_id` varchar(40) NOT NULL,
  `class` varchar(20) NOT NULL,
  `section` varchar(10) NOT NULL DEFAULT 'A',
  `subject` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `affectations`
--

INSERT INTO `affectations` (`s_no`, `teacher_id`, `class`, `section`, `subject`) VALUES
(5, 'T1794763913', '11s', 'A', 'Math'),
(3, 'T1794763913', '12c', 'A', 'Math'),
(1, 'T1794763921', '12c', 'A', 'Arabe'),
(6, 'T1794763922', '11s', 'A', 'Français'),
(8, 'T1794763922', '7', 'A', 'Français'),
(4, 'T1794763923', '12c', 'A', 'English'),
(7, 'T1794763923', '7', 'A', 'English'),
(2, 'T1794763924', '12c', 'A', 'Histoire');

-- --------------------------------------------------------

--
-- Structure de la table `annonces`
--

CREATE TABLE `annonces` (
  `s_no` int(11) NOT NULL,
  `author_id` varchar(40) NOT NULL,
  `title` varchar(200) NOT NULL,
  `body` text NOT NULL,
  `audience` varchar(15) NOT NULL DEFAULT 'all',
  `correction_of` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `annonces`
--

INSERT INTO `annonces` (`s_no`, `author_id`, `title`, `body`, `audience`, `correction_of`, `created_at`) VALUES
(1, 'admin@@@@', 'Rentrée scolaire 2026-2027', 'Bienvenue à tous les élèves, parents et enseignants. Les cours reprennent lundi à 7h30.', 'all', NULL, '2026-09-14 08:00:00'),
(2, 'admin@@@@', 'Réunion parents-professeurs', 'Réunion le samedi 12 décembre à 10h. Merci de confirmer votre présence par message.', 'parents', NULL, '2026-11-24 11:30:00'),
(3, 'admin@@@@', 'Remise des notes', 'Merci de saisir les notes du premier trimestre avant le vendredi 4 décembre.', 'teachers', NULL, '2026-11-27 14:00:00');

-- --------------------------------------------------------

--
-- Structure de la table `attendence`
--

CREATE TABLE `attendence` (
  `s_no` int(20) NOT NULL,
  `student_id` varchar(40) NOT NULL,
  `attendence` varchar(10) NOT NULL,
  `class` varchar(30) NOT NULL,
  `section` varchar(5) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `annee_scolaire` varchar(9) NOT NULL DEFAULT '2026-2027'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `attendence`
--

INSERT INTO `attendence` (`s_no`, `student_id`, `attendence`, `class`, `section`, `date`, `annee_scolaire`) VALUES
(1, 'S1718791292', '1', '12c', 'A', '2024-06-19 15:32:37', '2026-2027'),
(2, 'S1718791292', '1', '12c', 'A', '2026-11-02 08:05:00', '2026-2027'),
(3, 'S1732800001', '1', '12c', 'A', '2026-11-02 08:05:00', '2026-2027'),
(4, 'S1732800002', '1', '12c', 'A', '2026-11-02 08:05:00', '2026-2027'),
(5, 'S1732800003', '1', '12c', 'A', '2026-11-02 08:05:00', '2026-2027'),
(6, 'S1732800004', '0', '11s', 'A', '2026-11-02 08:05:00', '2026-2027'),
(7, 'S1732800005', '1', '11s', 'A', '2026-11-02 08:05:00', '2026-2027'),
(8, 'S1732800006', '1', '11s', 'A', '2026-11-02 08:05:00', '2026-2027'),
(9, 'S1732800007', '1', '7', 'A', '2026-11-02 08:05:00', '2026-2027'),
(10, 'S1732800008', '1', '7', 'A', '2026-11-02 08:05:00', '2026-2027'),
(11, 'S1718791292', '1', '12c', 'A', '2026-11-03 08:05:00', '2026-2027'),
(12, 'S1732800001', '1', '12c', 'A', '2026-11-03 08:05:00', '2026-2027'),
(13, 'S1732800002', '1', '12c', 'A', '2026-11-03 08:05:00', '2026-2027'),
(14, 'S1732800003', '1', '12c', 'A', '2026-11-03 08:05:00', '2026-2027'),
(15, 'S1732800004', '1', '11s', 'A', '2026-11-03 08:05:00', '2026-2027'),
(16, 'S1732800005', '1', '11s', 'A', '2026-11-03 08:05:00', '2026-2027'),
(17, 'S1732800006', '0', '11s', 'A', '2026-11-03 08:05:00', '2026-2027'),
(18, 'S1732800007', '1', '7', 'A', '2026-11-03 08:05:00', '2026-2027'),
(19, 'S1732800008', '1', '7', 'A', '2026-11-03 08:05:00', '2026-2027'),
(20, 'S1718791292', '0', '12c', 'A', '2026-11-04 08:05:00', '2026-2027'),
(21, 'S1732800001', '1', '12c', 'A', '2026-11-04 08:05:00', '2026-2027'),
(22, 'S1732800002', '1', '12c', 'A', '2026-11-04 08:05:00', '2026-2027'),
(23, 'S1732800003', '0', '12c', 'A', '2026-11-04 08:05:00', '2026-2027'),
(24, 'S1732800004', '1', '11s', 'A', '2026-11-04 08:05:00', '2026-2027'),
(25, 'S1732800005', '1', '11s', 'A', '2026-11-04 08:05:00', '2026-2027'),
(26, 'S1732800006', '1', '11s', 'A', '2026-11-04 08:05:00', '2026-2027'),
(27, 'S1732800007', '1', '7', 'A', '2026-11-04 08:05:00', '2026-2027'),
(28, 'S1732800008', '1', '7', 'A', '2026-11-04 08:05:00', '2026-2027'),
(29, 'S1718791292', '1', '12c', 'A', '2026-11-05 08:05:00', '2026-2027'),
(30, 'S1732800001', '1', '12c', 'A', '2026-11-05 08:05:00', '2026-2027'),
(31, 'S1732800002', '1', '12c', 'A', '2026-11-05 08:05:00', '2026-2027'),
(32, 'S1732800003', '1', '12c', 'A', '2026-11-05 08:05:00', '2026-2027'),
(33, 'S1732800004', '1', '11s', 'A', '2026-11-05 08:05:00', '2026-2027'),
(34, 'S1732800005', '1', '11s', 'A', '2026-11-05 08:05:00', '2026-2027'),
(35, 'S1732800006', '1', '11s', 'A', '2026-11-05 08:05:00', '2026-2027'),
(36, 'S1732800007', '1', '7', 'A', '2026-11-05 08:05:00', '2026-2027'),
(37, 'S1732800008', '1', '7', 'A', '2026-11-05 08:05:00', '2026-2027'),
(38, 'S1718791292', '1', '12c', 'A', '2026-11-06 08:05:00', '2026-2027'),
(39, 'S1732800001', '1', '12c', 'A', '2026-11-06 08:05:00', '2026-2027'),
(40, 'S1732800002', '1', '12c', 'A', '2026-11-06 08:05:00', '2026-2027'),
(41, 'S1732800003', '1', '12c', 'A', '2026-11-06 08:05:00', '2026-2027'),
(42, 'S1732800004', '1', '11s', 'A', '2026-11-06 08:05:00', '2026-2027'),
(43, 'S1732800005', '1', '11s', 'A', '2026-11-06 08:05:00', '2026-2027'),
(44, 'S1732800006', '1', '11s', 'A', '2026-11-06 08:05:00', '2026-2027'),
(45, 'S1732800007', '0', '7', 'A', '2026-11-06 08:05:00', '2026-2027'),
(46, 'S1732800008', '1', '7', 'A', '2026-11-06 08:05:00', '2026-2027'),
(47, 'S1718791292', '1', '12c', 'A', '2026-11-09 08:05:00', '2026-2027'),
(48, 'S1732800001', '1', '12c', 'A', '2026-11-09 08:05:00', '2026-2027'),
(49, 'S1732800002', '1', '12c', 'A', '2026-11-09 08:05:00', '2026-2027'),
(50, 'S1732800003', '1', '12c', 'A', '2026-11-09 08:05:00', '2026-2027'),
(51, 'S1732800004', '1', '11s', 'A', '2026-11-09 08:05:00', '2026-2027'),
(52, 'S1732800005', '1', '11s', 'A', '2026-11-09 08:05:00', '2026-2027'),
(53, 'S1732800006', '1', '11s', 'A', '2026-11-09 08:05:00', '2026-2027'),
(54, 'S1732800007', '1', '7', 'A', '2026-11-09 08:05:00', '2026-2027'),
(55, 'S1732800008', '1', '7', 'A', '2026-11-09 08:05:00', '2026-2027'),
(56, 'S1718791292', '1', '12c', 'A', '2026-11-10 08:05:00', '2026-2027'),
(57, 'S1732800001', '1', '12c', 'A', '2026-11-10 08:05:00', '2026-2027'),
(58, 'S1732800002', '1', '12c', 'A', '2026-11-10 08:05:00', '2026-2027'),
(59, 'S1732800003', '1', '12c', 'A', '2026-11-10 08:05:00', '2026-2027'),
(60, 'S1732800004', '1', '11s', 'A', '2026-11-10 08:05:00', '2026-2027'),
(61, 'S1732800005', '1', '11s', 'A', '2026-11-10 08:05:00', '2026-2027'),
(62, 'S1732800006', '0', '11s', 'A', '2026-11-10 08:05:00', '2026-2027'),
(63, 'S1732800007', '1', '7', 'A', '2026-11-10 08:05:00', '2026-2027'),
(64, 'S1732800008', '1', '7', 'A', '2026-11-10 08:05:00', '2026-2027'),
(65, 'S1718791292', '1', '12c', 'A', '2026-11-11 08:05:00', '2026-2027'),
(66, 'S1732800001', '1', '12c', 'A', '2026-11-11 08:05:00', '2026-2027'),
(67, 'S1732800002', '1', '12c', 'A', '2026-11-11 08:05:00', '2026-2027'),
(68, 'S1732800003', '1', '12c', 'A', '2026-11-11 08:05:00', '2026-2027'),
(69, 'S1732800004', '1', '11s', 'A', '2026-11-11 08:05:00', '2026-2027'),
(70, 'S1732800005', '1', '11s', 'A', '2026-11-11 08:05:00', '2026-2027'),
(71, 'S1732800006', '0', '11s', 'A', '2026-11-11 08:05:00', '2026-2027'),
(72, 'S1732800007', '1', '7', 'A', '2026-11-11 08:05:00', '2026-2027'),
(73, 'S1732800008', '1', '7', 'A', '2026-11-11 08:05:00', '2026-2027'),
(74, 'S1718791292', '0', '12c', 'A', '2026-11-12 08:05:00', '2026-2027'),
(75, 'S1732800001', '1', '12c', 'A', '2026-11-12 08:05:00', '2026-2027'),
(76, 'S1732800002', '1', '12c', 'A', '2026-11-12 08:05:00', '2026-2027'),
(77, 'S1732800003', '1', '12c', 'A', '2026-11-12 08:05:00', '2026-2027'),
(78, 'S1732800004', '0', '11s', 'A', '2026-11-12 08:05:00', '2026-2027'),
(79, 'S1732800005', '0', '11s', 'A', '2026-11-12 08:05:00', '2026-2027'),
(80, 'S1732800006', '1', '11s', 'A', '2026-11-12 08:05:00', '2026-2027'),
(81, 'S1732800007', '1', '7', 'A', '2026-11-12 08:05:00', '2026-2027'),
(82, 'S1732800008', '0', '7', 'A', '2026-11-12 08:05:00', '2026-2027'),
(83, 'S1718791292', '1', '12c', 'A', '2026-11-13 08:05:00', '2026-2027'),
(84, 'S1732800001', '1', '12c', 'A', '2026-11-13 08:05:00', '2026-2027'),
(85, 'S1732800002', '1', '12c', 'A', '2026-11-13 08:05:00', '2026-2027'),
(86, 'S1732800003', '1', '12c', 'A', '2026-11-13 08:05:00', '2026-2027'),
(87, 'S1732800004', '1', '11s', 'A', '2026-11-13 08:05:00', '2026-2027'),
(88, 'S1732800005', '1', '11s', 'A', '2026-11-13 08:05:00', '2026-2027'),
(89, 'S1732800006', '1', '11s', 'A', '2026-11-13 08:05:00', '2026-2027'),
(90, 'S1732800007', '1', '7', 'A', '2026-11-13 08:05:00', '2026-2027'),
(91, 'S1732800008', '1', '7', 'A', '2026-11-13 08:05:00', '2026-2027'),
(92, 'S1718791292', '1', '12c', 'A', '2026-11-16 08:05:00', '2026-2027'),
(93, 'S1732800001', '1', '12c', 'A', '2026-11-16 08:05:00', '2026-2027'),
(94, 'S1732800002', '1', '12c', 'A', '2026-11-16 08:05:00', '2026-2027'),
(95, 'S1732800003', '1', '12c', 'A', '2026-11-16 08:05:00', '2026-2027'),
(96, 'S1732800004', '1', '11s', 'A', '2026-11-16 08:05:00', '2026-2027'),
(97, 'S1732800005', '1', '11s', 'A', '2026-11-16 08:05:00', '2026-2027'),
(98, 'S1732800006', '1', '11s', 'A', '2026-11-16 08:05:00', '2026-2027'),
(99, 'S1732800007', '1', '7', 'A', '2026-11-16 08:05:00', '2026-2027'),
(100, 'S1732800008', '1', '7', 'A', '2026-11-16 08:05:00', '2026-2027'),
(101, 'S1718791292', '1', '12c', 'A', '2026-11-17 08:05:00', '2026-2027'),
(102, 'S1732800001', '1', '12c', 'A', '2026-11-17 08:05:00', '2026-2027'),
(103, 'S1732800002', '0', '12c', 'A', '2026-11-17 08:05:00', '2026-2027'),
(104, 'S1732800003', '1', '12c', 'A', '2026-11-17 08:05:00', '2026-2027'),
(105, 'S1732800004', '1', '11s', 'A', '2026-11-17 08:05:00', '2026-2027'),
(106, 'S1732800005', '1', '11s', 'A', '2026-11-17 08:05:00', '2026-2027'),
(107, 'S1732800006', '1', '11s', 'A', '2026-11-17 08:05:00', '2026-2027'),
(108, 'S1732800007', '1', '7', 'A', '2026-11-17 08:05:00', '2026-2027'),
(109, 'S1732800008', '1', '7', 'A', '2026-11-17 08:05:00', '2026-2027'),
(110, 'S1718791292', '1', '12c', 'A', '2026-11-18 08:05:00', '2026-2027'),
(111, 'S1732800001', '1', '12c', 'A', '2026-11-18 08:05:00', '2026-2027'),
(112, 'S1732800002', '1', '12c', 'A', '2026-11-18 08:05:00', '2026-2027'),
(113, 'S1732800003', '0', '12c', 'A', '2026-11-18 08:05:00', '2026-2027'),
(114, 'S1732800004', '0', '11s', 'A', '2026-11-18 08:05:00', '2026-2027'),
(115, 'S1732800005', '1', '11s', 'A', '2026-11-18 08:05:00', '2026-2027'),
(116, 'S1732800006', '0', '11s', 'A', '2026-11-18 08:05:00', '2026-2027'),
(117, 'S1732800007', '1', '7', 'A', '2026-11-18 08:05:00', '2026-2027'),
(118, 'S1732800008', '1', '7', 'A', '2026-11-18 08:05:00', '2026-2027'),
(119, 'S1718791292', '1', '12c', 'A', '2026-11-19 08:05:00', '2026-2027'),
(120, 'S1732800001', '0', '12c', 'A', '2026-11-19 08:05:00', '2026-2027'),
(121, 'S1732800002', '1', '12c', 'A', '2026-11-19 08:05:00', '2026-2027'),
(122, 'S1732800003', '1', '12c', 'A', '2026-11-19 08:05:00', '2026-2027'),
(123, 'S1732800004', '1', '11s', 'A', '2026-11-19 08:05:00', '2026-2027'),
(124, 'S1732800005', '1', '11s', 'A', '2026-11-19 08:05:00', '2026-2027'),
(125, 'S1732800006', '1', '11s', 'A', '2026-11-19 08:05:00', '2026-2027'),
(126, 'S1732800007', '1', '7', 'A', '2026-11-19 08:05:00', '2026-2027'),
(127, 'S1732800008', '1', '7', 'A', '2026-11-19 08:05:00', '2026-2027'),
(128, 'S1718791292', '1', '12c', 'A', '2026-11-20 08:05:00', '2026-2027'),
(129, 'S1732800001', '1', '12c', 'A', '2026-11-20 08:05:00', '2026-2027'),
(130, 'S1732800002', '1', '12c', 'A', '2026-11-20 08:05:00', '2026-2027'),
(131, 'S1732800003', '1', '12c', 'A', '2026-11-20 08:05:00', '2026-2027'),
(132, 'S1732800004', '1', '11s', 'A', '2026-11-20 08:05:00', '2026-2027'),
(133, 'S1732800005', '1', '11s', 'A', '2026-11-20 08:05:00', '2026-2027'),
(134, 'S1732800006', '1', '11s', 'A', '2026-11-20 08:05:00', '2026-2027'),
(135, 'S1732800007', '0', '7', 'A', '2026-11-20 08:05:00', '2026-2027'),
(136, 'S1732800008', '1', '7', 'A', '2026-11-20 08:05:00', '2026-2027'),
(137, 'S1718791292', '1', '12c', 'A', '2026-11-23 08:05:00', '2026-2027'),
(138, 'S1732800001', '1', '12c', 'A', '2026-11-23 08:05:00', '2026-2027'),
(139, 'S1732800002', '0', '12c', 'A', '2026-11-23 08:05:00', '2026-2027'),
(140, 'S1732800003', '1', '12c', 'A', '2026-11-23 08:05:00', '2026-2027'),
(141, 'S1732800004', '1', '11s', 'A', '2026-11-23 08:05:00', '2026-2027'),
(142, 'S1732800005', '1', '11s', 'A', '2026-11-23 08:05:00', '2026-2027'),
(143, 'S1732800006', '1', '11s', 'A', '2026-11-23 08:05:00', '2026-2027'),
(144, 'S1732800007', '1', '7', 'A', '2026-11-23 08:05:00', '2026-2027'),
(145, 'S1732800008', '1', '7', 'A', '2026-11-23 08:05:00', '2026-2027'),
(146, 'S1718791292', '1', '12c', 'A', '2026-11-24 08:05:00', '2026-2027'),
(147, 'S1732800001', '1', '12c', 'A', '2026-11-24 08:05:00', '2026-2027'),
(148, 'S1732800002', '1', '12c', 'A', '2026-11-24 08:05:00', '2026-2027'),
(149, 'S1732800003', '1', '12c', 'A', '2026-11-24 08:05:00', '2026-2027'),
(150, 'S1732800004', '1', '11s', 'A', '2026-11-24 08:05:00', '2026-2027'),
(151, 'S1732800005', '1', '11s', 'A', '2026-11-24 08:05:00', '2026-2027'),
(152, 'S1732800006', '1', '11s', 'A', '2026-11-24 08:05:00', '2026-2027'),
(153, 'S1732800007', '1', '7', 'A', '2026-11-24 08:05:00', '2026-2027'),
(154, 'S1732800008', '1', '7', 'A', '2026-11-24 08:05:00', '2026-2027'),
(155, 'S1718791292', '1', '12c', 'A', '2026-11-25 08:05:00', '2026-2027'),
(156, 'S1732800001', '1', '12c', 'A', '2026-11-25 08:05:00', '2026-2027'),
(157, 'S1732800002', '0', '12c', 'A', '2026-11-25 08:05:00', '2026-2027'),
(158, 'S1732800003', '1', '12c', 'A', '2026-11-25 08:05:00', '2026-2027'),
(159, 'S1732800004', '1', '11s', 'A', '2026-11-25 08:05:00', '2026-2027'),
(160, 'S1732800005', '1', '11s', 'A', '2026-11-25 08:05:00', '2026-2027'),
(161, 'S1732800006', '1', '11s', 'A', '2026-11-25 08:05:00', '2026-2027'),
(162, 'S1732800007', '1', '7', 'A', '2026-11-25 08:05:00', '2026-2027'),
(163, 'S1732800008', '1', '7', 'A', '2026-11-25 08:05:00', '2026-2027'),
(164, 'S1718791292', '1', '12c', 'A', '2026-11-26 08:05:00', '2026-2027'),
(165, 'S1732800001', '1', '12c', 'A', '2026-11-26 08:05:00', '2026-2027'),
(166, 'S1732800002', '1', '12c', 'A', '2026-11-26 08:05:00', '2026-2027'),
(167, 'S1732800003', '1', '12c', 'A', '2026-11-26 08:05:00', '2026-2027'),
(168, 'S1732800004', '1', '11s', 'A', '2026-11-26 08:05:00', '2026-2027'),
(169, 'S1732800005', '1', '11s', 'A', '2026-11-26 08:05:00', '2026-2027'),
(170, 'S1732800006', '1', '11s', 'A', '2026-11-26 08:05:00', '2026-2027'),
(171, 'S1732800007', '1', '7', 'A', '2026-11-26 08:05:00', '2026-2027'),
(172, 'S1732800008', '1', '7', 'A', '2026-11-26 08:05:00', '2026-2027'),
(173, 'S1718791292', '1', '12c', 'A', '2026-11-27 08:05:00', '2026-2027'),
(174, 'S1732800001', '1', '12c', 'A', '2026-11-27 08:05:00', '2026-2027'),
(175, 'S1732800002', '1', '12c', 'A', '2026-11-27 08:05:00', '2026-2027'),
(176, 'S1732800003', '1', '12c', 'A', '2026-11-27 08:05:00', '2026-2027'),
(177, 'S1732800004', '1', '11s', 'A', '2026-11-27 08:05:00', '2026-2027'),
(178, 'S1732800005', '1', '11s', 'A', '2026-11-27 08:05:00', '2026-2027'),
(179, 'S1732800006', '1', '11s', 'A', '2026-11-27 08:05:00', '2026-2027'),
(180, 'S1732800007', '1', '7', 'A', '2026-11-27 08:05:00', '2026-2027'),
(181, 'S1732800008', '1', '7', 'A', '2026-11-27 08:05:00', '2026-2027');

-- --------------------------------------------------------

--
-- Structure de la table `buses`
--

CREATE TABLE `buses` (
  `s_no` int(11) NOT NULL,
  `bus_id` varchar(20) NOT NULL,
  `bus_title` varchar(100) NOT NULL,
  `bus_number` varchar(20) NOT NULL,
  `request` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `buses`
--

INSERT INTO `buses` (`s_no`, `bus_id`, `bus_title`, `bus_number`, `request`) VALUES
(10, '1718791847', 'Bus 1', 'XXXXXX', ''),
(11, '1718791949', 'Bus 2', '999999', ''),
(12, '1718791984', 'Another bus', 'OOOOOOOO', '');

-- --------------------------------------------------------

--
-- Structure de la table `bus_root`
--

CREATE TABLE `bus_root` (
  `s_no` int(11) NOT NULL,
  `bus_id` varchar(20) NOT NULL,
  `location` varchar(255) NOT NULL,
  `arrival_time` varchar(20) NOT NULL,
  `serial` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `bus_root`
--

INSERT INTO `bus_root` (`s_no`, `bus_id`, `location`, `arrival_time`, `serial`) VALUES
(7, '1718791847', 'Stop 1', '06:50 AM', 1),
(8, '1718791847', 'Stop 2', '07:00 AM', 2),
(9, '1718791847', 'Stop 3', '07:10 AM', 3),
(10, '1718791847', 'SCHOOL', '10:00 AM', 4),
(13, '1718791949', 'Stop z', '06:35 AM', 1),
(14, '1718791949', 'SCHOOL', '10:00 AM', 2),
(15, '1718791984', 'Stop x', '06:45 AM', 1),
(16, '1718791984', 'SCHOOL', '10:00 AM', 2);

-- --------------------------------------------------------

--
-- Structure de la table `bus_staff`
--

CREATE TABLE `bus_staff` (
  `s_no` int(11) NOT NULL,
  `id` varchar(20) NOT NULL,
  `bus_id` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `contact` varchar(10) NOT NULL,
  `role` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `bus_staff`
--

INSERT INTO `bus_staff` (`s_no`, `id`, `bus_id`, `name`, `contact`, `role`) VALUES
(1, 'B1718791847', '1718791847', 'driver ', '8080808080', 'driver'),
(2, 'B1718791847', '1718791847', 'helper ', '0000000000', 'helper'),
(3, 'B1718791949', '1718791949', 'driver 2', '7897898988', 'driver'),
(4, 'B1718791949', '1718791949', 'helper', '7897898988', 'helper'),
(5, 'B1718791984', '1718791984', 'another driver', '7897897898', 'driver'),
(6, 'B1718791984', '1718791984', 'another helper', '7894568796', 'helper');

-- --------------------------------------------------------

--
-- Structure de la table `classes`
--

CREATE TABLE `classes` (
  `s_no` int(10) NOT NULL,
  `class` varchar(20) NOT NULL,
  `section` varchar(1) NOT NULL,
  `fees` int(5) NOT NULL,
  `capacite` int(4) NOT NULL DEFAULT 30,
  `titulaire_id` varchar(40) DEFAULT NULL,
  `annee_scolaire` varchar(9) NOT NULL DEFAULT '2026-2027'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `classes`
--

INSERT INTO `classes` (`s_no`, `class`, `section`, `fees`, `capacite`, `titulaire_id`, `annee_scolaire`) VALUES
(1, '12c', 'A', 150, 30, 'T1794763921', '2026-2027'),
(2, '11s', 'A', 130, 28, 'T1794763922', '2026-2027'),
(3, '7', 'A', 100, 25, 'T1794763923', '2026-2027');

-- --------------------------------------------------------

--
-- Structure de la table `cours`
--

CREATE TABLE `cours` (
  `s_no` int(11) NOT NULL,
  `annee_scolaire` varchar(9) NOT NULL,
  `class` varchar(20) NOT NULL,
  `section` varchar(10) NOT NULL DEFAULT 'A',
  `subject` varchar(100) NOT NULL,
  `teacher_id` varchar(40) NOT NULL,
  `salle_id` int(11) DEFAULT NULL,
  `jour` tinyint(1) NOT NULL,
  `start_time` char(5) NOT NULL,
  `end_time` char(5) NOT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `cours`
--

INSERT INTO `cours` (`s_no`, `annee_scolaire`, `class`, `section`, `subject`, `teacher_id`, `salle_id`, `jour`, `start_time`, `end_time`, `deleted_at`) VALUES
(1, '2026-2027', '12c', 'A', 'Arabe', 'T1794763921', 1, 1, '08:00', '09:00', NULL),
(2, '2026-2027', '12c', 'A', 'Math', 'T1794763913', 1, 1, '09:00', '10:00', NULL),
(3, '2026-2027', '12c', 'A', 'English', 'T1794763923', 1, 1, '10:15', '11:15', NULL),
(4, '2026-2027', '12c', 'A', 'Histoire', 'T1794763924', 1, 2, '08:00', '09:00', NULL),
(5, '2026-2027', '12c', 'A', 'Arabe', 'T1794763921', 1, 2, '09:00', '10:00', NULL),
(6, '2026-2027', '12c', 'A', 'Math', 'T1794763913', 1, 3, '08:00', '09:00', NULL),
(7, '2026-2027', '12c', 'A', 'English', 'T1794763923', 1, 3, '09:00', '10:00', NULL),
(8, '2026-2027', '12c', 'A', 'Histoire', 'T1794763924', 1, 4, '10:15', '11:15', NULL),
(9, '2026-2027', '12c', 'A', 'Math', 'T1794763913', 1, 5, '08:00', '09:00', NULL),
(10, '2026-2027', '11s', 'A', 'Français', 'T1794763922', 2, 1, '08:00', '09:00', NULL),
(11, '2026-2027', '11s', 'A', 'Math', 'T1794763913', 2, 1, '09:00', '10:00', NULL),
(12, '2026-2027', '11s', 'A', 'Français', 'T1794763922', 2, 3, '09:00', '10:00', NULL),
(13, '2026-2027', '11s', 'A', 'Math', 'T1794763913', 2, 4, '08:00', '09:00', NULL),
(14, '2026-2027', '7', 'A', 'English', 'T1794763923', 3, 2, '08:00', '09:00', NULL),
(15, '2026-2027', '7', 'A', 'Français', 'T1794763922', 3, 2, '09:00', '10:00', NULL),
(16, '2026-2027', '7', 'A', 'English', 'T1794763923', 3, 4, '09:00', '10:00', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `devoirs`
--

CREATE TABLE `devoirs` (
  `s_no` int(11) NOT NULL,
  `annee_scolaire` varchar(9) NOT NULL,
  `class` varchar(20) NOT NULL,
  `section` varchar(10) NOT NULL DEFAULT 'A',
  `subject` varchar(100) NOT NULL,
  `teacher_id` varchar(40) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `due_date` datetime NOT NULL,
  `bareme` int(4) NOT NULL DEFAULT 20,
  `attachment` varchar(150) DEFAULT NULL,
  `correction_file` varchar(150) DEFAULT NULL,
  `correction_published` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `devoirs`
--

INSERT INTO `devoirs` (`s_no`, `annee_scolaire`, `class`, `section`, `subject`, `teacher_id`, `title`, `description`, `due_date`, `bareme`, `attachment`, `correction_file`, `correction_published`, `created_at`, `deleted_at`) VALUES
(1, '2026-2027', '12c', 'A', 'Arabe', 'T1794763921', 'Rédaction : ma ville', 'Rédigez un texte de 15 lignes sur votre ville.', '2026-11-25 23:59:00', 20, NULL, NULL, 1, '2026-11-15 10:00:00', NULL),
(2, '2026-2027', '12c', 'A', 'Math', 'T1794763913', 'Exercices page 52', 'Exercices 4 à 9 de la page 52 du manuel.', '2026-12-05 23:59:00', 20, NULL, NULL, 0, '2026-11-26 16:20:00', NULL),
(3, '2026-2027', '11s', 'A', 'Français', 'T1794763922', 'Résumé de texte', 'Résumez le texte étudié en classe (10 lignes maximum).', '2026-12-03 23:59:00', 10, NULL, NULL, 0, '2026-11-24 09:00:00', NULL),
(4, '2026-2027', '7', 'A', 'English', 'T1794763923', 'Present simple - exercises', 'Complete the worksheet about the present simple.', '2026-12-02 23:59:00', 20, NULL, NULL, 0, '2026-11-25 08:30:00', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `devoir_depots`
--

CREATE TABLE `devoir_depots` (
  `s_no` int(11) NOT NULL,
  `devoir_id` int(11) NOT NULL,
  `student_id` varchar(40) NOT NULL,
  `files` text DEFAULT NULL,
  `submitted_at` datetime NOT NULL DEFAULT current_timestamp(),
  `status` varchar(15) NOT NULL DEFAULT 'rendu',
  `note` decimal(5,2) DEFAULT NULL,
  `commentaire` text DEFAULT NULL,
  `graded_at` datetime DEFAULT NULL,
  `published` tinyint(1) NOT NULL DEFAULT 0,
  `seen_by_parent` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `devoir_depots`
--

INSERT INTO `devoir_depots` (`s_no`, `devoir_id`, `student_id`, `files`, `submitted_at`, `status`, `note`, `commentaire`, `graded_at`, `published`, `seen_by_parent`) VALUES
(1, 1, 'S1732800001', NULL, '2026-11-24 19:00:00', 'noté', 17.50, 'Très bon travail, soigné et bien structuré.', '2026-11-27 10:00:00', 1, 0),
(2, 1, 'S1732800002', NULL, '2026-11-25 22:10:00', 'noté', 14.00, 'Bien, attention à l\'orthographe.', '2026-11-27 10:05:00', 1, 0),
(3, 1, 'S1732800003', NULL, '2026-11-26 08:00:00', 'en_retard', NULL, NULL, NULL, 0, 0),
(4, 2, 'S1732800001', NULL, '2026-11-28 09:00:00', 'rendu', NULL, NULL, NULL, 0, 0);

-- --------------------------------------------------------

--
-- Structure de la table `exams`
--

CREATE TABLE `exams` (
  `s_no` int(20) NOT NULL,
  `exam_id` varchar(40) NOT NULL,
  `exam_title` varchar(512) NOT NULL,
  `subject` varchar(50) NOT NULL,
  `class` varchar(30) NOT NULL,
  `section` varchar(10) NOT NULL,
  `total_marks` varchar(10) NOT NULL,
  `passing_marks` varchar(10) NOT NULL,
  `timestamp` datetime NOT NULL DEFAULT current_timestamp(),
  `annee_scolaire` varchar(9) NOT NULL DEFAULT '2026-2027',
  `periode` varchar(10) NOT NULL DEFAULT 'T1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `exams`
--

INSERT INTO `exams` (`s_no`, `exam_id`, `exam_title`, `subject`, `class`, `section`, `total_marks`, `passing_marks`, `timestamp`, `annee_scolaire`, `periode`) VALUES
(3, 'E17187917486672ae442b976', 'Monthly test ', 'ALL', '12c', 'A', '100', '33', '2024-06-19 15:39:08', '2026-2027', 'T1'),
(5, 'E17187929656672b305cbb25', 'sldfj', 'ALL', '12c', 'A', '100', '33', '2024-06-19 15:59:25', '2026-2027', 'T1'),
(6, 'E17959000016740a1b2c3d4e', 'Devoir de synthèse 1', 'ALL', '11s', 'A', '100', '50', '2026-11-16 10:00:00', '2026-2027', 'T1'),
(7, 'E17959000026740a1b2c3d4f', 'Devoir de contrôle 1', 'ALL', '7', 'A', '100', '50', '2026-11-17 09:30:00', '2026-2027', 'T1');

-- --------------------------------------------------------

--
-- Structure de la table `feedback`
--

CREATE TABLE `feedback` (
  `s_no` int(11) NOT NULL,
  `sender_id` varchar(20) NOT NULL,
  `receiver_id` varchar(20) NOT NULL,
  `msg` varchar(500) NOT NULL,
  `timestamp` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `feedback`
--

INSERT INTO `feedback` (`s_no`, `sender_id`, `receiver_id`, `msg`, `timestamp`) VALUES
(9, 'T1794763921', 'S1732800001', 'Très bon travail ce mois-ci, continue ainsi !', '2026-11-20 13:00:00'),
(10, 'T1794763922', 'S1732800004', 'Peut mieux faire en expression écrite, relis tes textes avant de les rendre.', '2026-11-21 10:10:00'),
(11, 'A9876543210', 'S1732800003', 'Merci de régulariser tes absences auprès de l\'administration.', '2026-11-22 09:00:00'),
(12, 'T1794763923', 'S1732800007', 'Bravo pour ta participation en classe.', '2026-11-23 15:45:00');

-- --------------------------------------------------------

--
-- Structure de la table `fee_record`
--

CREATE TABLE `fee_record` (
  `s_no` int(11) NOT NULL,
  `id` varchar(20) NOT NULL,
  `month` varchar(20) NOT NULL,
  `other_collection` int(5) NOT NULL,
  `total` int(5) NOT NULL,
  `paid` int(5) NOT NULL,
  `balance` int(5) NOT NULL,
  `timestamp` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `fee_record`
--

INSERT INTO `fee_record` (`s_no`, `id`, `month`, `other_collection`, `total`, `paid`, `balance`, `timestamp`) VALUES
(1, 'S1732800001', 'October', 0, 150, 150, 0, '2026-11-03 10:00:00'),
(2, 'S1732800001', 'November', 0, 150, 150, 0, '2026-11-20 10:00:00'),
(3, 'S1732800002', 'October', 0, 150, 150, 0, '2026-11-03 10:00:00'),
(4, 'S1732800002', 'November', 0, 150, 150, 0, '2026-11-20 10:00:00'),
(5, 'S1732800003', 'October', 0, 150, 150, 0, '2026-11-03 10:00:00'),
(6, 'S1732800003', 'November', 0, 150, 75, 75, '2026-11-20 10:00:00'),
(7, 'S1732800004', 'October', 0, 130, 130, 0, '2026-11-03 10:00:00'),
(8, 'S1732800004', 'November', 0, 130, 130, 0, '2026-11-20 10:00:00'),
(9, 'S1732800005', 'October', 0, 130, 130, 0, '2026-11-03 10:00:00'),
(10, 'S1732800005', 'November', 0, 130, 130, 0, '2026-11-20 10:00:00'),
(11, 'S1732800006', 'October', 0, 130, 130, 0, '2026-11-03 10:00:00'),
(12, 'S1732800006', 'November', 0, 130, 65, 65, '2026-11-20 10:00:00'),
(13, 'S1732800007', 'October', 0, 100, 100, 0, '2026-11-03 10:00:00'),
(14, 'S1732800007', 'November', 0, 100, 100, 0, '2026-11-20 10:00:00'),
(15, 'S1732800008', 'October', 0, 100, 100, 0, '2026-11-03 10:00:00'),
(16, 'S1732800008', 'November', 0, 100, 100, 0, '2026-11-20 10:00:00'),
(17, 'S1718791292', 'October', 0, 150, 150, 0, '2026-11-03 10:00:00');

-- --------------------------------------------------------

--
-- Structure de la table `journal`
--

CREATE TABLE `journal` (
  `s_no` int(11) NOT NULL,
  `user_id` varchar(40) NOT NULL,
  `role` varchar(20) NOT NULL,
  `action` varchar(20) NOT NULL,
  `entity` varchar(40) NOT NULL,
  `entity_id` varchar(40) DEFAULT NULL,
  `old_values` mediumtext DEFAULT NULL,
  `new_values` mediumtext DEFAULT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `journal`
--

INSERT INTO `journal` (`s_no`, `user_id`, `role`, `action`, `entity`, `entity_id`, `old_values`, `new_values`, `ip`, `created_at`) VALUES
(1, 'C1732900001', 'accountant', 'create', 'paiements', '1', NULL, '{\"montant\":\"50\"}', '127.0.0.1', '2026-09-10 09:00:00'),
(2, 'admin@@@@', 'admin', 'create', 'annonces', '1', NULL, '{\"title\":\"Rentrée scolaire 2026-2027\"}', '127.0.0.1', '2026-09-14 08:00:00');

-- --------------------------------------------------------

--
-- Structure de la table `leaves`
--

CREATE TABLE `leaves` (
  `s_no` int(10) NOT NULL,
  `sender_id` varchar(20) NOT NULL,
  `send_date` datetime NOT NULL DEFAULT current_timestamp(),
  `leave_type` varchar(100) NOT NULL,
  `leave_desc` varchar(255) NOT NULL,
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `status` varchar(10) NOT NULL DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `leaves`
--

INSERT INTO `leaves` (`s_no`, `sender_id`, `send_date`, `leave_type`, `leave_desc`, `start_date`, `end_date`, `status`) VALUES
(14, 'T1794763921', '2026-11-18 09:00:00', 'Maladie', 'Grippe, certificat médical fourni.', '2026-11-19 00:00:00', '2026-11-21 00:00:00', 'approved'),
(15, 'T1794763922', '2026-11-24 10:30:00', 'Raison personnelle', 'Démarches administratives.', '2026-12-01 00:00:00', '2026-12-01 00:00:00', 'pending'),
(16, 'S1732800002', '2026-11-23 08:15:00', 'Maladie', 'Rendez-vous médical.', '2026-11-24 00:00:00', '2026-11-25 00:00:00', 'approved'),
(17, 'S1732800005', '2026-11-25 12:00:00', 'Événement familial', 'Mariage dans la famille.', '2026-12-04 00:00:00', '2026-12-05 00:00:00', 'pending'),
(18, 'T1794763924', '2026-11-26 09:45:00', 'Formation', 'Stage de formation pédagogique.', '2026-12-08 00:00:00', '2026-12-09 00:00:00', 'rejected');

-- --------------------------------------------------------

--
-- Structure de la table `marks`
--

CREATE TABLE `marks` (
  `s_no` int(20) NOT NULL,
  `exam_id` varchar(40) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `student_id` varchar(40) NOT NULL,
  `marks` varchar(10) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `marks`
--

INSERT INTO `marks` (`s_no`, `exam_id`, `subject`, `student_id`, `marks`) VALUES
(1, 'E17187917486672ae442b976', 'Arabe', 'S1718791292', '86'),
(2, 'E17187917486672ae442b976', 'Commerce', 'S1718791292', '62'),
(3, 'E17187917486672ae442b976', 'English', 'S1718791292', '59'),
(4, 'E17187928006672b26095672', 'Arabe', 'S1718791292', '33'),
(5, 'E17187929656672b305cbb25', 'Arabe', 'S1718791292', '55'),
(6, 'E17187929656672b305cbb25', 'Commerce', 'S1718791292', '55'),
(7, 'E17187929656672b305cbb25', 'English', 'S1718791292', '21'),
(8, 'E17187917486672ae442b976', 'Arabe', 'S1732800001', '43'),
(9, 'E17187917486672ae442b976', 'Commerce', 'S1732800001', '68'),
(10, 'E17187917486672ae442b976', 'English', 'S1732800001', '92'),
(11, 'E17187917486672ae442b976', 'Arabe', 'S1732800002', '93'),
(12, 'E17187917486672ae442b976', 'Commerce', 'S1732800002', '41'),
(13, 'E17187917486672ae442b976', 'English', 'S1732800002', '56'),
(14, 'E17187917486672ae442b976', 'Arabe', 'S1732800003', '81'),
(15, 'E17187917486672ae442b976', 'Commerce', 'S1732800003', '90'),
(16, 'E17187917486672ae442b976', 'English', 'S1732800003', '84'),
(17, 'E17187929656672b305cbb25', 'Arabe', 'S1732800001', '58'),
(18, 'E17187929656672b305cbb25', 'Commerce', 'S1732800001', '28'),
(19, 'E17187929656672b305cbb25', 'English', 'S1732800001', '38'),
(20, 'E17187929656672b305cbb25', 'Arabe', 'S1732800002', '42'),
(21, 'E17187929656672b305cbb25', 'Commerce', 'S1732800002', '64'),
(22, 'E17187929656672b305cbb25', 'English', 'S1732800002', '40'),
(23, 'E17187929656672b305cbb25', 'Arabe', 'S1732800003', '85'),
(24, 'E17187929656672b305cbb25', 'Commerce', 'S1732800003', '29'),
(25, 'E17187929656672b305cbb25', 'English', 'S1732800003', '90'),
(26, 'E17959000016740a1b2c3d4e', 'Arabe', 'S1732800004', '68'),
(27, 'E17959000016740a1b2c3d4e', 'Français', 'S1732800004', '54'),
(28, 'E17959000016740a1b2c3d4e', 'English', 'S1732800004', '78'),
(29, 'E17959000016740a1b2c3d4e', 'Math', 'S1732800004', '60'),
(30, 'E17959000016740a1b2c3d4e', 'Arabe', 'S1732800005', '72'),
(31, 'E17959000016740a1b2c3d4e', 'Français', 'S1732800005', '73'),
(32, 'E17959000016740a1b2c3d4e', 'English', 'S1732800005', '76'),
(33, 'E17959000016740a1b2c3d4e', 'Math', 'S1732800005', '93'),
(34, 'E17959000016740a1b2c3d4e', 'Arabe', 'S1732800006', '37'),
(35, 'E17959000016740a1b2c3d4e', 'Français', 'S1732800006', '71'),
(36, 'E17959000016740a1b2c3d4e', 'English', 'S1732800006', '39'),
(37, 'E17959000016740a1b2c3d4e', 'Math', 'S1732800006', '65'),
(38, 'E17959000026740a1b2c3d4f', 'Arabe', 'S1732800007', '64'),
(39, 'E17959000026740a1b2c3d4f', 'Français', 'S1732800007', '86'),
(40, 'E17959000026740a1b2c3d4f', 'Math', 'S1732800007', '46'),
(41, 'E17959000026740a1b2c3d4f', 'Sciences', 'S1732800007', '67'),
(42, 'E17959000026740a1b2c3d4f', 'Arabe', 'S1732800008', '31'),
(43, 'E17959000026740a1b2c3d4f', 'Français', 'S1732800008', '75'),
(44, 'E17959000026740a1b2c3d4f', 'Math', 'S1732800008', '74'),
(45, 'E17959000026740a1b2c3d4f', 'Sciences', 'S1732800008', '87');

-- --------------------------------------------------------

--
-- Structure de la table `messages`
--

CREATE TABLE `messages` (
  `s_no` int(11) NOT NULL,
  `sender_id` varchar(40) NOT NULL,
  `sender_role` varchar(20) NOT NULL,
  `subject` varchar(200) NOT NULL,
  `body` text NOT NULL,
  `attachment` varchar(150) DEFAULT NULL,
  `student_id` varchar(40) DEFAULT NULL,
  `kind` varchar(15) NOT NULL DEFAULT 'message',
  `is_draft` tinyint(1) NOT NULL DEFAULT 0,
  `reply_to` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `sent_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `messages`
--

INSERT INTO `messages` (`s_no`, `sender_id`, `sender_role`, `subject`, `body`, `attachment`, `student_id`, `kind`, `is_draft`, `reply_to`, `created_at`, `sent_at`) VALUES
(1, 'T1794763921', 'teacher', 'Progrès de Yasmine', 'Bonjour, Yasmine fait de très bons progrès en arabe ce trimestre. Je vous invite à continuer à l\'encourager à la maison.', NULL, 'S1732800001', 'message', 0, NULL, '2026-11-20 13:00:00', '2026-11-20 13:00:00'),
(2, 'P1732900001', 'parent', 'Re: Progrès de Yasmine', 'Merci beaucoup pour ce retour, nous allons continuer. Pouvons-nous nous voir la semaine prochaine ?', NULL, 'S1732800001', 'message', 0, 1, '2026-11-20 18:30:00', '2026-11-20 18:30:00'),
(3, 'admin@@@@', 'admin', 'Réunion parents-professeurs', 'Chers parents, la réunion parents-professeurs aura lieu le samedi 12 décembre à 10h dans la salle polyvalente.', NULL, NULL, 'message', 0, NULL, '2026-11-24 11:30:00', '2026-11-24 11:30:00'),
(4, 'C1732900001', 'accountant', 'Paiement reçu - R2026-00002', 'Bonjour, nous avons bien reçu un paiement de 150.00 pour Scolarité - Tranche 1 le 05/10/2026 (mode : virement). Nouveau solde restant : 300.00.', NULL, 'S1732800001', 'auto', 0, NULL, '2026-10-05 10:00:00', '2026-10-05 10:00:00'),
(5, 'T1794763921', 'teacher', 'Sortie pédagogique (brouillon)', 'Brouillon : informer les parents de la sortie au musée.', NULL, NULL, 'message', 1, NULL, '2026-11-27 09:00:00', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `message_log`
--

CREATE TABLE `message_log` (
  `s_no` int(11) NOT NULL,
  `message_id` int(11) NOT NULL,
  `recipient_id` varchar(40) NOT NULL,
  `canal` varchar(15) NOT NULL,
  `statut` varchar(20) NOT NULL,
  `detail` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `message_log`
--

INSERT INTO `message_log` (`s_no`, `message_id`, `recipient_id`, `canal`, `statut`, `detail`, `created_at`) VALUES
(1, 1, 'P1732900001', 'interne', 'envoyé', NULL, '2026-12-01 09:37:51'),
(2, 4, 'P1732900001', 'interne', 'envoyé', NULL, '2026-12-01 09:37:51'),
(3, 4, 'P1732900001', 'email', 'journalisé', 'SMTP non configuré', '2026-12-01 09:37:51');

-- --------------------------------------------------------

--
-- Structure de la table `message_recipients`
--

CREATE TABLE `message_recipients` (
  `s_no` int(11) NOT NULL,
  `message_id` int(11) NOT NULL,
  `recipient_id` varchar(40) NOT NULL,
  `read_at` datetime DEFAULT NULL,
  `hidden` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `message_recipients`
--

INSERT INTO `message_recipients` (`s_no`, `message_id`, `recipient_id`, `read_at`, `hidden`) VALUES
(1, 1, 'P1732900001', '2026-11-20 14:00:00', 0),
(2, 2, 'T1794763921', NULL, 0),
(3, 3, 'P1732900001', NULL, 0),
(4, 3, 'P1732900002', NULL, 0),
(5, 3, 'P1732900003', NULL, 0),
(6, 3, 'P1732900004', NULL, 0),
(7, 3, 'P1732900005', NULL, 0),
(8, 3, 'P1732900006', NULL, 0),
(9, 4, 'P1732900001', '2026-10-05 12:00:00', 0);

-- --------------------------------------------------------

--
-- Structure de la table `notes`
--

CREATE TABLE `notes` (
  `s_no` int(20) NOT NULL,
  `sender_id` varchar(40) NOT NULL,
  `editor_id` varchar(40) NOT NULL,
  `class` varchar(50) NOT NULL,
  `subject` varchar(100) NOT NULL,
  `title` varchar(100) NOT NULL,
  `comment` varchar(1000) NOT NULL,
  `file` varchar(50) NOT NULL,
  `timestamp` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `notes`
--

INSERT INTO `notes` (`s_no`, `sender_id`, `editor_id`, `class`, `subject`, `title`, `comment`, `file`, `timestamp`) VALUES
(2, 'T1794763921', 'T1794763921', '12c', 'Arabe', 'Chapitre 1 - Grammaire', 'Résumé du premier chapitre et exercices corrigés.', 'cours_arabe_chapitre1.pdf', '2026-11-10 11:00:00'),
(3, 'T1794763922', 'T1794763922', '11s', 'Français', 'Le texte argumentatif', 'Fiche méthode pour rédiger un texte argumentatif.', 'cours_francais_argumentatif.pdf', '2026-11-12 14:30:00'),
(4, 'T1794763923', 'T1794763923', '7', 'English', 'Present simple', 'Rappel de cours et exercices sur le présent simple.', 'cours_english_present_simple.pdf', '2026-11-15 09:20:00');

-- --------------------------------------------------------

--
-- Structure de la table `notice`
--

CREATE TABLE `notice` (
  `s_no` int(20) NOT NULL,
  `sender_id` varchar(40) NOT NULL,
  `editor_id` varchar(40) NOT NULL,
  `title` varchar(100) NOT NULL,
  `body` varchar(1000) NOT NULL,
  `file` varchar(100) NOT NULL,
  `importance` varchar(5) NOT NULL DEFAULT '1',
  `timestamp` datetime NOT NULL DEFAULT current_timestamp(),
  `role` varchar(11) NOT NULL,
  `class` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `notice`
--

INSERT INTO `notice` (`s_no`, `sender_id`, `editor_id`, `title`, `body`, `file`, `importance`, `timestamp`, `role`, `class`) VALUES
(55, 'A9876543210', 'A9876543210', 'Rentrée scolaire 2026-2027', 'Nous souhaitons la bienvenue à tous les élèves et enseignants. Les cours reprennent lundi à 7h30.', '', '1', '2026-09-14 08:00:00', 'all', 'all'),
(56, 'A9876543210', 'A9876543210', 'Réunion parents-professeurs', 'Une réunion est organisée le samedi 12 décembre à 10h dans la salle polyvalente. Votre présence est importante.', '', '2', '2026-11-24 11:30:00', 'all', 'all'),
(57, 'A9876543210', 'A9876543210', 'Examens du premier trimestre', 'Les devoirs de synthèse débutent le 7 décembre. Consultez l\'emploi du temps affiché dans chaque classe.', '', '3', '2026-11-26 09:15:00', 'student', 'all'),
(58, 'A9876543210', 'A9876543210', 'Remise des notes', 'Merci de saisir les notes du devoir de contrôle avant le vendredi 4 décembre.', '', '2', '2026-11-27 14:00:00', 'teacher', 'all');

-- --------------------------------------------------------

--
-- Structure de la table `notifications`
--

CREATE TABLE `notifications` (
  `s_no` int(20) NOT NULL,
  `sender_id` varchar(40) NOT NULL,
  `class` varchar(30) NOT NULL,
  `section` varchar(10) NOT NULL,
  `type` varchar(10) NOT NULL,
  `title` varchar(100) NOT NULL,
  `message` varchar(1000) NOT NULL,
  `file` varchar(50) NOT NULL,
  `datetime` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `notifications`
--

INSERT INTO `notifications` (`s_no`, `sender_id`, `class`, `section`, `type`, `title`, `message`, `file`, `datetime`) VALUES
(1, 'A9876543210', '12c', 'A', 'info', 'Sortie pédagogique', 'Une sortie au musée de Nabeul est prévue jeudi prochain.', '', '2026-11-25 10:00:00'),
(2, 'T1794763913', '11s', 'A', 'devoir', 'Devoir de maths', 'Exercices 4 à 9 de la page 52 à rendre lundi.', '', '2026-11-26 16:20:00'),
(3, 'A9876543210', '7', 'A', 'info', 'Cantine', 'Le menu de la semaine est affiché à l\'entrée.', '', '2026-11-27 08:40:00');

-- --------------------------------------------------------

--
-- Structure de la table `paiements`
--

CREATE TABLE `paiements` (
  `s_no` int(11) NOT NULL,
  `recu_no` varchar(30) DEFAULT NULL,
  `student_id` varchar(40) NOT NULL,
  `annee_scolaire` varchar(9) NOT NULL,
  `type` varchar(20) NOT NULL DEFAULT 'scolarite',
  `libelle` varchar(80) NOT NULL DEFAULT '',
  `montant` decimal(10,2) NOT NULL,
  `mode` varchar(20) NOT NULL DEFAULT 'especes',
  `reference` varchar(60) DEFAULT NULL,
  `date_paiement` date NOT NULL,
  `note` varchar(255) DEFAULT NULL,
  `created_by` varchar(40) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `paiements`
--

INSERT INTO `paiements` (`s_no`, `recu_no`, `student_id`, `annee_scolaire`, `type`, `libelle`, `montant`, `mode`, `reference`, `date_paiement`, `note`, `created_by`, `created_at`, `deleted_at`) VALUES
(1, 'R2026-00001', 'S1732800001', '2026-2027', 'inscription', 'Inscription', 50.00, 'especes', NULL, '2026-09-10', NULL, 'C1732900001', '2026-12-01 09:37:51', NULL),
(2, 'R2026-00002', 'S1732800001', '2026-2027', 'scolarite', 'Scolarité - Tranche 1', 150.00, 'virement', NULL, '2026-10-05', NULL, 'C1732900001', '2026-12-01 09:37:51', NULL),
(3, 'R2026-00003', 'S1732800002', '2026-2027', 'inscription', 'Inscription', 50.00, 'especes', NULL, '2026-09-11', NULL, 'C1732900001', '2026-12-01 09:37:51', NULL),
(4, 'R2026-00004', 'S1732800002', '2026-2027', 'scolarite', 'Scolarité - Tranche 1', 150.00, 'mobile_money', NULL, '2026-10-06', NULL, 'C1732900001', '2026-12-01 09:37:51', NULL),
(5, 'R2026-00005', 'S1732800002', '2026-2027', 'scolarite', 'Scolarité - Tranche 2', 75.00, 'especes', NULL, '2026-11-20', NULL, 'C1732900001', '2026-12-01 09:37:51', NULL),
(6, 'R2026-00006', 'S1732800003', '2026-2027', 'inscription', 'Inscription', 50.00, 'especes', NULL, '2026-09-12', NULL, 'C1732900001', '2026-12-01 09:37:51', NULL),
(7, 'R2026-00007', 'S1732800004', '2026-2027', 'inscription', 'Inscription', 50.00, 'virement', NULL, '2026-09-12', NULL, 'C1732900001', '2026-12-01 09:37:51', NULL),
(8, 'R2026-00008', 'S1732800004', '2026-2027', 'scolarite', 'Scolarité - Tranche 1', 130.00, 'virement', NULL, '2026-10-08', NULL, 'C1732900001', '2026-12-01 09:37:51', NULL),
(9, 'R2026-00009', 'S1732800005', '2026-2027', 'inscription', 'Inscription', 50.00, 'especes', NULL, '2026-09-15', NULL, 'C1732900001', '2026-12-01 09:37:51', NULL),
(10, 'R2026-00010', 'S1732800007', '2026-2027', 'inscription', 'Inscription', 40.00, 'especes', NULL, '2026-09-13', NULL, 'C1732900001', '2026-12-01 09:37:51', NULL),
(11, 'R2026-00011', 'S1732800007', '2026-2027', 'scolarite', 'Scolarité - Tranche 1', 100.00, 'mobile_money', NULL, '2026-10-09', NULL, 'C1732900001', '2026-12-01 09:37:51', NULL),
(12, 'R2026-00012', 'S1718791292', '2026-2027', 'inscription', 'Inscription', 50.00, 'especes', NULL, '2026-09-09', NULL, 'C1732900001', '2026-12-01 09:37:51', NULL),
(13, 'R2026-00013', 'S1718791292', '2026-2027', 'scolarite', 'Scolarité - Tranche 1', 150.00, 'especes', NULL, '2026-10-03', NULL, 'C1732900001', '2026-12-01 09:37:51', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `parent_students`
--

CREATE TABLE `parent_students` (
  `s_no` int(11) NOT NULL,
  `parent_id` varchar(40) NOT NULL,
  `student_id` varchar(40) NOT NULL,
  `relation` varchar(30) NOT NULL DEFAULT 'Parent'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `parent_students`
--

INSERT INTO `parent_students` (`s_no`, `parent_id`, `student_id`, `relation`) VALUES
(1, 'P1732900001', 'S1732800001', 'Père'),
(2, 'P1732900002', 'S1732800002', 'Père'),
(3, 'P1732900003', 'S1732800003', 'Père'),
(4, 'P1732900004', 'S1732800004', 'Père'),
(5, 'P1732900005', 'S1732800007', 'Père'),
(6, 'P1732900006', 'S1718791292', 'Père');

-- --------------------------------------------------------

--
-- Structure de la table `payroll`
--

CREATE TABLE `payroll` (
  `s_no` int(11) NOT NULL,
  `id` varchar(30) NOT NULL,
  `amount` int(11) NOT NULL,
  `date` varchar(30) NOT NULL,
  `name` varchar(50) NOT NULL,
  `account_no` varchar(40) NOT NULL,
  `ifsc_code` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `payroll`
--

INSERT INTO `payroll` (`s_no`, `id`, `amount`, `date`, `name`, `account_no`, `ifsc_code`) VALUES
(1, 'T1794763913', 1400, '2026-10-31', 'sabrine trabelsi', '08 006 0123 4567 8912 01', 'BIAT'),
(2, 'T1794763913', 1450, '2026-11-27', 'sabrine trabelsi', '08 006 0123 4567 8912 02', 'BIAT'),
(3, 'T1794763921', 1400, '2026-10-31', 'Mohamed Ben Salah', '08 006 0123 4567 8912 03', 'BIAT'),
(4, 'T1794763921', 1450, '2026-11-27', 'Mohamed Ben Salah', '08 006 0123 4567 8912 04', 'BIAT'),
(5, 'T1794763922', 1400, '2026-10-31', 'Ines Gharbi', '08 006 0123 4567 8912 05', 'BIAT'),
(6, 'T1794763922', 1450, '2026-11-27', 'Ines Gharbi', '08 006 0123 4567 8912 06', 'BIAT'),
(7, 'T1794763923', 1400, '2026-10-31', 'Karim Mejri', '08 006 0123 4567 8912 07', 'BIAT'),
(8, 'T1794763923', 1450, '2026-11-27', 'Karim Mejri', '08 006 0123 4567 8912 08', 'BIAT'),
(9, 'T1794763924', 1400, '2026-10-31', 'Amel Jlassi', '08 006 0123 4567 8912 09', 'BIAT'),
(10, 'T1794763924', 1450, '2026-11-27', 'Amel Jlassi', '08 006 0123 4567 8912 10', 'BIAT');

-- --------------------------------------------------------

--
-- Structure de la table `preinscriptions`
--

CREATE TABLE `preinscriptions` (
  `s_no` int(11) NOT NULL,
  `enfant_prenom` varchar(100) NOT NULL,
  `enfant_nom` varchar(100) NOT NULL,
  `dob` varchar(15) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `niveau` varchar(20) NOT NULL,
  `parent_nom` varchar(150) NOT NULL,
  `parent_email` varchar(150) NOT NULL,
  `parent_phone` varchar(30) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `medical` text DEFAULT NULL,
  `consent_rgpd` tinyint(1) NOT NULL DEFAULT 0,
  `status` varchar(12) NOT NULL DEFAULT 'pending',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `processed_by` varchar(40) DEFAULT NULL,
  `processed_at` datetime DEFAULT NULL,
  `student_id` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `preinscriptions`
--

INSERT INTO `preinscriptions` (`s_no`, `enfant_prenom`, `enfant_nom`, `dob`, `gender`, `niveau`, `parent_nom`, `parent_email`, `parent_phone`, `address`, `medical`, `consent_rgpd`, `status`, `created_at`, `processed_by`, `processed_at`, `student_id`) VALUES
(1, 'Rayan', 'Mansour', '14-03-2014', 'Male', '7', 'Slim Mansour', 'slim.mansour@example.com', '20111222', 'Nabeul', 'Allergie aux arachides', 1, 'pending', '2026-11-26 10:15:00', NULL, NULL, NULL),
(2, 'Eya', 'Ferchichi', '02-09-2013', 'Female', '7', 'Samia Ferchichi', 'samia.ferchichi@example.com', '25333444', 'Hammamet', '', 1, 'pending', '2026-11-27 16:40:00', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `reminders`
--

CREATE TABLE `reminders` (
  `s_no` int(20) NOT NULL,
  `id` varchar(40) NOT NULL,
  `message` varchar(2000) NOT NULL,
  `status` varchar(15) NOT NULL DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Déchargement des données de la table `reminders`
--

INSERT INTO `reminders` (`s_no`, `id`, `message`, `status`) VALUES
(70, 'A9876543210', 'Reminder for myself : have a good day', 'pending'),
(71, 'A9876543210', '\nBest of luck', 'completed'),
(72, 'A9876543210', 'Préparer la réunion parents-professeurs du 12 décembre', 'pending'),
(73, 'A9876543210', 'Vérifier les paiements du mois de novembre', 'pending'),
(74, 'A9876543210', 'Envoyer les convocations aux examens', 'completed');

-- --------------------------------------------------------

--
-- Structure de la table `salles`
--

CREATE TABLE `salles` (
  `s_no` int(11) NOT NULL,
  `nom` varchar(80) NOT NULL,
  `capacite` int(4) NOT NULL DEFAULT 30,
  `disponible` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `salles`
--

INSERT INTO `salles` (`s_no`, `nom`, `capacite`, `disponible`, `deleted_at`) VALUES
(1, 'Salle 1', 30, 1, NULL),
(2, 'Salle 2', 30, 1, NULL),
(3, 'Salle informatique', 20, 1, NULL),
(4, 'Salle de sciences', 25, 1, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `schools`
--

CREATE TABLE `schools` (
  `id` int(11) NOT NULL,
  `school_code` varchar(30) NOT NULL,
  `name` varchar(150) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `schools`
--

INSERT INTO `schools` (`id`, `school_code`, `name`, `email`, `phone`, `address`, `status`, `created_at`) VALUES
(1, 'ECOLE001', 'École principale', NULL, NULL, NULL, 'active', '2026-11-26 22:27:44'),
(2, 'ECOLE002', 'abouKacem', 'ecole2@gmail.com', '+216 28 993 740', 'Nabeul, Tunisie', 'active', '2026-11-28 16:00:24');

-- --------------------------------------------------------

--
-- Structure de la table `students`
--

CREATE TABLE `students` (
  `s_no` int(20) NOT NULL,
  `id` varchar(40) NOT NULL,
  `fname` varchar(100) NOT NULL,
  `lname` varchar(100) NOT NULL,
  `father` varchar(200) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `class` varchar(20) NOT NULL,
  `section` varchar(50) NOT NULL,
  `dob` varchar(15) NOT NULL,
  `image` varchar(50) NOT NULL DEFAULT '1701517055user.png',
  `phone` varchar(15) NOT NULL,
  `email` varchar(100) NOT NULL,
  `address` varchar(200) NOT NULL,
  `city` varchar(50) NOT NULL,
  `zip` varchar(20) NOT NULL,
  `state` varchar(50) NOT NULL,
  `request_date` varchar(30) NOT NULL,
  `request_time` varchar(30) NOT NULL,
  `request` varchar(20) NOT NULL,
  `annee_entree` varchar(9) NOT NULL DEFAULT '2026-2027',
  `medical` text DEFAULT NULL,
  `statut` varchar(10) NOT NULL DEFAULT 'actif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `students`
--

INSERT INTO `students` (`s_no`, `id`, `fname`, `lname`, `father`, `gender`, `class`, `section`, `dob`, `image`, `phone`, `email`, `address`, `city`, `zip`, `state`, `request_date`, `request_time`, `request`, `annee_entree`, `medical`, `statut`) VALUES
(1, 'S1718791292', 'Student', 'Maram', 'Habib', 'Male', '12c', 'A', '19-06-2024', 'S17187912921718791292.png', '7894561230', 'student@gmail.com', 'near teachers house', 'nabeul', '789654', 'Tunisie', '', '', '', '2026-2027', NULL, 'actif'),
(2, 'S1732800001', 'Yasmine', 'Trabelsi', 'Moncef', 'Female', '12c', 'A', '12-05-2008', '1701517055user.png', '22111222', 'yasmine.trabelsi@ecole.tn', '3 rue des Jasmins', 'Nabeul', '8000', 'Nabeul', '', '', '', '2026-2027', NULL, 'actif'),
(3, 'S1732800002', 'Ahmed', 'Ben Youssef', 'Riadh', 'Male', '12c', 'A', '02-11-2007', '1701517055user.png', '22333444', 'ahmed.benyoussef@ecole.tn', '14 avenue de la République', 'Nabeul', '8000', 'Nabeul', '', '', '', '2026-2027', NULL, 'actif'),
(4, 'S1732800003', 'Sarra', 'Hamdi', 'Lotfi', 'Female', '12c', 'A', '25-02-2008', '1701517055user.png', '55666777', 'sarra.hamdi@ecole.tn', '9 rue Ibn Khaldoun', 'Dar Chaabane', '8011', 'Nabeul', '', '', '', '2026-2027', NULL, 'actif'),
(5, 'S1732800004', 'Omar', 'Khlifi', 'Anis', 'Male', '11s', 'A', '17-08-2009', '1701517055user.png', '98222333', 'omar.khlifi@ecole.tn', '21 rue de Tunis', 'Hammamet', '8050', 'Nabeul', '', '', '', '2026-2027', NULL, 'actif'),
(6, 'S1732800005', 'Lina', 'Chaabane', 'Walid', 'Female', '11s', 'A', '09-03-2009', '1701517055user.png', '29444555', 'lina.chaabane@ecole.tn', '6 rue Ali Belhouane', 'Nabeul', '8000', 'Nabeul', '', '', '', '2026-2027', NULL, 'actif'),
(7, 'S1732800006', 'Mehdi', 'Bouzid', 'Kamel', 'Male', '11s', 'A', '28-12-2008', '1701517055user.png', '50777888', 'mehdi.bouzid@ecole.tn', '18 rue du 7 Novembre', 'Béni Khiar', '8060', 'Nabeul', '', '', '', '2026-2027', NULL, 'actif'),
(8, 'S1732800007', 'Nour', 'Sassi', 'Hatem', 'Female', '7', 'A', '05-07-2013', '1701517055user.png', '22999000', 'nour.sassi@ecole.tn', '11 rue des Oliviers', 'Nabeul', '8000', 'Nabeul', '', '', '', '2026-2027', NULL, 'actif'),
(9, 'S1732800008', 'Wassim', 'Dridi', 'Nizar', 'Male', '7', 'A', '19-10-2013', '1701517055user.png', '53121314', 'wassim.dridi@ecole.tn', '4 rue Hédi Chaker', 'Korba', '8070', 'Nabeul', '', '', '', '2026-2027', NULL, 'actif');

-- --------------------------------------------------------

--
-- Structure de la table `student_guardian`
--

CREATE TABLE `student_guardian` (
  `s_no` int(20) NOT NULL,
  `id` varchar(40) NOT NULL,
  `gname` varchar(200) NOT NULL,
  `gphone` varchar(20) NOT NULL,
  `gaddress` varchar(200) NOT NULL,
  `gcity` varchar(100) NOT NULL,
  `gzip` varchar(50) NOT NULL,
  `relation` varchar(256) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `student_guardian`
--

INSERT INTO `student_guardian` (`s_no`, `id`, `gname`, `gphone`, `gaddress`, `gcity`, `gzip`, `relation`) VALUES
(1, 'S1718791292', 'Mohamed ben ali', '97852369', 'Nabeul Tunisie', 'Nabeul', 'Hunter', '.'),
(2, 'S1732800001', 'Moncef Trabelsi', '72111222', '3 rue des Jasmins', 'Nabeul', '8000', 'Père'),
(3, 'S1732800002', 'Riadh Ben Youssef', '72333444', '14 avenue de la République', 'Nabeul', '8000', 'Père'),
(4, 'S1732800003', 'Lotfi Hamdi', '75666777', '9 rue Ibn Khaldoun', 'Dar Chaabane', '8011', 'Père'),
(5, 'S1732800004', 'Anis Khlifi', '78222333', '21 rue de Tunis', 'Hammamet', '8050', 'Père'),
(6, 'S1732800005', 'Walid Chaabane', '79444555', '6 rue Ali Belhouane', 'Nabeul', '8000', 'Père'),
(7, 'S1732800006', 'Kamel Bouzid', '70777888', '18 rue du 7 Novembre', 'Béni Khiar', '8060', 'Père'),
(8, 'S1732800007', 'Hatem Sassi', '72999000', '11 rue des Oliviers', 'Nabeul', '8000', 'Père'),
(9, 'S1732800008', 'Nizar Dridi', '73121314', '4 rue Hédi Chaker', 'Korba', '8070', 'Père');

-- --------------------------------------------------------

--
-- Structure de la table `subjects`
--

CREATE TABLE `subjects` (
  `s_no` int(20) NOT NULL,
  `subject_id` varchar(40) NOT NULL,
  `subject_name` varchar(100) NOT NULL,
  `class` varchar(50) NOT NULL,
  `coefficient` decimal(4,1) NOT NULL DEFAULT 1.0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `subjects`
--

INSERT INTO `subjects` (`s_no`, `subject_id`, `subject_name`, `class`, `coefficient`) VALUES
(1, '12c6672ac911a253', 'Arabe', '12c', 3.0),
(2, '12c6672ac9c45d68', 'Commerce', '12c', 1.0),
(3, '12c6672aca78c3c7', 'English', '12c', 2.0),
(4, '12c67400004b7c1a2', 'Math', '12c', 3.0),
(5, '12c67400005b7c1a2', 'Histoire', '12c', 1.0),
(6, '11s67400006b7c1a2', 'Arabe', '11s', 3.0),
(7, '11s67400007b7c1a2', 'Français', '11s', 3.0),
(8, '11s67400008b7c1a2', 'English', '11s', 2.0),
(9, '11s67400009b7c1a2', 'Math', '11s', 3.0),
(10, '76740000ab7c1a2', 'Arabe', '7', 3.0),
(11, '76740000bb7c1a2', 'Français', '7', 3.0),
(12, '76740000cb7c1a2', 'Math', '7', 3.0),
(13, '76740000db7c1a2', 'Sciences', '7', 2.0);

-- --------------------------------------------------------

--
-- Structure de la table `syllabus`
--

CREATE TABLE `syllabus` (
  `s_no` int(20) NOT NULL,
  `class` varchar(50) NOT NULL,
  `subject` varchar(100) NOT NULL,
  `file` varchar(100) NOT NULL DEFAULT '-1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `syllabus`
--

INSERT INTO `syllabus` (`s_no`, `class`, `subject`, `file`) VALUES
(12, '12c', 'Arabe', 'T17187911911718792274.png'),
(13, '12c', 'English', 'T17187911911718792285.png');

-- --------------------------------------------------------

--
-- Structure de la table `tarifs`
--

CREATE TABLE `tarifs` (
  `s_no` int(11) NOT NULL,
  `annee_scolaire` varchar(9) NOT NULL,
  `niveau` varchar(20) NOT NULL,
  `type` varchar(20) NOT NULL DEFAULT 'scolarite',
  `libelle` varchar(80) NOT NULL,
  `montant` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `tarifs`
--

INSERT INTO `tarifs` (`s_no`, `annee_scolaire`, `niveau`, `type`, `libelle`, `montant`) VALUES
(1, '2026-2027', '12c', 'inscription', 'Inscription', 50.00),
(2, '2026-2027', '12c', 'scolarite', 'Scolarité - Tranche 1', 150.00),
(3, '2026-2027', '12c', 'scolarite', 'Scolarité - Tranche 2', 150.00),
(4, '2026-2027', '12c', 'scolarite', 'Scolarité - Tranche 3', 150.00),
(5, '2026-2027', '11s', 'inscription', 'Inscription', 50.00),
(6, '2026-2027', '11s', 'scolarite', 'Scolarité - Tranche 1', 130.00),
(7, '2026-2027', '11s', 'scolarite', 'Scolarité - Tranche 2', 130.00),
(8, '2026-2027', '11s', 'scolarite', 'Scolarité - Tranche 3', 130.00),
(9, '2026-2027', '7', 'inscription', 'Inscription', 40.00),
(10, '2026-2027', '7', 'scolarite', 'Scolarité - Tranche 1', 100.00),
(11, '2026-2027', '7', 'scolarite', 'Scolarité - Tranche 2', 100.00),
(12, '2026-2027', '7', 'scolarite', 'Scolarité - Tranche 3', 100.00);

-- --------------------------------------------------------

--
-- Structure de la table `teachers`
--

CREATE TABLE `teachers` (
  `s_no` int(20) NOT NULL,
  `id` varchar(40) NOT NULL,
  `fname` varchar(100) NOT NULL,
  `lname` varchar(100) NOT NULL,
  `father` varchar(150) NOT NULL,
  `subject` varchar(50) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `dob` varchar(20) NOT NULL,
  `image` varchar(30) NOT NULL DEFAULT '1701517055user.png',
  `phone` varchar(20) NOT NULL,
  `email` varchar(50) NOT NULL,
  `address` varchar(512) NOT NULL,
  `city` varchar(50) NOT NULL,
  `zip` varchar(20) NOT NULL,
  `state` varchar(50) NOT NULL,
  `class` varchar(20) NOT NULL,
  `section` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Déchargement des données de la table `teachers`
--

INSERT INTO `teachers` (`s_no`, `id`, `fname`, `lname`, `father`, `subject`, `gender`, `dob`, `image`, `phone`, `email`, `address`, `city`, `zip`, `state`, `class`, `section`) VALUES
(2, 'T1794763913', 'sabrine', 'trabelsi', '', 'math', 'Female', '15-11-2001', '1701517055user.png', '5012345645', 'sabrine@gmail.com', 'Nabeul, Tunisie', 'bouargoub', '8040', 'UP', '11s', 'A'),
(3, 'T1794763921', 'Mohamed', 'Ben Salah', 'Ahmed', 'Arabe', 'Male', '03-04-1985', '1701517055user.png', '22456789', 'mohamed.bensalah@ecole.tn', '12 rue de la Liberté', 'Nabeul', '8000', 'Nabeul', '12c', 'A'),
(4, 'T1794763922', 'Ines', 'Gharbi', 'Slim', 'Français', 'Female', '21-09-1990', '1701517055user.png', '98123456', 'ines.gharbi@ecole.tn', '5 avenue Habib Bourguiba', 'Hammamet', '8050', 'Nabeul', '11s', 'A'),
(5, 'T1794763923', 'Karim', 'Mejri', 'Fathi', 'English', 'Male', '14-01-1988', '1701517055user.png', '55987654', 'karim.mejri@ecole.tn', '8 rue Farhat Hached', 'Nabeul', '8000', 'Nabeul', '7', 'A'),
(6, 'T1794763924', 'Amel', 'Jlassi', 'Taher', 'Histoire', 'Female', '30-06-1992', '1701517055user.png', '29765432', 'amel.jlassi@ecole.tn', '27 rue de Carthage', 'Kélibia', '8090', 'Nabeul', '12c', 'A');

-- --------------------------------------------------------

--
-- Structure de la table `teacher_guardian`
--

CREATE TABLE `teacher_guardian` (
  `s_no` int(20) NOT NULL,
  `id` varchar(40) NOT NULL,
  `gname` varchar(256) NOT NULL,
  `gphone` varchar(20) NOT NULL,
  `gaddress` varchar(256) NOT NULL,
  `gcity` varchar(50) NOT NULL,
  `gzip` varchar(20) NOT NULL,
  `relation` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Déchargement des données de la table `teacher_guardian`
--

INSERT INTO `teacher_guardian` (`s_no`, `id`, `gname`, `gphone`, `gaddress`, `gcity`, `gzip`, `relation`) VALUES
(2, 'T1794763913', 'mohamed', '2525896320', 'nabeul - tunisie', 'bouargoub', '8040', 'le pere'),
(3, 'T1794763921', 'Ahmed Ben Salah', '22456789', '12 rue de la Liberté', 'Nabeul', '8000', 'Père'),
(4, 'T1794763922', 'Slim Gharbi', '28123456', '5 avenue Habib Bourguiba', 'Hammamet', '8050', 'Père'),
(5, 'T1794763923', 'Fathi Mejri', '25987654', '8 rue Farhat Hached', 'Nabeul', '8000', 'Père'),
(6, 'T1794763924', 'Taher Jlassi', '29765432', '27 rue de Carthage', 'Kélibia', '8090', 'Père');

-- --------------------------------------------------------

--
-- Structure de la table `time_table`
--

CREATE TABLE `time_table` (
  `s_no` int(20) NOT NULL,
  `class` varchar(50) NOT NULL,
  `section` varchar(10) NOT NULL,
  `start_time` varchar(20) NOT NULL,
  `end_time` varchar(20) NOT NULL,
  `mon` varchar(30) NOT NULL,
  `tue` varchar(30) NOT NULL,
  `wed` varchar(30) NOT NULL,
  `thu` varchar(30) NOT NULL,
  `fri` varchar(30) NOT NULL,
  `sat` varchar(30) NOT NULL,
  `editor_id` varchar(40) NOT NULL,
  `timestamp` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `time_table`
--

INSERT INTO `time_table` (`s_no`, `class`, `section`, `start_time`, `end_time`, `mon`, `tue`, `wed`, `thu`, `fri`, `sat`, `editor_id`, `timestamp`) VALUES
(1, '12c', 'A', '07:00', '08:00', 'Arabe', 'English', 'Math', 'Histoire', 'Arabe', 'Math', 'A9876543210', '2024-06-19 15:37:37'),
(2, '12c', 'A', '08:00', '09:00', 'English', 'Arabe', 'Commerce', 'Math', 'English', 'Arabe', 'A9876543210', '2024-06-19 15:37:37'),
(3, '12c', 'A', '09:00', '10:00', 'Math', 'Histoire', 'English', 'Arabe', 'Commerce', 'English', 'A9876543210', '2024-06-19 15:37:37'),
(4, '12c', 'A', '10:00', '11:00', 'Histoire', 'Math', 'Arabe', 'English', 'Math', 'Histoire', 'A9876543210', '2024-06-19 15:37:37'),
(5, '12c', 'A', '11:00', '12:00', 'English', 'Commerce', 'Histoire', 'Commerce', 'Arabe', 'Commerce', 'A9876543210', '2024-06-19 15:37:37'),
(6, '12c', 'A', '12:00', '01:00', 'Commerce', 'Arabe', 'Math', 'Arabe', 'Histoire', 'English', 'A9876543210', '2024-06-19 15:37:37'),
(7, '12c', 'A', '01:00', '02:00', 'Commerce', 'English', 'Arabe', 'Math', 'English', 'Math', 'A9876543210', '2024-06-19 15:37:37'),
(8, '12c', 'A', '02:00', '03:00', 'Arabe', 'Math', 'English', 'Histoire', 'Commerce', 'Arabe', 'A9876543210', '2024-06-19 15:37:37'),
(9, '12c', 'UN', '', '', '', '', '', '', '', '', 'T1794763913', '2026-11-15 20:06:27'),
(10, '12c', 'UN', '', '', '', '', '', '', '', '', 'T1794763913', '2026-11-15 20:06:27'),
(11, '12c', 'UN', '', '', '', '', '', '', '', '', 'T1794763913', '2026-11-15 20:06:27'),
(12, '12c', 'UN', '', '', '', '', '', '', '', '', 'T1794763913', '2026-11-15 20:06:27'),
(13, '12c', 'UN', '', '', '', '', '', '', '', '', 'T1794763913', '2026-11-15 20:06:27'),
(14, '12c', 'UN', '', '', '', '', '', '', '', '', 'T1794763913', '2026-11-15 20:06:27'),
(15, '12c', 'UN', '', '', '', '', '', '', '', '', 'T1794763913', '2026-11-15 20:06:27'),
(16, '12c', 'UN', '', '', '', '', '', '', '', '', 'T1794763913', '2026-11-15 20:06:27'),
(17, '7', 'UN', '', '', '', '', '', '', '', '', 'T1794763913', '2026-11-15 20:06:50'),
(18, '7', 'UN', '', '', '', '', '', '', '', '', 'T1794763913', '2026-11-15 20:06:50'),
(19, '7', 'UN', '', '', '', '', '', '', '', '', 'T1794763913', '2026-11-15 20:06:50'),
(20, '7', 'UN', '', '', '', '', '', '', '', '', 'T1794763913', '2026-11-15 20:06:50'),
(21, '7', 'UN', '', '', '', '', '', '', '', '', 'T1794763913', '2026-11-15 20:06:50'),
(22, '7', 'UN', '', '', '', '', '', '', '', '', 'T1794763913', '2026-11-15 20:06:50'),
(23, '7', 'UN', '', '', '', '', '', '', '', '', 'T1794763913', '2026-11-15 20:06:50'),
(24, '7', 'UN', '', '', '', '', '', '', '', '', 'T1794763913', '2026-11-15 20:06:50'),
(25, '11s', 'A', '07:00', '08:00', 'Arabe', 'Français', 'Math', 'English', 'Français', 'Math', 'A9876543210', '2026-11-20 09:00:00'),
(26, '11s', 'A', '08:00', '09:00', 'Français', 'Arabe', 'English', 'Math', 'Arabe', 'Français', 'A9876543210', '2026-11-20 09:00:00'),
(27, '11s', 'A', '09:00', '10:00', 'Math', 'English', 'Arabe', 'Français', 'Math', 'English', 'A9876543210', '2026-11-20 09:00:00'),
(28, '11s', 'A', '10:00', '11:00', 'English', 'Math', 'Français', 'Arabe', 'English', 'Arabe', 'A9876543210', '2026-11-20 09:00:00'),
(29, '11s', 'A', '11:00', '12:00', 'Arabe', 'Français', 'Math', 'English', 'Français', 'Math', 'A9876543210', '2026-11-20 09:00:00'),
(30, '11s', 'A', '12:00', '01:00', 'Math', 'Arabe', 'English', 'Français', 'Arabe', 'Français', 'A9876543210', '2026-11-20 09:00:00'),
(31, '11s', 'A', '01:00', '02:00', 'English', 'Math', 'Français', 'Arabe', 'Math', 'English', 'A9876543210', '2026-11-20 09:00:00'),
(32, '11s', 'A', '02:00', '03:00', 'Français', 'English', 'Arabe', 'Math', 'English', 'Arabe', 'A9876543210', '2026-11-20 09:00:00'),
(33, '7', 'A', '07:00', '08:00', 'Arabe', 'Math', 'Français', 'Sciences', 'Arabe', 'Math', 'A9876543210', '2026-11-20 09:00:00'),
(34, '7', 'A', '08:00', '09:00', 'Français', 'Arabe', 'Math', 'Arabe', 'Français', 'Sciences', 'A9876543210', '2026-11-20 09:00:00'),
(35, '7', 'A', '09:00', '10:00', 'Math', 'Français', 'Sciences', 'Math', 'Math', 'Arabe', 'A9876543210', '2026-11-20 09:00:00'),
(36, '7', 'A', '10:00', '11:00', 'Sciences', 'Sciences', 'Arabe', 'Français', 'Sciences', 'Français', 'A9876543210', '2026-11-20 09:00:00'),
(37, '7', 'A', '11:00', '12:00', 'Arabe', 'Math', 'Français', 'Arabe', 'Arabe', 'Math', 'A9876543210', '2026-11-20 09:00:00'),
(38, '7', 'A', '12:00', '01:00', 'Français', 'Arabe', 'Math', 'Sciences', 'Français', 'Sciences', 'A9876543210', '2026-11-20 09:00:00'),
(39, '7', 'A', '01:00', '02:00', 'Math', 'Français', 'Sciences', 'Math', 'Math', 'Arabe', 'A9876543210', '2026-11-20 09:00:00'),
(40, '7', 'A', '02:00', '03:00', 'Sciences', 'Sciences', 'Arabe', 'Français', 'Sciences', 'Français', 'A9876543210', '2026-11-20 09:00:00');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `s_no` int(15) NOT NULL,
  `id` varchar(40) NOT NULL,
  `email` varchar(256) NOT NULL,
  `password_hash` varchar(700) NOT NULL,
  `role` varchar(20) NOT NULL,
  `theme` varchar(20) NOT NULL DEFAULT 'light',
  `school_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`s_no`, `id`, `email`, `password_hash`, `role`, `theme`, `school_id`) VALUES
(3, 'S1718791292', 'student@gmail.com', '$2y$10$2MrhbQa30mll8mKG6LPyjuI7CQPC4abCvqrSvczxXVRu4RVueRfoe', 'student', 'light', 1),
(4, 'O7898987845', 'owner@gmail.com', '$2y$10$2MrhbQa30mll8mKG6LPyjuI7CQPC4abCvqrSvczxXVRu4RVueRfoe', 'owner', 'light', 1),
(7, 'admin@@@@', 'admin@gmail.com', '$2y$10$z8wJo3InDuqyO/NdGy2RGOXMMtMw5J27htekYs/B7VXedOx0L5o0q', 'admin', 'light', 1),
(8, 'T1794763913', 'sabrine@gmail.com', '$2y$10$7aQUDI4DF7yC9biByNiZteML9Fra3tmPEgXZ6dEAds6XciXOYESm2', 'teacher', 'light', 1),
(9, 'SUPERADMIN001', 'superadmin@gmail.com', '$2y$10$LW5dWYwQsIfH5d0fBYo9WOv3EsS6lEIpov9wcfgZRseZ9SIsUuLze', 'super_admin', 'light', NULL),
(10, 'T1794763921', 'mohamed.bensalah@ecole.tn', '$2y$10$ecxbfs5EiciZSzfIwjf2sOyaDNPzI7v4Q9Q9.OTqc1N0q./cGvXle', 'teacher', 'light', 1),
(11, 'T1794763922', 'ines.gharbi@ecole.tn', '$2y$10$ecxbfs5EiciZSzfIwjf2sOyaDNPzI7v4Q9Q9.OTqc1N0q./cGvXle', 'teacher', 'light', 1),
(12, 'T1794763923', 'karim.mejri@ecole.tn', '$2y$10$ecxbfs5EiciZSzfIwjf2sOyaDNPzI7v4Q9Q9.OTqc1N0q./cGvXle', 'teacher', 'light', 1),
(13, 'T1794763924', 'amel.jlassi@ecole.tn', '$2y$10$ecxbfs5EiciZSzfIwjf2sOyaDNPzI7v4Q9Q9.OTqc1N0q./cGvXle', 'teacher', 'light', 1),
(14, 'S1732800001', 'yasmine.trabelsi@ecole.tn', '$2y$10$hi3F9yQ6kfR97L0JW6EdKO4YOWa4qU6ZMf393aNnNp9khuhXazmvq', 'student', 'light', 1),
(15, 'S1732800002', 'ahmed.benyoussef@ecole.tn', '$2y$10$hi3F9yQ6kfR97L0JW6EdKO4YOWa4qU6ZMf393aNnNp9khuhXazmvq', 'student', 'light', 1),
(16, 'S1732800003', 'sarra.hamdi@ecole.tn', '$2y$10$hi3F9yQ6kfR97L0JW6EdKO4YOWa4qU6ZMf393aNnNp9khuhXazmvq', 'student', 'light', 1),
(17, 'S1732800004', 'omar.khlifi@ecole.tn', '$2y$10$hi3F9yQ6kfR97L0JW6EdKO4YOWa4qU6ZMf393aNnNp9khuhXazmvq', 'student', 'light', 1),
(18, 'S1732800005', 'lina.chaabane@ecole.tn', '$2y$10$hi3F9yQ6kfR97L0JW6EdKO4YOWa4qU6ZMf393aNnNp9khuhXazmvq', 'student', 'light', 1),
(19, 'S1732800006', 'mehdi.bouzid@ecole.tn', '$2y$10$hi3F9yQ6kfR97L0JW6EdKO4YOWa4qU6ZMf393aNnNp9khuhXazmvq', 'student', 'light', 1),
(20, 'S1732800007', 'nour.sassi@ecole.tn', '$2y$10$hi3F9yQ6kfR97L0JW6EdKO4YOWa4qU6ZMf393aNnNp9khuhXazmvq', 'student', 'light', 1),
(21, 'S1732800008', 'wassim.dridi@ecole.tn', '$2y$10$hi3F9yQ6kfR97L0JW6EdKO4YOWa4qU6ZMf393aNnNp9khuhXazmvq', 'student', 'light', 1),
(22, 'P1732900001', 'moncef.trabelsi@ecole.tn', '$2y$10$BtyAogJTDYgock5Gle88L.x0lb.Mp2KS5VxSyTOw.v4auKpDLtrKe', 'parent', 'light', 1),
(23, 'P1732900002', 'riadh.benyoussef@ecole.tn', '$2y$10$98OMsb1btNzHjjOJgkd76Oa4a.xec3xPER8bBSRWGqosVe9xpgVPK', 'parent', 'light', 1),
(24, 'P1732900003', 'lotfi.hamdi@ecole.tn', '$2y$10$BtyAogJTDYgock5Gle88L.x0lb.Mp2KS5VxSyTOw.v4auKpDLtrKe', 'parent', 'light', 1),
(25, 'P1732900004', 'anis.khlifi@ecole.tn', '$2y$10$BtyAogJTDYgock5Gle88L.x0lb.Mp2KS5VxSyTOw.v4auKpDLtrKe', 'parent', 'light', 1),
(26, 'P1732900005', 'hatem.sassi@ecole.tn', '$2y$10$BtyAogJTDYgock5Gle88L.x0lb.Mp2KS5VxSyTOw.v4auKpDLtrKe', 'parent', 'light', 1),
(27, 'P1732900006', 'habib.maram@ecole.tn', '$2y$10$BtyAogJTDYgock5Gle88L.x0lb.Mp2KS5VxSyTOw.v4auKpDLtrKe', 'parent', 'light', 1),
(28, 'C1732900001', 'comptable@ecole.tn', '$2y$10$ojBnhODpmjzqcY3S5kvvauVLF3wE2ibuoOdNR17UXgMhP.zTlO6p2', 'accountant', 'light', 1);

-- --------------------------------------------------------

--
-- Structure de la table `user_notifications`
--

CREATE TABLE `user_notifications` (
  `s_no` int(11) NOT NULL,
  `user_id` varchar(40) NOT NULL,
  `title` varchar(200) NOT NULL,
  `body` varchar(500) DEFAULT NULL,
  `link` varchar(200) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `read_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `user_notifications`
--

INSERT INTO `user_notifications` (`s_no`, `user_id`, `title`, `body`, `link`, `created_at`, `read_at`) VALUES
(1, 'P1732900001', 'Nouveau message', 'Vous avez reçu un message de Mohamed Ben Salah', 'messages.php', '2026-11-20 13:00:00', NULL),
(2, 'P1732900001', 'Note publiée', 'Devoir « Rédaction : ma ville » noté pour Yasmine', 'devoir.php?id=1', '2026-11-27 10:00:00', NULL),
(3, 'T1794763921', 'Nouveau message', 'Réponse d\'un parent', 'messages.php', '2026-11-20 18:30:00', NULL);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `absence_justifications`
--
ALTER TABLE `absence_justifications`
  ADD PRIMARY KEY (`s_no`),
  ADD UNIQUE KEY `uq_abs` (`attendence_id`);

--
-- Index pour la table `acces_log`
--
ALTER TABLE `acces_log`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `affectations`
--
ALTER TABLE `affectations`
  ADD PRIMARY KEY (`s_no`),
  ADD UNIQUE KEY `uq_aff` (`teacher_id`,`class`,`section`,`subject`);

--
-- Index pour la table `annonces`
--
ALTER TABLE `annonces`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `attendence`
--
ALTER TABLE `attendence`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `buses`
--
ALTER TABLE `buses`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `bus_root`
--
ALTER TABLE `bus_root`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `bus_staff`
--
ALTER TABLE `bus_staff`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `classes`
--
ALTER TABLE `classes`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `cours`
--
ALTER TABLE `cours`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `devoirs`
--
ALTER TABLE `devoirs`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `devoir_depots`
--
ALTER TABLE `devoir_depots`
  ADD PRIMARY KEY (`s_no`),
  ADD UNIQUE KEY `uq_depot` (`devoir_id`,`student_id`);

--
-- Index pour la table `exams`
--
ALTER TABLE `exams`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `fee_record`
--
ALTER TABLE `fee_record`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `journal`
--
ALTER TABLE `journal`
  ADD PRIMARY KEY (`s_no`),
  ADD KEY `idx_j_entity` (`entity`);

--
-- Index pour la table `leaves`
--
ALTER TABLE `leaves`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `marks`
--
ALTER TABLE `marks`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`s_no`),
  ADD KEY `idx_msg_sender` (`sender_id`);

--
-- Index pour la table `message_log`
--
ALTER TABLE `message_log`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `message_recipients`
--
ALTER TABLE `message_recipients`
  ADD PRIMARY KEY (`s_no`),
  ADD UNIQUE KEY `uq_mr` (`message_id`,`recipient_id`),
  ADD KEY `idx_mr_rec` (`recipient_id`);

--
-- Index pour la table `notes`
--
ALTER TABLE `notes`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `notice`
--
ALTER TABLE `notice`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `paiements`
--
ALTER TABLE `paiements`
  ADD PRIMARY KEY (`s_no`),
  ADD KEY `idx_pay_student` (`student_id`);

--
-- Index pour la table `parent_students`
--
ALTER TABLE `parent_students`
  ADD PRIMARY KEY (`s_no`),
  ADD UNIQUE KEY `uq_ps` (`parent_id`,`student_id`);

--
-- Index pour la table `payroll`
--
ALTER TABLE `payroll`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `preinscriptions`
--
ALTER TABLE `preinscriptions`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `reminders`
--
ALTER TABLE `reminders`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `salles`
--
ALTER TABLE `salles`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `schools`
--
ALTER TABLE `schools`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `school_code` (`school_code`);

--
-- Index pour la table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `student_guardian`
--
ALTER TABLE `student_guardian`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `syllabus`
--
ALTER TABLE `syllabus`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `tarifs`
--
ALTER TABLE `tarifs`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `teacher_guardian`
--
ALTER TABLE `teacher_guardian`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `time_table`
--
ALTER TABLE `time_table`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`s_no`);

--
-- Index pour la table `user_notifications`
--
ALTER TABLE `user_notifications`
  ADD PRIMARY KEY (`s_no`),
  ADD KEY `idx_un_user` (`user_id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `absence_justifications`
--
ALTER TABLE `absence_justifications`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `acces_log`
--
ALTER TABLE `acces_log`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `admins`
--
ALTER TABLE `admins`
  MODIFY `s_no` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `affectations`
--
ALTER TABLE `affectations`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `annonces`
--
ALTER TABLE `annonces`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `attendence`
--
ALTER TABLE `attendence`
  MODIFY `s_no` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=182;

--
-- AUTO_INCREMENT pour la table `buses`
--
ALTER TABLE `buses`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT pour la table `bus_root`
--
ALTER TABLE `bus_root`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT pour la table `bus_staff`
--
ALTER TABLE `bus_staff`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `classes`
--
ALTER TABLE `classes`
  MODIFY `s_no` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `cours`
--
ALTER TABLE `cours`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT pour la table `devoirs`
--
ALTER TABLE `devoirs`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `devoir_depots`
--
ALTER TABLE `devoir_depots`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `exams`
--
ALTER TABLE `exams`
  MODIFY `s_no` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT pour la table `fee_record`
--
ALTER TABLE `fee_record`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT pour la table `journal`
--
ALTER TABLE `journal`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `leaves`
--
ALTER TABLE `leaves`
  MODIFY `s_no` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT pour la table `marks`
--
ALTER TABLE `marks`
  MODIFY `s_no` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT pour la table `messages`
--
ALTER TABLE `messages`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `message_log`
--
ALTER TABLE `message_log`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `message_recipients`
--
ALTER TABLE `message_recipients`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT pour la table `notes`
--
ALTER TABLE `notes`
  MODIFY `s_no` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `notice`
--
ALTER TABLE `notice`
  MODIFY `s_no` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT pour la table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `s_no` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `paiements`
--
ALTER TABLE `paiements`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT pour la table `parent_students`
--
ALTER TABLE `parent_students`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `payroll`
--
ALTER TABLE `payroll`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `preinscriptions`
--
ALTER TABLE `preinscriptions`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `reminders`
--
ALTER TABLE `reminders`
  MODIFY `s_no` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT pour la table `salles`
--
ALTER TABLE `salles`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `schools`
--
ALTER TABLE `schools`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `students`
--
ALTER TABLE `students`
  MODIFY `s_no` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT pour la table `student_guardian`
--
ALTER TABLE `student_guardian`
  MODIFY `s_no` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT pour la table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `s_no` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT pour la table `syllabus`
--
ALTER TABLE `syllabus`
  MODIFY `s_no` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT pour la table `tarifs`
--
ALTER TABLE `tarifs`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT pour la table `teachers`
--
ALTER TABLE `teachers`
  MODIFY `s_no` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `teacher_guardian`
--
ALTER TABLE `teacher_guardian`
  MODIFY `s_no` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `time_table`
--
ALTER TABLE `time_table`
  MODIFY `s_no` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `s_no` int(15) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT pour la table `user_notifications`
--
ALTER TABLE `user_notifications`
  MODIFY `s_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
