-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 19, 2026 at 11:01 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sit_in_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`, `full_name`, `created_at`) VALUES
(3, 'admin', 'admin123', 'CCS Administrator', '2026-03-25 14:12:26');

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` int(11) NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`id`, `content`, `created_at`) VALUES
(2, 'no class', '2026-04-13 16:19:52'),
(3, 'no class for today, see you in ICT Congress', '2026-04-22 00:59:12'),
(4, 'SEE YOU LATER AT ICT CONGRESS 2026', '2026-04-22 01:07:04');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `sit_in_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `rating` tinyint(4) NOT NULL,
  `message` text NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `sit_in_id`, `user_id`, `rating`, `message`, `created_at`) VALUES
(1, 3, 3, 5, 'it was nice', '2026-04-12 01:19:11'),
(3, 11, 1, 4, 'the working was approachable and it was nice', '2026-04-22 09:10:19');

-- --------------------------------------------------------

--
-- Table structure for table `lab_pcs`
--

CREATE TABLE `lab_pcs` (
  `id` int(11) NOT NULL,
  `lab_number` varchar(10) NOT NULL,
  `pc_number` int(11) NOT NULL,
  `status` enum('available','maintenance','reserved','out_of_order') NOT NULL DEFAULT 'available',
  `notes` text DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lab_pcs`
--

