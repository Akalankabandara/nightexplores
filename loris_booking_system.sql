-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 04, 2026 at 08:50 AM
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
-- Database: `loris_booking_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `activities`
--

CREATE TABLE `activities` (
  `id` int(11) NOT NULL,
  `activity_name` varchar(150) NOT NULL,
  `slug` varchar(160) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `duration_minutes` int(11) DEFAULT 60,
  `base_price` decimal(10,2) DEFAULT 0.00,
  `max_people` int(11) DEFAULT 1,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `is_featured` tinyint(1) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activities`
--

INSERT INTO `activities` (`id`, `activity_name`, `slug`, `description`, `duration_minutes`, `base_price`, `max_people`, `start_time`, `end_time`, `is_featured`, `is_active`, `created_at`) VALUES
(3, 'night safari', NULL, 'this is sample', 240, 400.00, 50, NULL, NULL, 0, 1, '2026-03-20 07:12:59'),
(4, 'Loris Watching', NULL, '', 240, 500.00, 10, NULL, NULL, 0, 1, '2026-03-20 08:18:05');

-- --------------------------------------------------------

--
-- Table structure for table `activity_vehicles`
--

CREATE TABLE `activity_vehicles` (
  `id` int(11) NOT NULL,
  `activity_id` int(11) NOT NULL,
  `vehicle_id` int(11) NOT NULL,
  `extra_price` decimal(10,2) DEFAULT 0.00,
  `is_default` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activity_vehicles`
--

INSERT INTO `activity_vehicles` (`id`, `activity_id`, `vehicle_id`, `extra_price`, `is_default`) VALUES
(3, 3, 3, 0.00, 0);

-- --------------------------------------------------------

--
-- Table structure for table `ads`
--

CREATE TABLE `ads` (
  `id` int(11) NOT NULL,
  `title` varchar(160) NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `target_url` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `position` enum('home_top','home_side','updates_page','footer') NOT NULL DEFAULT 'home_top',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ads`
--

INSERT INTO `ads` (`id`, `title`, `image_path`, `target_url`, `description`, `is_active`, `position`, `created_at`) VALUES
(1, 'First Test Advertisement', 'uploads/ads/ad_20260219_084126_aa608be4.jpg', '', 'My frist Loris Guide Campaing', 1, 'home_top', '2026-02-19 07:41:26'),
(2, 'See the rare Loris in its natural habita', 'uploads/ads/ad_20260219_090039_d9a200fd.jpg', '', '✨ Watch the Magic of the Night! See the rare Loris in its natural habitat 🌿  📅 Just book your time slot 👥 Come together with friends 🌌 Experience a guided night walk  🎟️ Limited slots available! 📩 DM us now to reserve your spot.  #LorisWatch #NightA', 1, 'home_side', '2026-02-19 08:00:39'),
(3, 'Watch the Magic of the Night', 'uploads/ads/ad_20260219_090231_60b8012d.jpg', '', 'Lets Gather around for watching Native Loris', 1, 'home_top', '2026-02-19 08:02:31'),
(4, 'Book Your Time Slot & Experience the Magic Together!', 'uploads/ads/ad_20260220_055219_0672c045.jpg', '', 'Step into the silent forest and witness the rare Loris in its natural habitat. A guided, safe, and eco-friendly night adventure awaits you.', 1, 'footer', '2026-02-19 08:07:17'),
(5, 'Update Page second Advertisment', NULL, '', 'Success Fully Completed another campaing', 1, 'updates_page', '2026-02-20 03:41:24');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `country` varchar(20) DEFAULT NULL,
  `activity_id` int(11) DEFAULT NULL,
  `vehicle_id` int(11) DEFAULT NULL,
  `booking_date` date NOT NULL,
  `slot_id` int(11) NOT NULL,
  `guest_count` int(11) NOT NULL DEFAULT 1,
  `notes` text DEFAULT NULL,
  `total_price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('pending','confirmed','cancelled') NOT NULL DEFAULT 'pending',
  `is_paid` tinyint(1) NOT NULL DEFAULT 0,
  `stripe_session_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `name`, `email`, `phone`, `country`, `activity_id`, `vehicle_id`, `booking_date`, `slot_id`, `guest_count`, `notes`, `total_price`, `status`, `is_paid`, `stripe_session_id`, `created_at`) VALUES
(1, 'test', 'test@gmail.com', NULL, 'test', 2, 0, '0000-00-00', 15, 3, NULL, 500.00, 'pending', 0, NULL, '2026-03-18 05:52:04'),
(4, 'teset', 'test@gmail.com', '775746738', 'srilanka', 1, 1, '2026-03-19', 15, 2, '0', 8800.00, 'pending', 0, NULL, '2026-03-18 07:24:58'),
(6, 'test', 'sg@gmail.com', '77575777', 'srilanka', 2, 0, '2026-03-19', 15, 2, '0', 1000.00, 'pending', 0, NULL, '2026-03-18 08:53:57'),
(7, 'test', 'test@gmail.com', '777777', 'test', 2, 0, '2026-03-19', 15, 3, '0', 1500.00, 'pending', 0, NULL, '2026-03-18 08:56:06'),
(8, 'tset', 'test@gmail.com', '07745757', 'new', 3, 0, '2026-03-22', 17, 10, '0', 4000.00, 'pending', 0, NULL, '2026-03-20 08:10:45'),
(9, 'test', 'test@gmail.com', '077575757', 'test', 3, 0, '2026-03-22', 17, 15, '0', 6000.00, 'pending', 0, NULL, '2026-03-20 08:12:41');

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

