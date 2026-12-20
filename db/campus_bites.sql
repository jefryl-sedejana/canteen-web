-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 20, 2026 at 04:07 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `campus_bites`
--

-- --------------------------------------------------------

--
-- Table structure for table `food_items`
--

CREATE TABLE `food_items` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `image_path` varchar(200) DEFAULT NULL,
  `available` tinyint(1) DEFAULT 1,
  `stock` int(11) NOT NULL DEFAULT 50
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `food_items`
--

INSERT INTO `food_items` (`id`, `name`, `category`, `price`, `image_path`, `available`, `stock`) VALUES
(1, 'Chicken Adobo Rice', 'Rice Meals', 45.00, 'chicken_adobo_rice.png', 1, 50),
(2, 'Hotdog with Rice', 'Rice Meals', 30.00, 'hotdog_with_rice.png', 1, 50),
(3, 'Fried Chicken Rice', 'Rice Meals', 50.00, 'fried_chicken_rice.png', 1, 49),
(4, 'Siomai Rice', 'Rice Meals', 30.00, 'siomai_rice.png', 1, 50),
(5, 'Egg with Rice', 'Rice Meals', 25.00, 'egg_with_rice.png', 1, 50),
(6, 'Longganisa Rice', 'Rice Meals', 40.00, 'longganisa_rice.png', 1, 50),
(7, 'Fried Rice with Egg', 'Rice Meals', 30.00, 'fried_rice_with_egg.png', 1, 50),
(8, 'Cheese Sticks (4 pcs)', 'Snacks and Street Food', 15.00, 'cheese_sticks.png', 1, 50),
(9, 'Fish Balls (6 pcs)', 'Snacks and Street Food', 10.00, 'fish_balls.png', 1, 50),
(10, 'Kwek-Kwek (3 pcs)', 'Snacks and Street Food', 20.00, 'kwek_kwek.png', 1, 50),
(11, 'Banana Cue', 'Snacks and Street Food', 15.00, 'banana_cue.png', 1, 50),
(12, 'Turon', 'Snacks and Street Food', 15.00, 'turon.png', 1, 50),
(13, 'Lumpiang Shanghai (4 pcs)', 'Snacks and Street Food', 20.00, 'lumpiang_shanghai.png', 1, 50),
(14, 'French Fries (Small)', 'Snacks and Street Food', 25.00, 'french_fries.png', 1, 47),
(15, 'Egg Sandwich', 'Sandwiches and Bread', 20.00, 'egg_sandwich.png', 1, 50),
(16, 'Ham Sandwich', 'Sandwiches and Bread', 25.00, 'ham_sandwich.png', 1, 50),
(17, 'Cheese Sandwich', 'Sandwiches and Bread', 20.00, 'cheese_sandwich.png', 1, 50),
(18, 'Hotdog Sandwich', 'Sandwiches and Bread', 25.00, 'hotdog_sandwich.png', 1, 50),
(19, 'Cheese Bread', 'Sandwiches and Bread', 15.00, 'cheese_bread.png', 1, 50),
(20, 'Spanish Bread', 'Sandwiches and Bread', 10.00, 'spanish_bread.png', 1, 50),
(21, 'Pancit Canton', 'Noodles and Pasta', 20.00, 'pancit_canton.png', 1, 50),
(22, 'Spaghetti (Small)', 'Noodles and Pasta', 30.00, 'spaghetti_small.png', 1, 50),
(23, 'Bihon Guisado', 'Noodles and Pasta', 25.00, 'bihon_guisado.png', 1, 50),
(24, 'Macaroni Soup', 'Noodles and Pasta', 25.00, 'macaroni_soup.png', 1, 50),
(25, 'Sotanghon', 'Noodles and Pasta', 25.00, 'sotanghon.png', 1, 50),
(26, 'Gulaman Jelly Cup', 'Desserts and Sweets', 10.00, 'gulaman_jelly_cup.png', 1, 50),
(27, 'Fruit Salad Cup', 'Desserts and Sweets', 25.00, 'fruit_salad_cup.png', 1, 48),
(28, 'Buko Pandan Cup', 'Desserts and Sweets', 20.00, 'buko_pandan_cup.png', 1, 50),
(29, 'Leche Flan Cup', 'Desserts and Sweets', 25.00, 'leche_flan_cup.png', 1, 50),
(30, 'Maja Blanca', 'Desserts and Sweets', 15.00, 'maja_blanca.png', 1, 50),
(31, 'Mango Graham Bar', 'Desserts and Sweets', 20.00, 'mango_graham_bar.png', 1, 50),
(32, 'Bottled Water', 'Drinks and Beverages', 15.00, 'bottled_water.png', 1, 49),
(33, 'Iced Tea', 'Drinks and Beverages', 15.00, 'iced_tea.png', 1, 50),
(34, 'Lemonade', 'Drinks and Beverages', 15.00, 'lemonade.png', 1, 50),
(35, 'Chocolate Drink', 'Drinks and Beverages', 20.00, 'chocolate_drink.png', 1, 50),
(36, 'Melon Juice', 'Drinks and Beverages', 15.00, 'melon_juice.png', 1, 50),
(37, 'Orange Juice', 'Drinks and Beverages', 15.00, 'orange_juice.png', 1, 50),
(38, 'Milk', 'Drinks and Beverages', 20.00, 'milk.png', 1, 50),
(48, 'Fried Rice with Egg', 'Rice Meals', 30.00, 'fried_rice_with_egg.png', 1, 50);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `order_date` datetime DEFAULT current_timestamp(),
  `total` decimal(10,2) DEFAULT NULL,
  `payment` decimal(10,2) DEFAULT NULL,
  `change_amount` decimal(10,2) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'PENDING',
  `cancel_reason` varchar(200) DEFAULT NULL,
  `cancelled_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `order_date`, `total`, `payment`, `change_amount`, `status`, `cancel_reason`, `cancelled_at`) VALUES
(1, 2, '2026-11-28 21:54:25', 25.00, 200.00, 175.00, 'COMPLETED', NULL, NULL),
(2, 2, '2026-11-29 00:58:35', 135.00, 200.00, 65.00, 'CANCELLED', NULL, NULL),
(3, 2, '2026-11-29 01:01:49', 20.00, 50.00, 30.00, 'COMPLETED', NULL, NULL),
(4, 2, '2026-11-29 15:54:34', 40.00, 8000.00, 7960.00, 'COMPLETED', NULL, NULL),
(5, 2, '2026-12-01 14:19:59', 175.00, 200.00, 25.00, 'COMPLETED', NULL, NULL),
(6, 2, '2026-12-01 14:26:17', 50.00, 100.00, 50.00, 'COMPLETED', NULL, NULL),
(7, 2, '2026-12-01 14:30:54', 270.00, 1000.00, 730.00, 'COMPLETED', NULL, NULL),
(8, 2, '2026-12-01 15:01:10', 90.00, 500.00, 410.00, 'COMPLETED', NULL, NULL),
(9, 0, '2026-12-01 16:01:38', 40.00, 500.00, 460.00, 'COMPLETED', NULL, NULL),
(10, 0, '2026-12-04 10:24:19', 40.00, 50.00, 10.00, 'COMPLETED', NULL, NULL),
(11, 2, '2026-12-04 10:52:44', 120.00, 200.00, 80.00, 'CANCELLED', 'Customer did not like the dish', '2026-12-04 10:54:05'),
(12, 2, '2026-12-04 16:51:50', 75.00, 500.00, 425.00, 'CANCELLED', 'Replaced: customer changed the order', '2026-12-04 16:53:37'),
(13, 2, '2026-12-04 17:14:30', 30.00, 50.00, 20.00, 'CANCELLED', 'Change of mind', '2026-12-04 22:19:08'),
(14, 2, '2026-12-05 17:23:29', 185.00, 200.00, 15.00, 'CANCELLED', 'Change of mind', '2026-12-05 17:32:53'),
(15, 2, '2026-12-05 17:25:05', 20.00, 50.00, 30.00, 'COMPLETED', NULL, NULL),
(16, 2, '2026-12-05 17:32:23', 10.00, 30.00, 20.00, 'COMPLETED', NULL, NULL),
(17, 2, '2026-12-05 21:45:27', 30.00, 50.00, 20.00, 'CANCELLED', 'Ordered by mistake', '2026-12-05 21:47:38'),
(19, 2, '2026-12-05 22:19:07', 30.00, 45.00, 15.00, 'CANCELLED', 'check lanf if ni work ba ueuweue', '2026-12-05 22:33:11'),
(21, 2, '2026-12-06 15:23:36', 90.00, 100.00, 10.00, 'CANCELLED', 'wala, way lami', '2026-12-06 15:23:58'),
(22, 2, '2026-12-06 15:24:37', 50.00, 50.00, 0.00, 'CANCELLED', 'Ordered by mistake', '2026-12-06 16:45:16'),
(23, 2, '2026-12-06 15:35:29', 25.00, 50.00, 25.00, 'COMPLETED', NULL, NULL),
(24, 2, '2026-12-06 16:45:57', 50.00, 70.00, 20.00, 'COMPLETED', NULL, NULL),
(25, 2, '2026-12-07 11:53:59', 170.00, 1000.00, 830.00, 'CANCELLED', 'way lami', '2026-12-07 11:54:41'),
(26, 2, '2026-12-09 19:32:00', 50.00, 100.00, 50.00, 'CANCELLED', 'Replaced: customer changed the order', '2026-12-09 19:37:33'),
(27, 2, '2026-12-09 20:13:42', 45.00, 50.00, 5.00, 'COMPLETED', NULL, NULL),
(28, 2, '2026-12-09 21:24:31', 95.00, 100.00, 5.00, 'CANCELLED', 'test lang', '2026-12-09 21:26:19'),
(29, 2, '2026-12-11 09:15:20', 115.00, 150.00, 35.00, 'COMPLETED', NULL, NULL),
(30, 2, '2026-12-11 09:15:56', 30.00, 30.00, 0.00, 'CANCELLED', 'Replaced: customer changed the order', '2026-12-11 09:36:00'),
(31, 2, '2026-12-11 09:16:24', 75.00, 100.00, 25.00, 'COMPLETED', NULL, NULL),
(32, 2, '2026-12-11 09:21:52', 40.00, 50.00, 10.00, 'CANCELLED', 'Ordered by mistake', '2026-12-11 09:22:22'),
(33, 2, '2026-12-11 09:22:50', 30.00, 35.00, 5.00, 'CANCELLED', 'way lami ang na order oych', '2026-12-11 09:25:11'),
(34, 2, '2026-12-11 09:36:49', 30.00, 30.00, 0.00, 'CANCELLED', 'Change of mind', '2026-12-11 15:29:54'),
(35, 2, '2026-12-11 16:49:41', 1500.00, 2000.00, 500.00, 'COMPLETED', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `food_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `food_id`, `quantity`, `subtotal`) VALUES
(1, 1, 16, 1, 25.00),
(2, 2, 14, 2, 50.00),
(3, 2, 1, 1, 45.00),
(4, 2, 31, 2, 40.00),
(5, 3, 31, 1, 20.00),
(6, 4, 15, 2, 40.00),
(7, 5, 3, 2, 100.00),
(8, 5, 5, 1, 25.00),
(9, 5, 8, 2, 30.00),
(10, 5, 38, 1, 20.00),
(11, 6, 4, 1, 35.00),
(12, 6, 33, 1, 15.00),
(13, 7, 1, 6, 270.00),
(14, 8, 1, 2, 90.00),
(15, 9, 5, 1, 25.00),
(16, 9, 12, 1, 15.00),
(17, 10, 22, 1, 30.00),
(18, 10, 26, 1, 10.00),
(19, 11, 1, 2, 90.00),
(20, 11, 22, 1, 30.00),
(21, 12, 31, 3, 60.00),
(22, 12, 37, 1, 15.00),
(23, 13, 2, 1, 30.00),
(24, 14, 1, 1, 45.00),
(25, 14, 10, 2, 40.00),
(26, 14, 12, 1, 15.00),
(27, 14, 22, 1, 30.00),
(28, 14, 29, 1, 25.00),
(29, 14, 34, 2, 30.00),
(30, 15, 31, 1, 20.00),
(31, 16, 20, 1, 10.00),
(32, 17, 33, 2, 30.00),
(34, 19, 33, 2, 30.00),
(36, 21, 2, 1, 30.00),
(37, 21, 10, 3, 60.00),
(38, 22, 14, 2, 50.00),
(39, 23, 5, 1, 25.00),
(40, 24, 12, 1, 15.00),
(41, 24, 35, 1, 20.00),
(42, 24, 33, 1, 15.00),
(43, 25, 3, 2, 100.00),
(44, 25, 20, 1, 10.00),
(45, 25, 19, 1, 15.00),
(46, 25, 27, 1, 25.00),
(47, 25, 21, 1, 20.00),
(48, 26, 6, 1, 40.00),
(49, 26, 9, 1, 10.00),
(50, 27, 1, 1, 45.00),
(51, 28, 3, 1, 50.00),
(52, 28, 4, 1, 30.00),
(53, 28, 8, 1, 15.00),
(54, 29, 27, 2, 50.00),
(55, 29, 3, 1, 50.00),
(56, 29, 32, 1, 15.00),
(57, 30, 8, 1, 15.00),
(58, 30, 12, 1, 15.00),
(59, 31, 14, 3, 75.00),
(60, 32, 25, 1, 25.00),
(61, 32, 37, 1, 15.00),
(62, 33, 4, 1, 30.00),
(63, 34, 8, 2, 30.00),
(64, 35, 2, 50, 1500.00);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `full_name`) VALUES
(1, 'admin', 'f89d05b5cac747b9d6ad2dc00affe2ed:674eb10d9f00dc83587792500c5591270d4e09510c7e0b31762fedfb35be4fb2', 'ADMIN', 'Administrator'),
(2, 'cashier', 'df948e81c8f36d32233627e989ac6431:b14a47e09702ddfbb5d6a59ed9ae7b8efb8325f64affabf3d6810efbc29ad180', 'CASHIER', 'Canteen Staff');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `food_items`
--
ALTER TABLE `food_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `food_items`
--
ALTER TABLE `food_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
