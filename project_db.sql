-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Jan 03, 2026 at 10:24 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `project_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `barcode` varchar(100) NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) DEFAULT 0.00,
  `quantity` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `barcode`, `name`, `description`, `price`, `quantity`, `created_at`) VALUES
(1, '123456', 'Milk', '1L bottle', 2.50, 20, '2025-12-26 11:08:07'),
(2, '999000', 'Chips', 'Salt chips', 1.00, 50, '2025-12-26 11:08:07'),
(3, 'https://support.lenovo.com/qrcode?sn=MP283P9K&mtm=82K200S5ED', 'laptop', 'lenevo', 1000.00, 2, '2025-12-26 12:06:04'),
(4, '123456i', 'e', 'e', 2.00, 1, '2025-12-26 12:08:26'),
(5, '5280054611925', 'Brio University Notebook Spiral Seyes 60g 192sh', 'Brand: BASSILE FRERES', 3.42, 1, '2025-12-26 12:18:37');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password_hash`, `created_at`) VALUES
(1, 'ali', 'ali@gmail.com', '$2y$10$mUez0vgZmD7C3nZeWMer0OFZcTmS46EwckRqgtxi4ecs2s4M3WD7G', '2025-12-26 11:46:12'),
(2, 'kiki', 'kiki@gmail.com', '$2y$10$TvXr2KjjNtHZJGlDdELq4OWh4/Z/4rfyG60/AQ84BYxIu739HGu2G', '2025-12-26 11:50:47'),
(3, 'Test', 'test2@test.com', '$2y$10$KDlXas7PxuERLlXmKNcRS.SmrnqALsZ9cPZM8QbV7283odPjzmZj2', '2025-12-26 11:58:34'),
(4, 'tito', 't@gmail.com', '$2y$10$aM8DvpLU5f9uVWbWJjx4O.eACbfgxkMh6Dwzs00YxSqc7QWaOjDES', '2025-12-26 12:20:08'),
(5, 'samar', 'samar@gmail.com', '$2y$10$owSAH1RFyWcdmdGOyyLOweMSTs4XSpe0ZZHYUyPrXZNhJx.b.FPTW', '2026-01-02 16:27:24');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `barcode` (`barcode`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