INSERT INTO `lab_pcs` (`id`, `lab_number`, `pc_number`, `status`, `notes`, `updated_at`) VALUES
(1, '524', 1, 'maintenance', '', '2026-05-19 08:46:01'),
(2, '524', 2, 'available', '', '2026-05-19 07:45:05'),
(3, '524', 3, 'available', '', '2026-05-19 07:45:05'),
(4, '524', 4, 'available', '', '2026-05-19 07:45:05'),
(5, '524', 5, 'available', '', '2026-05-19 07:45:05'),
(6, '524', 6, 'available', '', '2026-05-19 07:45:05'),
(7, '524', 7, 'available', '', '2026-05-19 07:45:05'),
(8, '524', 8, 'available', '', '2026-05-19 07:45:05'),
(9, '524', 9, 'available', '', '2026-05-19 07:45:05'),
(10, '524', 10, 'available', '', '2026-05-19 07:45:05'),
(11, '524', 11, 'available', '', '2026-05-19 07:45:05'),
(12, '524', 12, 'available', '', '2026-05-19 07:45:05'),
(13, '524', 13, 'available', '', '2026-05-19 07:45:05'),
(14, '524', 14, 'available', '', '2026-05-19 07:45:05'),
(15, '524', 15, 'available', '', '2026-05-19 07:45:05'),
(16, '524', 16, 'available', '', '2026-05-19 07:45:05'),
(17, '524', 17, 'available', '', '2026-05-19 07:45:05'),
(18, '524', 18, 'available', '', '2026-05-19 07:45:05'),
(19, '524', 19, 'available', '', '2026-05-19 07:45:05'),
(20, '524', 20, 'available', '', '2026-05-19 07:45:05'),
(21, '524', 21, 'available', '', '2026-05-19 07:45:05'),
(22, '524', 22, 'available', '', '2026-05-19 07:45:05'),
(23, '524', 23, 'available', '', '2026-05-19 07:45:05'),
(24, '524', 24, 'available', '', '2026-05-19 07:45:05'),
(25, '524', 25, 'available', '', '2026-05-19 07:45:05'),
(26, '524', 26, 'available', '', '2026-05-19 07:45:05'),
(27, '524', 27, 'available', '', '2026-05-19 07:45:05'),
(28, '524', 28, 'available', '', '2026-05-19 07:45:05'),
(29, '524', 29, 'available', '', '2026-05-19 07:45:05'),
(30, '524', 30, 'available', '', '2026-05-19 07:45:05'),
(31, '526', 1, 'available', NULL, '2026-05-19 07:14:42'),
(32, '526', 2, 'available', NULL, '2026-05-19 07:14:42'),
(33, '526', 3, 'available', NULL, '2026-05-19 07:14:42'),
(34, '526', 4, 'available', NULL, '2026-05-19 07:14:42'),
(35, '526', 5, 'available', NULL, '2026-05-19 07:14:42'),
(36, '526', 6, 'available', NULL, '2026-05-19 07:14:42'),
(37, '526', 7, 'available', NULL, '2026-05-19 07:14:42'),
(38, '526', 8, 'available', NULL, '2026-05-19 07:14:42'),
(39, '526', 9, 'available', NULL, '2026-05-19 07:14:42'),
(40, '526', 10, 'available', NULL, '2026-05-19 07:14:42'),
(41, '526', 11, 'available', NULL, '2026-05-19 07:14:42'),
(42, '526', 12, 'available', NULL, '2026-05-19 07:14:42'),
(43, '526', 13, 'available', NULL, '2026-05-19 07:14:42'),
(44, '526', 14, 'available', NULL, '2026-05-19 07:14:42'),
(45, '526', 15, 'available', NULL, '2026-05-19 07:14:42'),
(46, '526', 16, 'available', NULL, '2026-05-19 07:14:42'),
(47, '526', 17, 'available', NULL, '2026-05-19 07:14:42'),
(48, '526', 18, 'available', NULL, '2026-05-19 07:14:42'),
(49, '526', 19, 'available', NULL, '2026-05-19 07:14:42'),
(50, '526', 20, 'available', NULL, '2026-05-19 07:14:42'),
(51, '526', 21, 'available', NULL, '2026-05-19 07:14:42'),
(52, '526', 22, 'available', NULL, '2026-05-19 07:14:42'),
(53, '526', 23, 'available', NULL, '2026-05-19 07:14:42'),
(54, '526', 24, 'available', NULL, '2026-05-19 07:14:42'),
(55, '526', 25, 'available', NULL, '2026-05-19 07:14:42'),
(56, '526', 26, 'available', NULL, '2026-05-19 07:14:42'),
(57, '526', 27, 'available', NULL, '2026-05-19 07:14:42'),
(58, '526', 28, 'available', NULL, '2026-05-19 07:14:42'),
(59, '526', 29, 'available', NULL, '2026-05-19 07:14:42'),
(60, '526', 30, 'available', NULL, '2026-05-19 07:14:42'),
(61, '528', 1, 'available', NULL, '2026-05-19 07:14:42'),
(62, '528', 2, 'available', NULL, '2026-05-19 07:14:42'),
(63, '528', 3, 'available', NULL, '2026-05-19 07:14:42'),
(64, '528', 4, 'available', NULL, '2026-05-19 07:14:42'),
(65, '528', 5, 'available', NULL, '2026-05-19 07:14:42'),
(66, '528', 6, 'available', NULL, '2026-05-19 07:14:42'),
(67, '528', 7, 'available', NULL, '2026-05-19 07:14:42'),
(68, '528', 8, 'available', NULL, '2026-05-19 07:14:42'),
(69, '528', 9, 'available', NULL, '2026-05-19 07:14:42'),
(70, '528', 10, 'available', NULL, '2026-05-19 07:14:42'),
(71, '528', 11, 'available', NULL, '2026-05-19 07:14:42'),
(72, '528', 12, 'available', NULL, '2026-05-19 07:14:42'),
(73, '528', 13, 'available', NULL, '2026-05-19 07:14:42'),
(74, '528', 14, 'available', NULL, '2026-05-19 07:14:42'),
(75, '528', 15, 'available', NULL, '2026-05-19 07:14:42'),
(76, '528', 16, 'available', NULL, '2026-05-19 07:14:42'),
(77, '528', 17, 'available', NULL, '2026-05-19 07:14:42'),
(78, '528', 18, 'available', NULL, '2026-05-19 07:14:42'),
(79, '528', 19, 'available', NULL, '2026-05-19 07:14:42'),
(80, '528', 20, 'available', NULL, '2026-05-19 07:14:42'),
(81, '528', 21, 'available', NULL, '2026-05-19 07:14:42'),
(82, '528', 22, 'available', NULL, '2026-05-19 07:14:42'),
(83, '528', 23, 'available', NULL, '2026-05-19 07:14:42'),
(84, '528', 24, 'available', NULL, '2026-05-19 07:14:42'),
(85, '528', 25, 'available', NULL, '2026-05-19 07:14:42'),
(86, '528', 26, 'available', NULL, '2026-05-19 07:14:42'),
(87, '528', 27, 'available', NULL, '2026-05-19 07:14:42'),
(88, '528', 28, 'available', NULL, '2026-05-19 07:14:42'),
(89, '528', 29, 'available', NULL, '2026-05-19 07:14:42'),
(90, '528', 30, 'available', NULL, '2026-05-19 07:14:42'),
(91, '530', 1, 'available', NULL, '2026-05-19 07:14:42'),
(92, '530', 2, 'available', NULL, '2026-05-19 07:14:42'),
(93, '530', 3, 'available', NULL, '2026-05-19 07:14:42'),
(94, '530', 4, 'available', NULL, '2026-05-19 07:14:42'),
(95, '530', 5, 'available', NULL, '2026-05-19 07:14:42'),
(96, '530', 6, 'available', NULL, '2026-05-19 07:14:42'),
(97, '530', 7, 'available', NULL, '2026-05-19 07:14:42'),
(98, '530', 8, 'available', NULL, '2026-05-19 07:14:42'),
(99, '530', 9, 'available', NULL, '2026-05-19 07:14:42'),
(100, '530', 10, 'available', NULL, '2026-05-19 07:14:42'),
(101, '530', 11, 'available', NULL, '2026-05-19 07:14:42'),
(102, '530', 12, 'available', NULL, '2026-05-19 07:14:42'),
(103, '530', 13, 'available', NULL, '2026-05-19 07:14:42'),
(104, '530', 14, 'available', NULL, '2026-05-19 07:14:42'),
(105, '530', 15, 'available', NULL, '2026-05-19 07:14:42'),
(106, '530', 16, 'available', NULL, '2026-05-19 07:14:42'),
(107, '530', 17, 'available', NULL, '2026-05-19 07:14:42'),
(108, '530', 18, 'available', NULL, '2026-05-19 07:14:42'),
(109, '530', 19, 'available', NULL, '2026-05-19 07:14:42'),
(110, '530', 20, 'available', NULL, '2026-05-19 07:14:42'),
(111, '530', 21, 'available', NULL, '2026-05-19 07:14:42'),
(112, '530', 22, 'available', NULL, '2026-05-19 07:14:42'),
(113, '530', 23, 'available', NULL, '2026-05-19 07:14:42'),
(114, '530', 24, 'available', NULL, '2026-05-19 07:14:42'),
(115, '530', 25, 'available', NULL, '2026-05-19 07:14:42'),
(116, '530', 26, 'available', NULL, '2026-05-19 07:14:42'),
(117, '530', 27, 'available', NULL, '2026-05-19 07:14:42'),
(118, '530', 28, 'available', NULL, '2026-05-19 07:14:42'),
(119, '530', 29, 'available', NULL, '2026-05-19 07:14:42'),
(120, '530', 30, 'available', NULL, '2026-05-19 07:14:42'),
(121, '542', 1, 'available', NULL, '2026-05-19 07:14:42'),
(122, '542', 2, 'available', NULL, '2026-05-19 07:14:42'),
(123, '542', 3, 'available', NULL, '2026-05-19 07:14:42'),
(124, '542', 4, 'available', NULL, '2026-05-19 07:14:42'),
(125, '542', 5, 'available', NULL, '2026-05-19 07:14:42'),
(126, '542', 6, 'available', NULL, '2026-05-19 07:14:42'),
(127, '542', 7, 'available', NULL, '2026-05-19 07:14:42'),
(128, '542', 8, 'available', NULL, '2026-05-19 07:14:42'),
(129, '542', 9, 'available', NULL, '2026-05-19 07:14:42'),
(130, '542', 10, 'available', NULL, '2026-05-19 07:14:42'),
(131, '542', 11, 'available', NULL, '2026-05-19 07:14:42'),
(132, '542', 12, 'available', NULL, '2026-05-19 07:14:42'),
(133, '542', 13, 'available', NULL, '2026-05-19 07:14:42'),
(134, '542', 14, 'available', NULL, '2026-05-19 07:14:42'),
(135, '542', 15, 'available', NULL, '2026-05-19 07:14:42'),
(136, '542', 16, 'available', NULL, '2026-05-19 07:14:42'),
(137, '542', 17, 'available', NULL, '2026-05-19 07:14:42'),
(138, '542', 18, 'available', NULL, '2026-05-19 07:14:42'),
(139, '542', 19, 'available', NULL, '2026-05-19 07:14:42'),
(140, '542', 20, 'available', NULL, '2026-05-19 07:14:42'),
(141, '542', 21, 'available', NULL, '2026-05-19 07:14:42'),
(142, '542', 22, 'available', NULL, '2026-05-19 07:14:42'),
(143, '542', 23, 'available', NULL, '2026-05-19 07:14:42'),
(144, '542', 24, 'available', NULL, '2026-05-19 07:14:42'),
(145, '542', 25, 'available', NULL, '2026-05-19 07:14:42'),
(146, '542', 26, 'available', NULL, '2026-05-19 07:14:42'),
(147, '542', 27, 'available', NULL, '2026-05-19 07:14:42'),
(148, '542', 28, 'available', NULL, '2026-05-19 07:14:42'),
(149, '542', 29, 'available', NULL, '2026-05-19 07:14:42'),
(150, '542', 30, 'available', NULL, '2026-05-19 07:14:42'),
(181, '524', 31, 'available', '', '2026-05-19 07:45:05'),
(182, '524', 32, 'available', '', '2026-05-19 07:45:05'),
(183, '524', 33, 'available', '', '2026-05-19 07:45:05'),
(184, '524', 34, 'available', '', '2026-05-19 07:45:05'),
(185, '524', 35, 'available', '', '2026-05-19 07:45:05'),
(186, '524', 36, 'available', '', '2026-05-19 07:45:05'),
(187, '524', 37, 'available', '', '2026-05-19 07:45:05'),
(188, '524', 38, 'available', '', '2026-05-19 07:45:05'),
(189, '524', 39, 'available', '', '2026-05-19 07:45:05'),
(190, '524', 40, 'available', '', '2026-05-19 07:45:05'),
(191, '524', 41, 'available', '', '2026-05-19 07:45:05'),
(192, '524', 42, 'available', '', '2026-05-19 07:45:05'),
(193, '524', 43, 'available', '', '2026-05-19 07:45:05'),
(194, '524', 44, 'available', '', '2026-05-19 07:45:05'),
(195, '524', 45, 'available', '', '2026-05-19 07:45:05'),
(196, '524', 46, 'available', '', '2026-05-19 07:45:05'),
(197, '524', 47, 'available', '', '2026-05-19 07:45:05'),
(198, '524', 48, 'available', '', '2026-05-19 07:45:05'),
(199, '524', 49, 'available', '', '2026-05-19 07:45:05'),
(200, '524', 50, 'available', '', '2026-05-19 07:45:05'),
(231, '526', 31, 'available', NULL, '2026-05-19 07:23:31'),
(232, '526', 32, 'available', NULL, '2026-05-19 07:23:31'),
(233, '526', 33, 'available', NULL, '2026-05-19 07:23:31'),
(234, '526', 34, 'available', NULL, '2026-05-19 07:23:31'),
(235, '526', 35, 'available', NULL, '2026-05-19 07:23:31'),
(236, '526', 36, 'available', NULL, '2026-05-19 07:23:31'),
(237, '526', 37, 'available', NULL, '2026-05-19 07:23:31'),
(238, '526', 38, 'available', NULL, '2026-05-19 07:23:31'),
(239, '526', 39, 'available', NULL, '2026-05-19 07:23:31'),
(240, '526', 40, 'available', NULL, '2026-05-19 07:23:31'),
(241, '526', 41, 'available', NULL, '2026-05-19 07:23:31'),
(242, '526', 42, 'available', NULL, '2026-05-19 07:23:31'),
(243, '526', 43, 'available', NULL, '2026-05-19 07:23:31'),
(244, '526', 44, 'available', NULL, '2026-05-19 07:23:31'),
(245, '526', 45, 'available', NULL, '2026-05-19 07:23:31'),
(246, '526', 46, 'available', NULL, '2026-05-19 07:23:31'),
(247, '526', 47, 'available', NULL, '2026-05-19 07:23:31'),
(248, '526', 48, 'available', NULL, '2026-05-19 07:23:31'),
(249, '526', 49, 'available', NULL, '2026-05-19 07:23:31'),
(250, '526', 50, 'available', NULL, '2026-05-19 07:23:31'),
(281, '528', 31, 'available', NULL, '2026-05-19 07:23:31'),
(282, '528', 32, 'available', NULL, '2026-05-19 07:23:31'),
(283, '528', 33, 'available', NULL, '2026-05-19 07:23:31'),
(284, '528', 34, 'available', NULL, '2026-05-19 07:23:31'),
(285, '528', 35, 'available', NULL, '2026-05-19 07:23:31'),
(286, '528', 36, 'available', NULL, '2026-05-19 07:23:31'),
(287, '528', 37, 'available', NULL, '2026-05-19 07:23:31'),
(288, '528', 38, 'available', NULL, '2026-05-19 07:23:31'),
(289, '528', 39, 'available', NULL, '2026-05-19 07:23:31'),
(290, '528', 40, 'available', NULL, '2026-05-19 07:23:31'),
(291, '528', 41, 'available', NULL, '2026-05-19 07:23:31'),
(292, '528', 42, 'available', NULL, '2026-05-19 07:23:31'),
(293, '528', 43, 'available', NULL, '2026-05-19 07:23:31'),
(294, '528', 44, 'available', NULL, '2026-05-19 07:23:31'),
(295, '528', 45, 'available', NULL, '2026-05-19 07:23:31'),
(296, '528', 46, 'available', NULL, '2026-05-19 07:23:31'),
(297, '528', 47, 'available', NULL, '2026-05-19 07:23:31'),
(298, '528', 48, 'available', NULL, '2026-05-19 07:23:31'),
(299, '528', 49, 'available', NULL, '2026-05-19 07:23:31'),
(300, '528', 50, 'available', NULL, '2026-05-19 07:23:31'),
(331, '530', 31, 'available', NULL, '2026-05-19 07:23:31'),
(332, '530', 32, 'available', NULL, '2026-05-19 07:23:31'),
(333, '530', 33, 'available', NULL, '2026-05-19 07:23:31'),
(334, '530', 34, 'available', NULL, '2026-05-19 07:23:31'),
(335, '530', 35, 'available', NULL, '2026-05-19 07:23:31'),
(336, '530', 36, 'available', NULL, '2026-05-19 07:23:31'),
(337, '530', 37, 'available', NULL, '2026-05-19 07:23:31'),
(338, '530', 38, 'available', NULL, '2026-05-19 07:23:31'),
(339, '530', 39, 'available', NULL, '2026-05-19 07:23:31'),
(340, '530', 40, 'available', NULL, '2026-05-19 07:23:31'),
(341, '530', 41, 'available', NULL, '2026-05-19 07:23:31'),
(342, '530', 42, 'available', NULL, '2026-05-19 07:23:31'),
(343, '530', 43, 'available', NULL, '2026-05-19 07:23:31'),
(344, '530', 44, 'available', NULL, '2026-05-19 07:23:31'),
(345, '530', 45, 'available', NULL, '2026-05-19 07:23:31'),
(346, '530', 46, 'available', NULL, '2026-05-19 07:23:31'),
(347, '530', 47, 'available', NULL, '2026-05-19 07:23:31'),
(348, '530', 48, 'available', NULL, '2026-05-19 07:23:31'),
(349, '530', 49, 'available', NULL, '2026-05-19 07:23:31'),
(350, '530', 50, 'available', NULL, '2026-05-19 07:23:31'),
(381, '542', 31, 'available', NULL, '2026-05-19 07:23:31'),
(382, '542', 32, 'available', NULL, '2026-05-19 07:23:31'),
(383, '542', 33, 'available', NULL, '2026-05-19 07:23:31'),
(384, '542', 34, 'available', NULL, '2026-05-19 07:23:31'),
(385, '542', 35, 'available', NULL, '2026-05-19 07:23:31'),
(386, '542', 36, 'available', NULL, '2026-05-19 07:23:31'),
(387, '542', 37, 'available', NULL, '2026-05-19 07:23:31'),
(388, '542', 38, 'available', NULL, '2026-05-19 07:23:31'),
(389, '542', 39, 'available', NULL, '2026-05-19 07:23:31'),
(390, '542', 40, 'available', NULL, '2026-05-19 07:23:31'),
(391, '542', 41, 'available', NULL, '2026-05-19 07:23:31'),
(392, '542', 42, 'available', NULL, '2026-05-19 07:23:31'),
(393, '542', 43, 'available', NULL, '2026-05-19 07:23:31'),
(394, '542', 44, 'available', NULL, '2026-05-19 07:23:31'),
(395, '542', 45, 'available', NULL, '2026-05-19 07:23:31'),
(396, '542', 46, 'available', NULL, '2026-05-19 07:23:31'),
(397, '542', 47, 'available', NULL, '2026-05-19 07:23:31'),
(398, '542', 48, 'available', NULL, '2026-05-19 07:23:31'),
(399, '542', 49, 'available', NULL, '2026-05-19 07:23:31'),
(400, '542', 50, 'available', NULL, '2026-05-19 07:23:31');