CREATE TABLE `gallery` (
  `id` int(11) NOT NULL,
  `title` varchar(150) DEFAULT NULL,
  `file_path` varchar(255) NOT NULL,
  `media_type` enum('image','video') NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gallery`
--

INSERT INTO `gallery` (`id`, `title`, `file_path`, `media_type`, `category`, `is_active`, `created_at`) VALUES
(1, 'First Loris Program', 'uploads/gallery/media_69d1339f88d33.jpg', 'image', 'Night Safari', 1, '2026-04-04 15:51:59');

-- --------------------------------------------------------

--
-- Table structure for table `sliders`
--

CREATE TABLE `sliders` (
  `id` int(11) NOT NULL,
  `title` varchar(160) DEFAULT NULL,
  `caption` varchar(255) DEFAULT NULL,
  `image_path` varchar(255) NOT NULL,
  `target_url` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sliders`
--

INSERT INTO `sliders` (`id`, `title`, `caption`, `image_path`, `target_url`, `sort_order`, `is_active`, `created_at`) VALUES
(1, 'Loris Night walk', 'Loris', 'uploads/sliders/slide_20260221_062249_7343ccb0.jpg', '', 0, 1, '2026-02-21 05:22:49'),
(2, 'Night walk 2', '', 'uploads/sliders/slide_20260221_062350_453f00c1.jpg', '', 0, 1, '2026-02-21 05:23:50');

-- --------------------------------------------------------

--
-- Table structure for table `time_slots`
--

CREATE TABLE `time_slots` (
  `id` int(11) NOT NULL,
  `date` date DEFAULT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `time_slots`
--

INSERT INTO `time_slots` (`id`, `date`, `start_time`, `end_time`, `is_active`, `created_at`) VALUES
(15, '2026-03-19', '08:00:00', '10:00:00', 1, '2026-03-18 05:29:35'),
(16, '2026-03-19', '12:00:00', '16:00:00', 1, '2026-03-18 06:14:29'),
(17, '2026-03-22', '08:30:00', '12:00:00', 1, '2026-03-20 07:10:03'),
(18, '2026-03-22', '20:00:00', '23:59:00', 1, '2026-03-20 08:15:27');

-- --------------------------------------------------------

--
-- Table structure for table `updates`
--

CREATE TABLE `updates` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `body` text NOT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT 1,
  `published_date` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `updates`
--

INSERT INTO `updates` (`id`, `title`, `body`, `is_published`, `published_date`, `created_at`) VALUES
(1, 'New Update Test', 'new test update on loris booking system .', 1, '2026-02-19', '2026-02-19 06:45:19');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `email` varchar(160) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('user','admin') NOT NULL DEFAULT 'user',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `password_hash`, `role`, `is_active`, `created_at`) VALUES
(1, 'pradeep', 'pradeep@gmail.com', '$2y$10$NtpymsymeKQiMqhHoptf7uRXr8079ZQYNluRSrgtpiXfpfg0GR2qi', 'user', 1, '2026-02-19 05:47:56'),
(2, 'lasantha pradeep', 'sglasanthapradeep@gmail.com', '$2y$10$z6c3SrYl323F.KX0xmuoaOa3dBmEtQMooOARJoRfHx7hOperJQ/CK', 'admin', 1, '2026-02-19 05:53:01');

-- --------------------------------------------------------

--
-- Table structure for table `vehicles`
--

CREATE TABLE `vehicles` (
  `id` int(11) NOT NULL,
  `vehicle_name` varchar(150) NOT NULL,
  `vehicle_type` varchar(100) NOT NULL,
  `reg_no` varchar(50) DEFAULT NULL,
  `seats` int(11) DEFAULT 1,
  `price_per_trip` decimal(10,2) DEFAULT 0.00,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vehicles`
--

INSERT INTO `vehicles` (`id`, `vehicle_name`, `vehicle_type`, `reg_no`, `seats`, `price_per_trip`, `description`, `is_active`, `created_at`) VALUES
(3, 'Jeep', '4x4 Jeep', '44554', 8, 400.00, 'tewst', 1, '2026-03-20 07:14:20');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activities`
--
ALTER TABLE `activities`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `activity_vehicles`
--
ALTER TABLE `activity_vehicles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_activity_vehicle` (`activity_id`,`vehicle_id`),
  ADD KEY `vehicle_id` (`vehicle_id`);

--
-- Indexes for table `ads`
--
ALTER TABLE `ads`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_booking_slot` (`slot_id`),
  ADD KEY `idx_activity_slot_date` (`activity_id`,`slot_id`,`booking_date`),
  ADD KEY `idx_booking_date` (`booking_date`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `time_slots`
--
ALTER TABLE `time_slots`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `updates`
--
ALTER TABLE `updates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `vehicles`
--
ALTER TABLE `vehicles`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activities`
--
ALTER TABLE `activities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `activity_vehicles`
--
ALTER TABLE `activity_vehicles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `ads`
--
ALTER TABLE `ads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `time_slots`
--
ALTER TABLE `time_slots`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `updates`
--
ALTER TABLE `updates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `vehicles`
--
ALTER TABLE `vehicles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_vehicles`
--
ALTER TABLE `activity_vehicles`
  ADD CONSTRAINT `activity_vehicles_ibfk_1` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `activity_vehicles_ibfk_2` FOREIGN KEY (`vehicle_id`) REFERENCES `vehicles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `fk_booking_slot` FOREIGN KEY (`slot_id`) REFERENCES `time_slots` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
