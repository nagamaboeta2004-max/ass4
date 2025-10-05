-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 05, 2025 at 04:30 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ass4`
--

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `category_name` varchar(100) NOT NULL,
  `category_description` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`category_name`, `category_description`) VALUES
('اخبار رياضية', 'منراىلابكؤمىي يبرب'),
('اخبار سياسية', 'كبنرلاراسملار'),
('اخبار ثقافية', 'عيبخيهارلاحيبكالا'),
('اخبار ثقافية', 'lsdjgvfvou'),
('اخبار رياضية', 'kdjyxsbg');

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `news_id` int(11) NOT NULL,
  `news_name` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL,
  `news_details` varchar(255) NOT NULL,
  `news_image` varchar(255) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `is_deleted` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`news_id`, `news_name`, `category`, `news_details`, `news_image`, `user_id`, `is_deleted`) VALUES
(26, 'جديد', 'ثقافة', 'جديد', 'جديد', 53, 0);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(3) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(120) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`) VALUES
(19, 'salma', 'salma@gmail.com', '$2y$10$xLFxFXW0SMpnl2ntESvXBOg./PUYq6O48dkN3s.0xQjslY/WYSffm'),
(22, 'salma', 'salma@gmail.com', '$2y$10$7GgGAMBeVGqm.vSZn2ifne/AIIMlJYfqBlYU3LvvvaPeK2j.BJ7Zy'),
(28, 'lila', 'lila@gmail.com', '$2y$10$XihBVwM/59DBOEYCBiXoMuIgTI/.MnVOySZPT93l8cKbkgbZgMyHi'),
(34, 'kamal', 'kamal@gmail.com', '$2y$10$.LUxEopyiFgCH6OwDcvBUu3QsXWHekW.Ta1Ay6bbMKixbupZOM5pC'),
(39, 'lila', 'lila@gmail.com', '$2y$10$D7iN4qTgLkVao3ra1wI9we7JQWhPcJsoS2PaCZe.Bn8/FBniWMTfi'),
(47, 'asma', 'asma@gmail.com', '$2y$10$wwJTsELIQYzzgv.jrbK40.gRUI0H2ucnmtznskmLrsQl79rKHmxcq'),
(53, 'nagam', 'nagam@gmail.com', '$2y$10$OkD6nLCXjvX9yJjirRPcCuMyop6xyCWPZ9W32G09hWcQHlXXmTlFy'),
(58, 'daren', 'daren@gmail.com', '$2y$10$.D5Jo/OZswfAgxN3tc8vJeWMob41CuGKGlBjQCboZA.JeOb/LNts.'),
(75, 'salma', 'salma@gmail.com', '$2y$10$AoQx.7toyJfSAhzIfzzLxutv7OAeP8MH6baEuHb21QAjo555KGnGO'),
(88, 'salma', 'salma@gmail.com', '$2y$10$l917IVpENU8xeVL3QcEe/OQzAbx0RCHJn5ejatywLDRgLulIZrD0K'),
(97, 'toto', 'toto@gmail.com', '$2y$10$ANH.U1dMBDr4d2N.1N38KukkZS9RmamSPKZb5iSX6rWy8yY74c7mC');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`news_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `news_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `news`
--
ALTER TABLE `news`
  ADD CONSTRAINT `news_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