-- --------------------------------------------------------

--
-- Table structure for table `sit_in_records`
--

CREATE TABLE `sit_in_records` (
  `id` int(11) NOT NULL,
  `id_number` varchar(50) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `purpose` varchar(100) DEFAULT NULL,
  `lab_number` varchar(10) DEFAULT NULL,
  `pc_number` int(11) DEFAULT NULL,
  `login_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `reserved_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `logout_time` timestamp NULL DEFAULT NULL,
  `status` enum('active','completed','pending','approved','cancelled') DEFAULT 'pending',
  `reward_points` int(11) DEFAULT 0,
  `approved_at` datetime DEFAULT NULL COMMENT 'Timestamp when admin approved this reservation'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sit_in_records`
--

INSERT INTO `sit_in_records` (`id`, `id_number`, `user_id`, `purpose`, `lab_number`, `pc_number`, `login_time`, `reserved_at`, `logout_time`, `status`, `reward_points`, `approved_at`) VALUES
(1, '1234', NULL, 'C Programming', '524', NULL, '2026-04-07 02:48:14', '2026-04-15 19:44:42', '2026-04-07 03:06:01', 'completed', 0, NULL),
(2, '2005', NULL, 'ASP.NET', '526', NULL, '2026-04-07 03:04:49', '2026-04-15 19:44:42', '2026-04-07 03:05:10', 'completed', 0, NULL),
(3, '2000', NULL, 'Java', '542', NULL, '2026-04-11 16:34:26', '2026-04-15 19:44:42', '2026-04-11 16:34:47', 'completed', 0, NULL),
(4, '2000', NULL, 'PHP', '528', NULL, '2026-04-13 16:17:27', '2026-04-15 19:44:42', '2026-04-13 16:17:40', 'completed', 0, NULL),
(5, '2000', NULL, 'ASP.NET', '526', NULL, '2026-04-15 19:07:58', '2026-04-15 19:44:42', '2026-04-15 19:08:08', 'completed', 0, NULL),
(6, '2000', NULL, 'ASP.NET', '524', NULL, '2026-04-15 23:00:00', '2026-04-15 19:45:21', '2026-04-15 19:46:13', 'completed', 0, NULL),
(7, '23792088', NULL, 'ASP.NET', '528', NULL, '2026-04-16 23:30:00', '2026-04-15 19:53:04', '2026-04-15 20:51:30', 'completed', 0, NULL),
(10, '1234', NULL, 'C Programming', '530', NULL, '2026-04-22 01:00:15', '2026-04-22 01:00:15', '2026-04-22 01:00:37', 'completed', 0, NULL),
(11, '1234', NULL, 'Java', '530', NULL, '2026-04-22 01:08:13', '2026-04-22 01:08:13', '2026-04-22 01:08:40', 'completed', 0, NULL),
(13, '1234', NULL, 'C Programming', '524', NULL, '2026-05-10 13:51:27', '2026-05-10 13:51:27', '2026-05-10 13:53:46', 'completed', 0, NULL),
(14, '2005', NULL, 'Java', '526', NULL, '2026-05-13 15:12:45', '2026-05-13 15:12:45', '2026-05-13 15:13:32', 'completed', 0, NULL),
(15, '2005', NULL, 'Java', '526', NULL, '2026-05-13 15:13:20', '2026-05-13 15:13:20', '2026-05-13 15:13:28', 'completed', 0, NULL),
(16, '1234', NULL, 'C Programming', '526', NULL, '2026-05-14 01:55:53', '2026-05-14 01:55:53', '2026-05-14 01:56:17', 'completed', 1, NULL),
(17, '1234', NULL, 'C Programming', '524', NULL, '2026-05-14 02:05:29', '2026-05-14 02:05:29', '2026-05-14 02:06:12', 'completed', 0, NULL),
(19, '1234', NULL, 'PHP', '524', 0, '2026-05-19 01:56:00', '2026-05-19 00:56:03', '2026-05-19 01:04:55', 'completed', 0, NULL),
(20, '1234', NULL, 'Java', '526', 0, '2026-05-19 02:06:00', '2026-05-19 01:05:45', '2026-05-19 01:09:27', 'completed', 0, NULL),
(23, '12345', NULL, 'Java', '524', 1, '2026-05-19 07:17:07', '2026-05-19 02:30:00', '2026-05-19 07:17:09', 'completed', 0, '2026-05-19 09:56:05'),
(27, '1234', NULL, 'C Programming', '526', 1, '2026-05-19 07:16:57', '2026-05-19 02:12:58', '2026-05-19 07:17:02', 'completed', 0, '2026-05-19 10:13:32');

-- --------------------------------------------------------

--
-- Table structure for table `software_availability`
--

CREATE TABLE `software_availability` (
  `id` int(11) NOT NULL,
  `lab_number` varchar(10) NOT NULL,
  `software_name` varchar(100) NOT NULL,
  `version` varchar(50) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `software_availability`
--

INSERT INTO `software_availability` (`id`, `lab_number`, `software_name`, `version`, `category`, `description`, `created_at`) VALUES
(1, '524', 'Visual Studio Code', '1.85.1', 'Code Editor', 'Lightweight code editor with extensions', '2026-05-04 15:12:08'),
(2, '524', 'XAMPP', '8.2.12', 'Development Server', 'Apache, MySQL, PHP, Perl stack', '2026-05-04 15:12:08'),
(3, '524', 'Node.js', '20.10.0', 'Runtime', 'JavaScript runtime for server-side development', '2026-05-04 15:12:08'),
(4, '524', 'Git', '2.42.0', 'Version Control', 'Distributed version control system', '2026-05-04 15:12:08'),
(5, '524', 'MySQL Workbench', '8.0.34', 'Database Tool', 'Visual database design tool', '2026-05-04 15:12:08'),
(7, '524', 'Chrome', '119.0', 'Browser', 'Web browser for testing', '2026-05-04 15:12:08'),
(8, '524', 'Firefox', '119.0', 'Browser', 'Alternative web browser', '2026-05-04 15:12:08'),
(9, '526', 'Visual Studio Code', '1.85.1', 'Code Editor', 'Lightweight code editor with extensions', '2026-05-04 15:12:08'),
(10, '526', 'XAMPP', '8.2.12', 'Development Server', 'Apache, MySQL, PHP, Perl stack', '2026-05-04 15:12:08'),
(11, '526', 'Python', '3.11.6', 'Programming Language', 'High-level programming language', '2026-05-04 15:12:08'),
(12, '526', 'Java JDK', '21.0.1', 'Programming Language', 'Java Development Kit', '2026-05-04 15:12:08'),
(13, '526', 'Eclipse IDE', '2023-09', 'IDE', 'Java IDE with plugins', '2026-05-04 15:12:08'),
(14, '526', 'IntelliJ IDEA', '2023.2', 'IDE', 'Java IDE with advanced features', '2026-05-04 15:12:08'),
(15, '526', 'Android Studio', '2022.3', 'IDE', 'Android app development', '2026-05-04 15:12:08'),
(16, '526', 'Git', '2.42.0', 'Version Control', 'Distributed version control system', '2026-05-04 15:12:08'),
(17, '528', 'Visual Studio Code', '1.85.1', 'Code Editor', 'Lightweight code editor with extensions', '2026-05-04 15:12:08'),
(18, '528', 'XAMPP', '8.2.12', 'Development Server', 'Apache, MySQL, PHP, Perl stack', '2026-05-04 15:12:08'),
(19, '528', 'Node.js', '20.10.0', 'Runtime', 'JavaScript runtime for server-side development', '2026-05-04 15:12:08'),
(20, '528', 'React DevTools', '4.28.0', 'Development Tool', 'React component debugging', '2026-05-04 15:12:08'),
(21, '528', 'MongoDB Compass', '1.40.0', 'Database Tool', 'MongoDB GUI', '2026-05-04 15:12:08'),
(22, '528', 'Docker', '24.0.6', 'Containerization', 'Container platform', '2026-05-04 15:12:08'),
(23, '528', 'VS Code Extensions', 'Various', 'Extensions', 'React, Vue, Angular extensions', '2026-05-04 15:12:08'),
(24, '530', 'Visual Studio Code', '1.85.1', 'Code Editor', 'Lightweight code editor with extensions', '2026-05-04 15:12:08'),
(25, '530', 'XAMPP', '8.2.12', 'Development Server', 'Apache, MySQL, PHP, Perl stack', '2026-05-04 15:12:08'),
(26, '530', 'PHP', '8.2.12', 'Programming Language', 'Server-side scripting', '2026-05-04 15:12:08'),
(27, '530', 'Composer', '2.6.5', 'Package Manager', 'PHP dependency manager', '2026-05-04 15:12:08'),
(28, '530', 'Laravel', '10.30.1', 'Framework', 'PHP web framework', '2026-05-04 15:12:08'),
(29, '530', 'MySQL', '8.0.34', 'Database', 'Relational database', '2026-05-04 15:12:08'),
(30, '530', 'phpMyAdmin', '5.2.1', 'Database Tool', 'Web-based MySQL admin', '2026-05-04 15:12:08'),
(31, '542', 'Visual Studio Code', '1.85.1', 'Code Editor', 'Lightweight code editor with extensions', '2026-05-04 15:12:08'),
(32, '542', 'Python', '3.11.6', 'Programming Language', 'High-level programming language', '2026-05-04 15:12:08'),
(33, '542', 'Jupyter Notebook', '7.0.6', 'Data Science', 'Interactive computing', '2026-05-04 15:12:08'),
(34, '542', 'Anaconda', '23.10.0', 'Data Science', 'Python distribution for data science', '2026-05-04 15:12:08'),
(35, '542', 'TensorFlow', '2.14.0', 'ML Framework', 'Machine learning framework', '2026-05-04 15:12:08'),
(36, '542', 'Pandas', '2.1.3', 'Data Analysis', 'Data manipulation library', '2026-05-04 15:12:08'),
(37, '542', 'NumPy', '1.25.2', 'Scientific Computing', 'Numerical computing library', '2026-05-04 15:12:08'),
(38, '542', 'Matplotlib', '3.8.0', 'Visualization', 'Plotting library', '2026-05-04 15:12:08');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `id_number` varchar(50) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `course` varchar(50) NOT NULL,
  `course_level` int(2) NOT NULL,
  `email` varchar(150) NOT NULL,
  `address` text NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `profile_picture` varchar(255) DEFAULT 'Studentlogo.png',
  `remaining_sessions` int(11) NOT NULL DEFAULT 30,
  `points` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `id_number`, `last_name`, `first_name`, `middle_name`, `course`, `course_level`, `email`, `address`, `password`, `created_at`, `profile_picture`, `remaining_sessions`, `points`) VALUES
(1, '1234', 'licardo', 'Gian', 'jared', 'BS Crim', 4, 'gianlicardo@gmail.com', 'Lapu-Lapu City', '$2y$10$fgb0hSpVgy6Bs8x7NaFp..f2RDyMRMtF287QyT782sCQ5.pR4V1C6', '2026-03-18 13:52:00', 'profile_1_1774307927.jpg', 13, 1),
(2, '2005', 'Sermonia', 'John Carlo', 'Dominguez', 'BSIT', 3, 'Sermonia@gmail.com', 'Lapu-Lapu City', '$2y$10$.KKclluA4QlJ96Tw7d0fwu4q1f464t3oexWd2ibFcsMgZtN6VVUtG', '2026-03-25 14:44:51', 'profile_2_1774450635.png', 27, 0),
(3, '2000', 'Eniong', 'Jude', 'Emmanuel', 'BSIT', 3, 'jude@gmail.com', 'Guadalupe,Cebu City', '$2y$10$fddgHGCr1Lisn.R.NIkcrOLewnukgH.c/i77YKlxJg9s8GzYpi0O.', '2026-04-11 16:23:41', 'Studentlogo.png', 25, 0),
(4, '23792088', 'Sermonia', 'John', 'Dominguez', 'BSCpE', 3, 'john@gmail.com', 'Lapu - Lapu City', '$2y$10$oxzVSuOl6npCyDl.JTuvbOY/jBDdMO9fG5mGrDNPD45UgfsDDb5hy', '2026-04-15 19:52:05', 'Studentlogo.png', 28, 0),
(5, '12345', 'Sermonia', 'John', 'Dominguez', 'BSIT', 3, 'carlo@gmail.com', 'Lapu Lapu City', '$2y$10$0Zhqs1cskxUnkqFqAb7oJeRiN.FkbZfEZWJYnyXnPMUKGoE9mBldG', '2026-05-19 01:29:37', 'Studentlogo.png', 28, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lab_pcs`
--
ALTER TABLE `lab_pcs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_lab_pc` (`lab_number`,`pc_number`);

--
-- Indexes for table `sit_in_records`
--
ALTER TABLE `sit_in_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `software_availability`
--
ALTER TABLE `software_availability`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_lab_software` (`lab_number`,`software_name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_number` (`id_number`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `lab_pcs`
--
ALTER TABLE `lab_pcs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=411;

--
-- AUTO_INCREMENT for table `sit_in_records`
--
ALTER TABLE `sit_in_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `software_availability`
--
ALTER TABLE `software_availability`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2967;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `sit_in_records`
--
ALTER TABLE `sit_in_records`
  ADD CONSTRAINT `sit_in_records_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
