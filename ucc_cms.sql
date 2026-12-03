-- phpMyAdmin SQL Dump
-- version 5.2.3deb1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Dec 03, 2026 at 02:37 PM
-- Server version: 11.8.6-MariaDB-5ubuntu0.1 from Ubuntu
-- PHP Version: 8.5.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ucc_cms`
--

-- --------------------------------------------------------

--
-- Table structure for table `about`
--

CREATE TABLE `about` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` longtext NOT NULL,
  `featured_image` varchar(255) DEFAULT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `author_id` int(10) UNSIGNED NOT NULL,
  `editor_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `about`
--

INSERT INTO `about` (`id`, `name`, `description`, `featured_image`, `category_id`, `status`, `author_id`, `editor_id`, `created_at`, `updated_at`, `active`) VALUES
(1, 'about us', 'hellos', 'https://res.cloudinary.com/mlphpwrz/image/upload/v1793540571/Wikipedia-logo-v2-webp.webp', 10, 'active', 1, 1, '2026-11-02 23:39:38', '2026-11-02 23:43:44', 0),
(2, 'about us2', 'hellos', 'https://res.cloudinary.com/mlphpwrz/image/upload/v1793540571/Wikipedia-logo-v2-webp.webp', 12, 'active', 1, NULL, '2026-11-02 23:43:37', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` int(10) UNSIGNED NOT NULL,
  `action` varchar(50) NOT NULL,
  `description` longtext NOT NULL,
  `entity_type` varchar(50) NOT NULL,
  `entity_id` int(10) UNSIGNED DEFAULT NULL,
  `actor_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `action`, `description`, `entity_type`, `entity_id`, `actor_id`, `created_at`) VALUES
(1, 'Logged In', 'User logged in.', 'User', 1, 1, '2026-11-24 09:33:05'),
(2, 'Logged In', 'User logged in.', 'User', 1, 1, '2026-11-24 11:21:55'),
(3, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-25 01:50:28'),
(4, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-25 01:51:11'),
(5, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-25 02:03:50'),
(6, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-25 02:06:13'),
(7, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-25 03:15:11'),
(8, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-27 14:27:38'),
(9, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-27 14:55:37'),
(10, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-27 15:01:31'),
(11, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-27 17:23:29'),
(12, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-27 17:24:14'),
(13, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-27 17:48:50'),
(14, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-27 18:04:27'),
(15, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-27 18:04:38'),
(16, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-28 00:09:47'),
(17, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-28 16:37:17'),
(18, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-28 23:33:55'),
(19, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-28 23:34:01'),
(20, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-28 23:34:47'),
(21, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-29 01:48:24'),
(22, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-29 02:53:22'),
(23, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-29 07:04:30'),
(24, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-29 12:25:22'),
(25, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-29 17:17:00'),
(26, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-29 17:17:05'),
(27, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-29 17:17:09'),
(28, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-29 20:39:00'),
(29, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-29 21:19:21'),
(30, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-29 22:32:24'),
(31, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 07:14:02'),
(32, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 07:19:53'),
(33, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 07:50:44'),
(34, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 07:51:32'),
(35, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 07:55:57'),
(36, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 07:56:10'),
(37, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 08:05:50'),
(38, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 08:05:56'),
(39, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 09:02:45'),
(40, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 09:05:51'),
(41, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 09:06:25'),
(42, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 09:07:11'),
(43, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 09:07:35'),
(44, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 09:24:54'),
(45, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 09:25:18'),
(46, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 09:27:07'),
(47, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 09:27:13'),
(48, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 09:28:26'),
(49, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 09:28:36'),
(50, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 09:29:15'),
(51, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 09:29:21'),
(52, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 09:29:32'),
(53, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 09:29:37'),
(54, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 09:46:29'),
(55, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 09:46:34'),
(56, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 09:47:57'),
(57, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 09:48:06'),
(58, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 09:48:09'),
(59, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 10:18:07'),
(60, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 11:41:11'),
(61, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 14:00:12'),
(62, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 15:33:44'),
(63, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 18:27:23'),
(64, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 18:32:26'),
(65, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 18:32:35'),
(66, 'Active', 'User was activated.', 'User', 3, 1, '2026-11-30 21:00:58'),
(67, 'Deactivate', 'User was deactivated.', 'User', 3, 1, '2026-11-30 21:05:11'),
(68, 'Active', 'User was activated.', 'User', 3, 1, '2026-11-30 21:05:32'),
(69, 'Deactivate', 'User was deactivated.', 'User', 3, 1, '2026-11-30 21:21:57'),
(70, 'Active', 'User was activated.', 'User', 3, 1, '2026-11-30 21:22:08'),
(71, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 21:22:27'),
(72, 'Login', 'User logged in.', 'User', 4, 4, '2026-11-30 21:22:34'),
(73, 'Deactivate', 'User was deactivated.', 'User', 4, 4, '2026-11-30 21:22:44'),
(74, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 21:25:28'),
(75, 'Active', 'User was activated.', 'User', 4, 1, '2026-11-30 21:26:26'),
(76, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 21:26:31'),
(77, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 21:26:35'),
(78, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 21:26:40'),
(79, 'Login', 'User logged in.', 'User', 4, 4, '2026-11-30 21:26:46'),
(80, 'Deactivate', 'User was deactivated.', 'User', 4, 4, '2026-11-30 21:26:53'),
(81, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 21:46:03'),
(82, 'Active', 'User was activated.', 'User', 4, 1, '2026-11-30 21:46:17'),
(83, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 21:46:23'),
(84, 'Login', 'User logged in.', 'User', 4, 4, '2026-11-30 21:46:28'),
(85, 'Deactivate', 'User was deactivated.', 'User', 4, 4, '2026-11-30 21:46:33'),
(86, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 21:52:26'),
(87, 'Active', 'User was activated.', 'User', 4, 1, '2026-11-30 21:56:39'),
(88, 'Logout', 'User logged out.', 'User', 1, 1, '2026-11-30 21:56:43'),
(89, 'Login', 'User logged in.', 'User', 4, 4, '2026-11-30 21:56:50'),
(90, 'Deactivate', 'User was deactivated.', 'User', 4, 4, '2026-11-30 21:56:56'),
(91, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 21:59:09'),
(92, 'Login', 'User logged in.', 'User', 1, 1, '2026-11-30 23:24:24'),
(93, 'Login', 'User logged in.', 'User', 1, 1, '2026-12-01 03:34:21'),
(94, 'Activate', 'User was activated.', 'User', 4, 1, '2026-12-01 03:34:32'),
(95, 'Deactivate', 'User was deactivated.', 'User', 4, 1, '2026-12-01 03:34:46'),
(96, 'Activate', 'User was activated.', 'User', 4, 1, '2026-12-01 03:34:56'),
(97, 'Login', 'User logged in.', 'User', 1, 1, '2026-12-02 20:29:59'),
(98, 'Logout', 'User logged out.', 'User', 1, 1, '2026-12-02 21:36:18'),
(99, 'Login', 'User logged in.', 'User', 1, 1, '2026-12-02 21:36:56'),
(100, 'Logout', 'User logged out.', 'User', 1, 1, '2026-12-02 21:37:05'),
(101, 'Login', 'User logged in.', 'User', 1, 1, '2026-12-02 21:51:29'),
(102, 'Login', 'User logged in.', 'User', 1, 1, '2026-12-03 00:27:49'),
(103, 'Logout', 'User logged out.', 'User', 1, 1, '2026-12-03 00:28:01');

-- --------------------------------------------------------

--
-- Table structure for table `audit_trail`
--

CREATE TABLE `audit_trail` (
  `id` int(10) UNSIGNED NOT NULL,
  `action` varchar(50) NOT NULL,
  `description` longtext NOT NULL,
  `entity_type` varchar(50) NOT NULL,
  `entity_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `audit_trail`
--

INSERT INTO `audit_trail` (`id`, `action`, `description`, `entity_type`, `entity_id`, `user_id`, `created_at`, `active`) VALUES
(1, 'CREATE', 'Created a new post titled Title', 'University Post', 6, 1, '2026-10-24 22:37:27', 1),
(2, 'CREATE', 'Created a new post titled: Title', 'University Post', 7, 1, '2026-10-24 23:25:57', 1),
(3, 'CREATE', 'Created a new post titled: Title', 'University Post', 8, 1, '2026-10-24 23:26:20', 1),
(4, 'CREATE', 'Created a new post titled: Title', 'University Post - University News', 9, 1, '2026-10-24 23:42:07', 1),
(5, 'UPDATE', 'Updated the post titled: Title', 'University Post - University News', 1, 1, '2026-10-24 23:43:29', 1),
(6, 'UPDATE', 'Updated the post titled: Title', 'University Post - University News', 4, 1, '2026-10-24 23:49:16', 1),
(7, 'UPDATE', 'Updated the post titled: Title', 'University Post - University News', 4, 1, '2026-10-24 23:49:38', 1),
(8, 'UPDATE', 'Updated the post titled: Title', 'University Post - University News', 4, 1, '2026-10-24 23:50:19', 1),
(9, 'UPDATE', 'Updated the post titled: Title', 'University Post - University News', 4, 1, '2026-10-24 23:51:00', 1),
(10, 'UPDATE', 'Updated the post titled: Title', 'University Post - University News', 4, 1, '2026-10-24 23:51:26', 1),
(11, 'UPDATE', 'Updated the post titled: Title', 'University Post - University News', 4, 1, '2026-10-25 00:02:29', 1),
(12, 'UPDATE', 'Updated the post titled: Title', 'University Post - University News', 4, 1, '2026-10-25 00:02:44', 1),
(13, 'UPDATE', 'Updated the post titled: Title', 'University Post - University News', 4, 1, '2026-10-25 00:02:50', 1),
(14, 'UPDATE', 'Updated the post titled: Title', 'University Post - University News', 4, 1, '2026-10-25 00:02:59', 1),
(15, 'UPDATE', 'Updated the post titled: Title 2', 'University Post - University News', 4, 1, '2026-10-25 00:03:22', 1),
(16, 'UPDATE', 'Updated the post titled: Title 2', 'University Post - University News', 4, 1, '2026-10-25 08:21:18', 1),
(17, 'UPDATE', 'Updated the post titled: Title 2', 'University Post - University News', 4, 1, '2026-10-25 10:40:06', 1),
(18, 'UPDATE', 'Updated the post titled: Title 2', 'University Post - University News', 4, 1, '2026-10-25 10:40:38', 1),
(19, 'UPDATE', 'Updated the post titled: Title 2', 'University Post - University News', 4, 1, '2026-10-25 10:44:21', 1),
(20, 'UPDATE', 'Updated the post titled: Title 2', 'University Post - University News', 4, 1, '2026-10-25 10:45:53', 1),
(21, 'UPDATE', 'Updated the post titled: Title 2', 'University Post - University News', 4, 1, '2026-10-25 10:46:06', 1),
(22, 'UPDATE', 'Updated the post titled: Title 2', 'University Post - University News', 4, 1, '2026-10-25 10:48:18', 1),
(23, 'UPDATE', 'Updated the post titled: Title 2', 'University Post - University News', 8, 1, '2026-10-25 10:48:42', 1),
(24, 'UPDATE', 'Updated the post titled: Title 2', 'University Post - University News', 8, 1, '2026-10-25 10:49:29', 1),
(25, 'UPDATE', 'Updated the post titled: Title 2', 'University Post - University News', 8, 1, '2026-10-25 10:49:45', 1),
(26, 'UPDATE', 'Updated the post titled: Title 2', 'University Post - University News', 8, 1, '2026-10-25 11:35:20', 1),
(27, 'ARCHIVE', 'Archived the post titled: Title 2', 'University Post - University News', 4, 1, '2026-10-25 14:47:42', 1),
(28, 'ARCHIVE', 'Archived the post titled: Title', 'University Post - University News', 6, 1, '2026-10-25 14:49:09', 1),
(29, 'ARCHIVE', 'Archived the post titled: Title', 'University Post - University News', 7, 1, '2026-10-25 15:32:54', 1),
(30, 'UNARCHIVE', 'Unarchived the post titled: Title', 'University Post - University News', 7, 1, '2026-10-25 15:51:06', 1),
(31, 'UNARCHIVE', 'Unarchived the post titled: Title', 'University Post - University News', 6, 1, '2026-10-25 15:51:34', 1),
(32, 'ARCHIVE', 'Archived the post titled: Title', 'University Post - University News', 6, 1, '2026-10-25 15:52:08', 1),
(33, 'ARCHIVE', 'Archived the post titled: Title', 'University Post - University News', 7, 1, '2026-10-25 16:10:07', 1),
(34, 'UNARCHIVE', 'Unarchived the post titled: Title', 'University Post - University News', 7, 1, '2026-10-25 16:11:19', 1),
(35, 'UNARCHIVE', 'Unarchived the post titled: Title', 'University Post - University News', 6, 1, '2026-10-25 16:31:35', 1),
(36, 'DELETE', 'Deleted the post titled: Title', 'University Post - University News', 6, 1, '2026-10-25 16:32:04', 1),
(37, 'DELETE', 'Deleted the post titled: Title', 'University Post - University News', 7, 1, '2026-10-25 16:37:36', 1),
(38, 'CREATE', 'Created a new post titled: Title 3', 'University Post - Student Life', 10, 1, '2026-10-25 18:13:59', 1),
(39, 'UPDATE', 'Updated the post titled: Title 3', 'University Post - Student Life', 10, 1, '2026-10-25 18:15:30', 1),
(40, 'UPDATE', 'Updated the post titled: Title 3', 'University Post - Student Life', 10, 1, '2026-10-25 18:15:43', 1),
(41, 'UPDATE', 'Updated the post titled: Title 3', 'University Post - Student Life', 10, 1, '2026-10-25 18:15:54', 1),
(42, 'UPDATE', 'Updated the post titled: Title 3', 'University Post - Student Life', 10, 1, '2026-10-25 18:16:20', 1),
(43, 'UNARCHIVE', 'Unarchived the post titled: Title 2', 'University Post - University News', 4, 1, '2026-10-25 18:19:35', 1),
(44, 'DELETE', 'Deleted the post titled: Title 2', 'University Post - University News', 4, 1, '2026-10-25 18:19:52', 1),
(45, 'ARCHIVE', 'Archived the post titled: Title 3', 'University Post - Student Life', 10, 1, '2026-10-25 18:27:42', 1),
(46, 'DELETE', 'Deleted the post titled: Title 3', 'University Post - Student Life', 10, 1, '2026-10-25 18:28:02', 1),
(47, 'ARCHIVE', 'Archived the post titled: Title', 'University Post - University News', 9, 1, '2026-10-25 18:37:56', 1),
(48, 'UNARCHIVE', 'Unarchived the post titled: Title', 'University Post - University News', 9, 1, '2026-10-25 18:39:15', 1),
(49, 'ARCHIVE', 'Archived the post titled: Title', 'University Post - University News', 9, 1, '2026-10-25 18:39:36', 1),
(50, 'DELETE', 'Deleted the post titled: Title', 'University Post - University News', 9, 1, '2026-10-25 18:43:36', 1),
(51, 'ARCHIVE', 'Archived the post titled: Title 2', 'University Post - University News', 8, 1, '2026-10-25 18:45:27', 1),
(52, 'UNARCHIVE', 'Unarchived the post titled: Title 2', 'University Post - University News', 8, 1, '2026-10-25 18:46:04', 1),
(53, 'ARCHIVE', 'Archived the post titled: Title 2', 'University Post - University News', 8, 1, '2026-10-25 18:47:15', 1),
(54, 'DELETE', 'Deleted the post titled: Title 2', 'University Post - University News', 8, 1, '2026-10-25 18:47:36', 1),
(55, 'CREATE', 'Created a new post titled: Title 5', 'University Post - Community and Extension Services', 11, 1, '2026-10-25 20:32:29', 1),
(56, 'CREATE', 'Created a new post titled: Title 5', 'University Post - Community and Extension Services', 12, 1, '2026-10-25 20:32:47', 1),
(57, 'ARCHIVE', 'Archived the post titled: Title 5', 'University Post - Community and Extension Services', 11, 1, '2026-10-25 20:48:23', 1),
(58, 'ARCHIVE', 'Archived the post titled: Title 5', 'University Post - Community and Extension Services', 12, 1, '2026-10-25 20:48:40', 1),
(59, 'CREATE', 'Created a new post titled: Title 6', 'University Post - Admission', 13, 1, '2026-10-26 23:53:25', 1),
(60, 'CREATE', 'Created a new post titled: Title 6', 'University Post - Admission', 14, 1, '2026-10-27 00:01:02', 1),
(61, 'CREATE', 'Created a new post titled: Title 6', 'University Post - Admission', 15, 1, '2026-10-27 00:28:35', 1),
(62, 'CREATE', 'Created a new post titled: Title 6', 'University Post - Admission', 16, 1, '2026-10-27 00:45:14', 1),
(63, 'CREATE', 'Created a new post titled: Title 6', 'University Post - Admission', 17, 1, '2026-10-27 00:47:39', 1),
(64, 'CREATE', 'Created a new post titled: Title 6', 'University Post - Admission', 18, 1, '2026-10-27 00:47:54', 1),
(65, 'CREATE', 'Created a new post titled: Title 6', 'University Post - Admission', 19, 1, '2026-10-27 00:49:04', 1),
(66, 'CREATE', 'Created a new post titled: Title 6', 'University Post - Admission', 20, 1, '2026-10-27 00:49:18', 1),
(67, 'CREATE', 'Created a new post titled: Title 6', 'University Post - Admission', 21, 1, '2026-10-27 00:51:52', 1),
(68, 'UPDATE', 'Updated the post titled: Title 6', 'University Post - Admission', 20, 1, '2026-10-27 00:54:30', 1),
(69, 'UPDATE', 'Updated the post titled: Title 6', 'University Post - Admission', 20, 1, '2026-10-27 00:55:46', 1),
(70, 'UPDATE', 'Updated the post titled: Title 6', 'University Post - Admission', 20, 1, '2026-10-27 00:55:58', 1),
(71, 'UPDATE', 'Updated the post titled: Title 6', 'University Post - Admission', 20, 1, '2026-10-27 00:56:08', 1),
(72, 'UPDATE', 'Updated the post titled: Title 6', 'University Post - Admission', 20, 1, '2026-10-27 00:57:30', 1),
(73, 'UPDATE', 'Updated the post titled: Title 6', 'University Post - Admission', 20, 1, '2026-10-27 00:57:47', 1),
(74, 'UPDATE', 'Updated the post titled: Title 6', 'University Post - Admission', 20, 1, '2026-10-27 00:59:46', 1),
(75, 'ARCHIVE', 'Archived the post titled: Title 6', 'University Post - Admission', 20, 1, '2026-10-27 01:38:07', 1),
(76, 'ARCHIVE', 'Archived the post titled: Title 6', 'University Post - Admission', 21, 1, '2026-10-27 01:38:37', 1),
(77, 'ARCHIVE', 'Archived the post titled: Title 6', 'University Post - Admission', 19, 1, '2026-10-27 01:41:43', 1),
(78, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 02:05:12', 1),
(79, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 02:05:42', 1),
(80, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 02:19:46', 1),
(81, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 03:44:24', 1),
(82, 'UPDATE', 'Updated the post titled: Title 6', 'University Post - Admission', 19, 1, '2026-10-27 03:46:12', 1),
(83, 'CREATE', 'Created a new post titled: Title 6', 'University Post - Admission', 22, 1, '2026-10-27 04:37:24', 1),
(84, 'CREATE', 'Created a new post titled: Title 6', 'University Post - Admission', 23, 1, '2026-10-27 04:38:02', 1),
(85, 'UPDATE', 'Updated the post titled: Gojo Satoru Duck', 'University Post - Admission', 23, 1, '2026-10-27 04:38:29', 1),
(86, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 11:53:51', 1),
(87, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 11:54:29', 1),
(88, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 11:55:59', 1),
(89, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 11:59:57', 1),
(90, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 12:00:52', 1),
(91, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 12:04:02', 1),
(92, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 18:16:34', 1),
(93, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 19:42:34', 1),
(94, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 20:17:20', 1),
(95, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 21:15:11', 1),
(96, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 22:46:26', 1),
(97, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 22:50:18', 1),
(98, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 22:53:25', 1),
(99, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-27 22:59:36', 1),
(100, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 00:43:52', 1),
(101, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 00:58:48', 1),
(102, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 01:01:09', 1),
(103, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 01:05:00', 1),
(104, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 01:05:44', 1),
(105, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 01:05:49', 1),
(106, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 01:07:23', 1),
(107, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 01:07:26', 1),
(108, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 01:08:05', 1),
(109, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 01:08:10', 1),
(110, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 01:08:41', 1),
(111, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 01:08:45', 1),
(112, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 01:09:11', 1),
(113, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 01:09:20', 1),
(114, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 01:10:08', 1),
(115, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 01:13:23', 1),
(116, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 01:13:34', 1),
(117, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 01:31:10', 1),
(118, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 01:33:53', 1),
(119, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 01:34:04', 1),
(120, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 01:34:12', 1),
(121, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 01:36:17', 1),
(122, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 01:36:23', 1),
(123, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 06:27:21', 1),
(124, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 06:27:38', 1),
(125, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 06:27:48', 1),
(126, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 06:28:07', 1),
(127, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 09:49:08', 1),
(128, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 09:49:15', 1),
(129, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 09:49:19', 1),
(130, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 10:13:41', 1),
(131, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 10:13:57', 1),
(132, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 10:28:52', 1),
(133, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 10:28:57', 1),
(134, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 11:18:58', 1),
(135, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 11:43:59', 1),
(136, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 11:44:09', 1),
(137, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 11:54:05', 1),
(138, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 11:54:18', 1),
(139, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 11:55:52', 1),
(140, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 11:56:43', 1),
(141, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 11:56:56', 1),
(142, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 11:57:01', 1),
(143, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 12:04:59', 1),
(144, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 15:58:31', 1),
(145, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 16:47:13', 1),
(146, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 17:38:09', 1),
(147, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 17:38:15', 1),
(148, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 17:39:06', 1),
(149, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 17:39:13', 1),
(150, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 17:41:57', 1),
(151, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 17:42:04', 1),
(152, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 17:42:40', 1),
(153, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 17:42:57', 1),
(154, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 17:45:33', 1),
(155, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 17:45:36', 1),
(156, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 17:46:04', 1),
(157, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 17:46:05', 1),
(158, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 17:56:04', 1),
(159, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 17:56:06', 1),
(160, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 20:49:04', 1),
(161, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 20:52:31', 1),
(162, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 20:52:45', 1),
(163, 'CREATE', 'Created a new post titled: hello', 'University Post - University News', 24, 1, '2026-10-28 20:54:31', 1),
(164, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 21:13:01', 1),
(165, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 21:13:42', 1),
(166, 'CREATE', 'Created a new post titled: fdfd', 'University Post - Student Life', 25, 1, '2026-10-28 21:29:23', 1),
(167, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 21:31:30', 1),
(168, 'CREATE', 'Created a new post titled: fdf', 'University Post - Alumni', 26, 1, '2026-10-28 21:32:13', 1),
(169, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 21:33:44', 1),
(170, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 21:37:51', 1),
(171, 'CREATE', 'Created a new post titled: dsds', 'University Post - Admission', 27, 1, '2026-10-28 21:38:34', 1),
(172, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 21:40:26', 1),
(173, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 21:45:47', 1),
(174, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 21:46:37', 1),
(175, 'CREATE', 'Created a new post titled: fdfdfd', 'University Post - Alumni', 28, 1, '2026-10-28 21:48:08', 1),
(176, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 21:49:25', 1),
(177, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 21:50:50', 1),
(178, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 21:54:18', 1),
(179, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 21:54:21', 1),
(180, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 21:54:34', 1),
(181, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 21:54:36', 1),
(182, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-28 21:54:51', 1),
(183, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-28 21:54:52', 1),
(184, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-29 01:07:02', 1),
(185, 'CREATE', 'Created a new post titled: ou', 'University Post - Community and Extension Services', 29, 1, '2026-10-29 01:27:53', 1),
(186, 'CREATE', 'Created a new post titled: fdfd', 'University Post - Community and Extension Services', 30, 1, '2026-10-29 01:44:59', 1),
(187, 'UPDATE', 'Updated the post titled: fdfd', 'University Post - Community and Extension Services', 30, 1, '2026-10-29 02:22:28', 1),
(188, 'UPDATE', 'Updated the post titled: fdfd', 'University Post - Community and Extension Services', 30, 1, '2026-10-29 02:32:20', 1),
(189, 'UPDATE', 'Updated the post titled: hello', 'University Post - Community and Extension Services', 30, 1, '2026-10-29 02:33:14', 1),
(190, 'UPDATE', 'Updated the post titled: hello', 'University Post - Community and Extension Services', 30, 1, '2026-10-29 02:33:58', 1),
(191, 'UPDATE', 'Updated the post titled: hello', 'University Post - Community and Extension Services', 30, 1, '2026-10-29 02:34:12', 1),
(192, 'ARCHIVE', 'Archived the post titled: hello', 'University Post - Community and Extension Services', 30, 1, '2026-10-29 02:45:03', 1),
(193, 'UPDATE', 'Updated the post titled: fdfdfd', 'University Post - Alumni', 28, 1, '2026-10-29 02:52:29', 1),
(194, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-29 02:58:41', 1),
(195, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-29 02:59:30', 1),
(196, 'UPDATE', 'Updated the post titled: dsds', 'University Post - Admission', 27, 1, '2026-10-29 03:02:58', 1),
(197, 'UPDATE', 'Updated the post titled: dsds', 'University Post - Admission', 27, 1, '2026-10-29 03:09:35', 1),
(198, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-29 04:32:21', 1),
(199, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-29 13:48:54', 1),
(200, 'UPDATE', 'Updated the post titled: ou', 'University Post - Community and Extension Services', 29, 1, '2026-10-29 13:55:27', 1),
(201, 'UPDATE', 'Updated the post titled: hello', 'University Post - University News', 24, 1, '2026-10-29 14:55:49', 1),
(202, 'UPDATE', 'Updated the post titled: Title 6', 'University Post - Admission', 13, 1, '2026-10-29 15:13:47', 1),
(203, 'UPDATE', 'Updated the post titled: Title 6', 'University Post - Admission', 18, 1, '2026-10-29 15:14:16', 1),
(204, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-29 15:15:50', 1),
(205, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-29 15:15:56', 1),
(206, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-29 15:16:03', 1),
(207, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-29 15:16:16', 1),
(208, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-29 15:16:25', 1),
(209, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-29 15:16:30', 1),
(210, 'UPDATE', 'Updated the post titled: dsds', 'University Post - Admission', 27, 1, '2026-10-29 15:34:03', 1),
(211, 'UPDATE', 'Updated the post titled: fdfdfd', 'University Post - Alumni', 28, 1, '2026-10-29 15:34:33', 1),
(212, 'CREATE', 'Created a new post titled: peter', 'University Post - Community and Extension Services', 31, 1, '2026-10-29 15:44:50', 1),
(213, 'UPDATE', 'Updated the post titled: peter', 'University Post - Community and Extension Services', 31, 1, '2026-10-29 15:45:02', 1),
(214, 'UPDATE', 'Updated the post titled: peter', 'University Post - Community and Extension Services', 31, 1, '2026-10-29 15:45:12', 1),
(215, 'UPDATE', 'Updated the post titled: peter', 'University Post - Community and Extension Services', 31, 1, '2026-10-29 15:45:22', 1),
(216, 'UPDATE', 'Updated the post titled: peter', 'University Post - Community and Extension Services', 31, 1, '2026-10-29 15:45:48', 1),
(217, 'UPDATE', 'Updated the post titled: peter', 'University Post - Community and Extension Services', 31, 1, '2026-10-29 15:45:56', 1),
(218, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-29 15:53:26', 1),
(219, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-29 16:24:36', 1),
(220, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-29 17:16:30', 1),
(221, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-29 17:16:44', 1),
(222, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-29 17:17:04', 1),
(223, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-29 17:17:14', 1),
(224, 'UPDATE', 'Updated the post titled: fdfdfd', 'University Post - Alumni', 28, 1, '2026-10-29 17:58:41', 1),
(225, 'ARCHIVE', 'Archived the post titled: fdfdfd', 'University Post - Alumni', 28, 1, '2026-10-29 17:58:46', 1),
(226, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-29 19:40:41', 1),
(227, 'UPDATE', 'Updated the post titled: hello', 'University Post - University News', 24, 1, '2026-10-29 19:40:52', 1),
(228, 'UPDATE', 'Updated the post titled: ou', 'University Post - Community and Extension Services', 29, 1, '2026-10-29 20:25:57', 1),
(229, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-29 20:31:56', 1),
(230, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-10-29 20:32:59', 1),
(231, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-29 20:33:29', 1),
(232, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-29 23:23:04', 1),
(233, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-30 10:10:24', 1),
(234, 'UPDATE', 'Updated the post titled: peter', 'University Post - Community and Extension Services', 31, 1, '2026-10-30 11:47:36', 1),
(235, 'CREATE', 'Created a new official profile for: hello', 'Executive Official', 1, 1, '2026-10-30 11:49:00', 1),
(236, 'UPDATE', 'Updated the official profile for: hello', 'Executive Official', 1, 1, '2026-10-30 11:49:21', 1),
(237, 'UPDATE', 'Updated the official profile for: hello', 'Executive Official', 1, 1, '2026-10-30 11:49:33', 1),
(238, 'UPDATE', 'Updated the official profile for: hello', 'Executive Official', 1, 1, '2026-10-30 11:49:59', 1),
(239, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-30 13:03:46', 1),
(240, 'UPDATE', 'Updated the official profile for: hello', 'Executive Official', 1, 1, '2026-10-30 13:07:31', 1),
(241, 'UPDATE', 'Updated the official profile for: hello', 'Executive Official', 1, 1, '2026-10-30 13:11:03', 1),
(242, 'UPDATE', 'Updated the official profile for: hello', 'Executive Official', 1, 1, '2026-10-30 13:12:38', 1),
(243, 'UPDATE', 'Updated the official profile for: hello', 'Executive Official', 1, 1, '2026-10-30 13:18:15', 1),
(244, 'UPDATE', 'Updated the post titled: fdf', 'University Post - Alumni', 26, 1, '2026-10-30 13:23:14', 1),
(245, 'UPDATE', 'Updated the post titled: Gojo Satoru Duck', 'University Post - Admission', 23, 1, '2026-10-30 13:23:42', 1),
(246, 'UPDATE', 'Updated the official profile for: hello', 'Executive Official', 1, 1, '2026-10-30 13:24:28', 1),
(247, 'UPDATE', 'Updated the post titled: ou', 'University Post - Community and Extension Services', 29, 1, '2026-10-30 13:50:49', 1),
(248, 'DELETE', 'Deleted the official profile for: hello', 'Executive Official', 1, 1, '2026-10-30 14:00:06', 1),
(249, 'CREATE', 'Created a new official profile for: name', 'Executive Official', 2, 1, '2026-10-30 14:24:53', 1),
(250, 'UPDATE', 'Updated the official profile for: name', 'Executive Official', 2, 1, '2026-10-30 14:27:05', 1),
(251, 'UPDATE', 'Updated the official profile for: name', 'Executive Official', 2, 1, '2026-10-30 14:30:28', 1),
(252, 'UPDATE', 'Updated the official profile for: name', 'Executive Official', 2, 1, '2026-10-30 14:30:37', 1),
(253, 'CREATE', 'Created a new official profile for: name 2', 'Executive Official', 3, 1, '2026-10-30 14:31:22', 1),
(254, 'CREATE', 'Created a new official profile for: name 3', 'Executive Official', 4, 1, '2026-10-30 14:31:38', 1),
(255, 'UPDATE', 'Updated the official profile for: name', 'Executive Official', 2, 1, '2026-10-30 14:31:49', 1),
(256, 'UPDATE', 'Updated the official profile for: name 3', 'Executive Official', 4, 1, '2026-10-30 14:32:15', 1),
(257, 'UPDATE', 'Updated the official profile for: name', 'Executive Official', 2, 1, '2026-10-30 14:39:38', 1),
(258, 'UPDATE', 'Updated the official profile for: name 3', 'Executive Official', 4, 1, '2026-10-30 14:40:07', 1),
(259, 'DELETE', 'Deleted the official profile for: name 3', 'Executive Official', 4, 1, '2026-10-30 14:40:18', 1),
(260, 'DELETE', 'Deleted the official profile for: name', 'Executive Official', 2, 1, '2026-10-30 14:40:33', 1),
(261, 'CREATE', 'Created a new official profile for: name 1', 'Executive Official', 5, 1, '2026-10-30 14:40:54', 1),
(262, 'CREATE', 'Created a new official profile for: name 3', 'Executive Official', 6, 1, '2026-10-30 14:41:21', 1),
(263, 'DELETE', 'Deleted the official profile for: name 3', 'Executive Official', 6, 1, '2026-10-30 14:55:22', 1),
(264, 'UPDATE', 'Updated the official profile for: name 1', 'Executive Official', 5, 1, '2026-10-30 15:05:56', 1),
(265, 'CREATE', 'Created a new official profile for: name 4', 'Executive Official', 7, 1, '2026-10-30 15:13:54', 1),
(266, 'UPDATE', 'Updated the official profile for: name 4', 'Executive Official', 7, 1, '2026-10-30 15:14:32', 1),
(267, 'CREATE', 'Created a new regent profile for: name 1', 'Board Regent', 1, 1, '2026-10-30 15:17:32', 1),
(268, 'CREATE', 'Created a new regent profile for: name 2', 'Board Regent', 2, 1, '2026-10-30 15:18:02', 1),
(269, 'CREATE', 'Created a new regent profile for: name 3', 'Board Regent', 3, 1, '2026-10-30 15:20:09', 1),
(270, 'UPDATE', 'Updated the regent profile for: name 2', 'Board Regent', 2, 1, '2026-10-30 15:27:28', 1),
(271, 'UPDATE', 'Updated the regent profile for: name 3', 'Board Regent', 3, 1, '2026-10-30 15:27:40', 1),
(272, 'DELETE', 'Deleted the regent profile for: name 2', 'Board Regent', 2, 1, '2026-10-30 15:29:55', 1),
(273, 'DELETE', 'Deleted the regent profile for: name 1', 'Board Regent', 1, 1, '2026-10-30 15:30:11', 1),
(274, 'CREATE', 'Created a new unit profile for: unit 1', 'Unit', 1, 1, '2026-10-30 16:24:47', 1),
(275, 'CREATE', 'Created a new official profile for: name', 'Executive Official', 8, 1, '2026-10-30 16:25:27', 1),
(276, 'CREATE', 'Created a new regent profile for: name', 'Board Regent', 4, 1, '2026-10-30 16:26:00', 1),
(277, 'UPDATE', 'Updated the regent profile for: name', 'Board Regent', 4, 1, '2026-10-30 16:26:46', 1),
(278, 'UPDATE', 'Updated the regent profile for: name', 'Board Regent', 4, 1, '2026-10-30 16:26:59', 1),
(279, 'UPDATE', 'Updated the official profile for: name', 'Executive Official', 8, 1, '2026-10-30 16:27:25', 1),
(280, 'UPDATE', 'Updated the official profile for: name', 'Executive Official', 8, 1, '2026-10-30 16:27:35', 1),
(281, 'CREATE', 'Created a new unit profile for: naem', 'Unit', 2, 1, '2026-10-30 16:33:35', 1),
(282, 'UPDATE', 'Updated the unit profile for: naem', 'Unit', 2, 1, '2026-10-30 16:38:47', 1),
(283, 'UPDATE', 'Updated the unit profile for: naem', 'Unit', 2, 1, '2026-10-30 16:39:14', 1),
(284, 'UPDATE', 'Updated the unit profile for: unit 1', 'Unit', 1, 1, '2026-10-30 16:40:25', 1),
(285, 'DELETE', 'Deleted the unit profile for: unit 1', 'Unit', 1, 1, '2026-10-30 16:42:49', 1),
(286, 'CREATE', 'Created unit information titled: info for unit: naem', 'Unit Information', 1, 1, '2026-10-30 17:46:31', 1),
(287, 'UPDATE', 'Updated unit information titled: info for unit: naem', 'Unit Information', 1, 1, '2026-10-30 18:02:11', 1),
(289, 'CREATE', 'Created a new unit profile for: unit', 'Unit', 3, 1, '2026-10-30 18:07:46', 1),
(290, 'DELETE', 'Deleted unit information titled: info', 'Unit Information', 1, 1, '2026-10-30 18:20:49', 1),
(291, 'CREATE', 'Created unit information titled: name for unit: naem', 'Unit Information', 2, 1, '2026-10-30 18:21:04', 1),
(292, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-10-30 21:08:49', 1),
(293, 'CREATE', 'Created program titled: name for unit: naem', 'Program', 1, 1, '2026-10-30 21:27:32', 1),
(294, 'DELETE', 'Deleted the program: name', 'Program', 1, 1, '2026-10-30 21:29:21', 1),
(295, 'CREATE', 'Created program titled: name for unit: naem', 'Program', 2, 1, '2026-10-30 21:29:40', 1),
(296, 'UPDATE', 'Updated program titled: name for unit: naem', 'Program', 2, 1, '2026-10-30 21:29:48', 1),
(297, 'CREATE', 'Created program titled: name for unit: naem', 'Program', 3, 1, '2026-10-30 21:46:06', 1),
(298, 'CREATE', 'Created a new post titled: title', 'Unit Post - Unit News', 1, 1, '2026-10-30 21:55:54', 1),
(299, 'UPDATE', 'Updated the post titled: title', 'Unit Post - Unit News', 1, 1, '2026-10-30 22:07:14', 1),
(300, 'UPDATE', 'Updated the post titled: title', 'Unit Post - Unit News', 1, 1, '2026-10-30 22:07:36', 1),
(301, 'UPDATE', 'Updated the post titled: title', 'Unit Post - Unit News', 1, 1, '2026-10-30 22:07:46', 1),
(302, 'UPDATE', 'Updated the post titled: peter', 'University Post - Community and Extension Services', 31, 1, '2026-10-30 22:08:48', 1),
(303, 'DELETE', 'Deleted unit post titled: title', 'Unit Post', 1, 1, '2026-10-30 22:09:18', 1),
(304, 'CREATE', 'Created a new post titled: title', 'Unit Post - Unit News', 2, 1, '2026-10-30 22:09:51', 1),
(305, 'UPDATE', 'Updated the post titled: title', 'Unit Post - Unit News', 2, 1, '2026-10-30 22:10:00', 1),
(306, 'CREATE', 'Created a new post titled: title', 'Program Post - Program News', 1, 1, '2026-10-30 22:22:58', 1),
(307, 'UPDATE', 'Updated the post titled: title', 'Program Post - Program News', 1, 1, '2026-10-30 22:23:32', 1),
(308, 'UPDATE', 'Updated the post titled: title', 'Program Post - Program News', 1, 1, '2026-10-30 22:23:54', 1),
(309, 'DELETE', 'Deleted program post titled: title', 'Program Post', 1, 1, '2026-10-30 22:25:08', 1),
(310, 'CREATE', 'Created a new post titled: title', 'Program Post - Program News', 2, 1, '2026-10-30 22:25:43', 1),
(311, 'CREATE', 'Created program titled: program 1 for unit: naem', 'Program', 4, 1, '2026-10-30 22:26:12', 1),
(312, 'CREATE', 'Created a new post titled: title', 'Program Post - Program News', 3, 1, '2026-10-30 22:26:52', 1),
(313, 'UPDATE', 'Updated the post titled: title', 'Program Post - Program News', 2, 1, '2026-10-30 22:51:27', 1),
(314, 'ARCHIVE', 'Archived program post titled: title', 'Program Post', 2, 1, '2026-10-30 23:00:13', 1),
(315, 'ARCHIVE', 'Archived unit post titled: title', 'Unit Post', 2, 1, '2026-10-30 23:00:18', 1),
(316, 'UNARCHIVE', 'Unarchived post titled: title', 'Unit Post', 2, 1, '2026-10-30 23:07:30', 1),
(317, 'ARCHIVE', 'Archived unit post titled: title', 'Unit Post', 2, 1, '2026-10-30 23:07:52', 1),
(318, 'UNARCHIVE', 'Unarchived post titled: title', 'Unit Post', 2, 1, '2026-10-30 23:08:03', 1),
(319, 'DELETE', 'Deleted archived post titled: title', 'Program Post', 2, 1, '2026-10-30 23:08:07', 1),
(320, 'ARCHIVE', 'Archived program post titled: title', 'Program Post', 3, 1, '2026-10-30 23:09:15', 1),
(321, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 14:38:14', 1),
(322, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 15:15:34', 1),
(323, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 15:59:21', 1),
(324, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-01 15:59:34', 1),
(325, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 17:10:30', 1),
(326, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 17:28:04', 1),
(327, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 17:28:31', 1),
(328, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 17:28:57', 1),
(329, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 19:22:45', 1),
(330, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 19:30:44', 1),
(331, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-01 20:15:10', 1),
(332, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 20:16:50', 1),
(333, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-01 20:16:52', 1),
(334, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 20:20:25', 1),
(335, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-01 20:20:34', 1),
(336, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 20:20:39', 1),
(337, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-01 20:20:53', 1),
(338, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 20:21:01', 1),
(339, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-01 20:22:16', 1),
(340, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 20:22:22', 1),
(341, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 21:46:22', 1),
(342, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-01 21:57:40', 1),
(343, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 21:57:50', 1),
(344, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-01 21:58:06', 1),
(345, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 21:58:17', 1),
(346, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-01 21:59:42', 1),
(347, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 21:59:50', 1),
(348, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-01 22:01:00', 1),
(349, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 22:02:10', 1),
(350, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-01 22:18:09', 1),
(351, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 22:18:15', 1),
(352, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-01 22:19:04', 1),
(353, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 22:19:37', 1),
(354, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-01 22:21:01', 1),
(355, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 22:27:49', 1),
(356, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-01 22:33:35', 1),
(357, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 22:36:57', 1),
(358, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-01 23:42:59', 1),
(360, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-02 00:42:59', 1),
(361, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 00:43:07', 1),
(362, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-02 01:15:26', 1),
(363, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 01:15:35', 1),
(364, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-02 01:41:14', 1),
(365, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 01:41:17', 1),
(366, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-02 01:41:57', 1),
(367, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 01:42:01', 1),
(368, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-02 01:42:55', 1),
(369, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 01:43:41', 1),
(370, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-02 01:44:19', 1),
(371, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 01:44:25', 1),
(372, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-02 02:05:31', 1),
(373, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 02:05:41', 1),
(374, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-02 02:05:50', 1),
(375, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 02:06:12', 1),
(376, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-02 03:15:20', 1),
(377, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 03:15:25', 1),
(378, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-02 03:22:03', 1),
(379, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 03:23:36', 1),
(380, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 09:12:30', 1),
(381, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 11:12:03', 1),
(382, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 13:26:19', 1),
(383, 'UPDATE', 'Updated the user named: mky123', 'User', 1, 1, '2026-11-02 13:58:53', 1),
(384, 'UPDATE', 'Updated the user named: mky', 'User', 1, 1, '2026-11-02 13:59:08', 1),
(385, 'CREATE', 'Created a new user named: uouo', 'User', 3, 1, '2026-11-02 14:11:03', 1),
(386, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-02 14:11:22', 1),
(387, 'LOGIN', 'User uouo logged in.', 'User', 3, 3, '2026-11-02 14:11:28', 1),
(388, 'LOGOUT', 'User uouo logged out.', 'User', 3, 3, '2026-11-02 14:11:42', 1),
(389, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 14:11:47', 1),
(390, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-02 14:11:51', 1),
(391, 'LOGIN', 'User uouo logged in.', 'User', 3, 3, '2026-11-02 14:11:55', 1),
(392, 'LOGOUT', 'User uouo logged out.', 'User', 3, 3, '2026-11-02 14:12:01', 1),
(393, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 14:12:05', 1),
(394, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-02 14:23:51', 1),
(395, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 14:23:57', 1),
(396, 'DELETE', 'Deleted the user named: uouo', 'User', 3, 1, '2026-11-02 14:25:48', 1),
(397, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-02 14:25:54', 1),
(398, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 14:26:07', 1),
(399, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 15:10:57', 1),
(400, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 15:12:14', 1),
(401, 'CREATE', 'Created a new contact named: kapit bahay', 'Contact', 1, 1, '2026-11-02 16:17:21', 1),
(402, 'CREATE', 'Created a new contact named: kapit bahay 2', 'Contact', 2, 1, '2026-11-02 16:18:35', 1),
(403, 'CREATE', 'Created a new contact named: dkasd', 'Contact', 3, 1, '2026-11-02 16:19:57', 1),
(404, 'CREATE', 'Created a new contact named: dfdfdfdf', 'Contact', 4, 1, '2026-11-02 16:20:07', 1),
(405, 'CREATE', 'Created a new contact named: dddddd', 'Contact', 5, 1, '2026-11-02 16:20:18', 1),
(406, 'CREATE', 'Created a new contact named: dfdfdfdfd', 'Contact', 6, 1, '2026-11-02 16:20:35', 1),
(407, 'CREATE', 'Created a new contact named: dfdfdsdfs', 'Contact', 7, 1, '2026-11-02 16:21:31', 1),
(408, 'CREATE', 'Created a new contact named: dfdsdsfsdf', 'Contact', 8, 1, '2026-11-02 16:21:50', 1),
(409, 'CREATE', 'Created a new contact named: dfdfdsfs', 'Contact', 9, 1, '2026-11-02 16:22:01', 1),
(410, 'CREATE', 'Created a new contact named: fsfsfsdfsdfs', 'Contact', 10, 1, '2026-11-02 16:22:20', 1),
(411, 'CREATE', 'Created a new contact named: dfdfsdfsfs', 'Contact', 11, 1, '2026-11-02 16:24:41', 1),
(412, 'UPDATE', 'Updated the contact named: hello world', 'Contact', 11, 1, '2026-11-02 16:30:22', 1),
(413, 'DELETE', 'Deleted the contact named: fsfsfsdfsdfs', 'Contact', 10, 1, '2026-11-02 16:32:22', 1),
(414, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-02 17:32:30', 1),
(415, 'CREATE', 'Created a new contact named: name', 'Contact', 12, 1, '2026-11-02 17:33:05', 1),
(416, 'CREATE', 'Created a new e-service named: aims', 'E-Service', 1, 1, '2026-11-02 18:17:11', 1),
(417, 'CREATE', 'Created a new e-service named: aims-', 'E-Service', 2, 1, '2026-11-02 18:20:06', 1),
(418, 'CREATE', 'Created a new post titled: titl', 'University Post - Community and Extension Services', 32, 1, '2026-11-02 18:51:03', 1),
(419, 'CREATE', 'Created a new post titled: title', 'University Post - Community and Extension Services', 33, 1, '2026-11-02 19:16:18', 1),
(420, 'UPDATE', 'Updated the post titled: title', 'University Post - Community and Extension Services', 33, 1, '2026-11-02 19:16:33', 1),
(421, 'UPDATE', 'Updated the post titled: title', 'University Post - Community and Extension Services', 33, 1, '2026-11-02 19:16:47', 1),
(422, 'UPDATE', 'Updated the post titled: title', 'University Post - Community and Extension Services', 33, 1, '2026-11-02 19:17:24', 1),
(423, 'UPDATE', 'Updated the post titled: title', 'University Post - Community and Extension Services', 33, 1, '2026-11-02 19:17:39', 1),
(424, 'CREATE', 'Created a new unit named: unit2', 'Unit', 4, 1, '2026-11-02 19:24:57', 1),
(425, 'UPDATE', 'Updated the unit named: unit2', 'Unit', 4, 1, '2026-11-02 19:26:24', 1),
(426, 'UPDATE', 'Updated the unit named: unit1', 'Unit', 4, 1, '2026-11-02 19:26:30', 1),
(427, 'DELETE', 'Deleted the unit named: naem', 'Unit', 2, 1, '2026-11-02 19:26:35', 1),
(428, 'UPDATE', 'Updated the post titled: title', 'University Post - Community and Extension Services', 33, 1, '2026-11-02 19:27:04', 1),
(429, 'CREATE', 'Created a new program named: BSCS for unit: unit', 'Program', 5, 1, '2026-11-02 20:13:32', 1),
(430, 'UPDATE', 'Updated the program named: good bye for unit: unit', 'Program', 5, 1, '2026-11-02 20:17:28', 1),
(431, 'UPDATE', 'Updated the program named: good bye for unit: unit', 'Program', 5, 1, '2026-11-02 20:21:32', 1),
(432, 'UPDATE', 'Updated the program named: good bye for unit: unit', 'Program', 5, 1, '2026-11-02 20:21:37', 1),
(433, 'CREATE', 'Created unit information named: name for unit: unit', 'Unit Information', 3, 1, '2026-11-02 20:32:59', 1),
(434, 'CREATE', 'Created unit information named: name1 for unit: unit', 'Unit Information', 4, 1, '2026-11-02 20:34:12', 1),
(435, 'CREATE', 'Created a new program named: good bye2 for unit: unit', 'Program', 6, 1, '2026-11-02 20:34:43', 1),
(436, 'UPDATE', 'Updated the program named: good bye2 for unit: unit', 'Program', 6, 1, '2026-11-02 20:34:52', 1),
(437, 'UPDATE', 'Updated unit information named: name1 for unit: unit', 'Unit Information', 4, 1, '2026-11-02 20:36:29', 1),
(438, 'DELETE', 'Deleted unit information named: name', 'Unit Information', 3, 1, '2026-11-02 20:36:50', 1),
(439, 'CREATE', 'Created a new post titled: title for unit: unit', 'Unit Post - Unit News', 3, 1, '2026-11-02 20:54:57', 1),
(440, 'CREATE', 'Created a new post titled: title2 for unit: unit', 'Unit Post - Unit News', 4, 1, '2026-11-02 20:59:11', 1),
(441, 'UPDATE', 'Updated the post titled: title23 for unit: unit', 'Unit Post - Unit News', 4, 1, '2026-11-02 20:59:36', 1),
(442, 'UPDATE', 'Updated the post titled: title23 for unit: unit', 'Unit Post - Unit News', 4, 1, '2026-11-02 21:01:31', 1),
(443, 'UPDATE', 'Updated the post titled: title23 for unit: unit', 'Unit Post - Unit News', 4, 1, '2026-11-02 21:03:44', 1),
(444, 'CREATE', 'Created a new post titled: title for program: good bye in unit: unit', 'Program Post - Program News', 4, 1, '2026-11-02 21:22:45', 1),
(445, 'CREATE', 'Created a new post titled: title2 for program: good bye in unit: unit', 'Program Post - Program News', 5, 1, '2026-11-02 21:23:23', 1),
(446, 'CREATE', 'Created a new post titled: title for program: good bye2 in unit: unit', 'Program Post - Program News', 6, 1, '2026-11-02 21:23:51', 1),
(447, 'UPDATE', 'Updated the post titled: title2 for program: good bye in unit: unit', 'Program Post - Program News', 5, 1, '2026-11-02 21:27:38', 1),
(448, 'ARCHIVE', 'Archived the post titled: title for program: good bye in unit: unit', 'Program Post', 4, 1, '2026-11-02 21:27:47', 1),
(449, 'UPDATE', 'Updated the post titled: title2 for program: good bye in unit: unit', 'Program Post - Program News', 5, 1, '2026-11-02 21:28:25', 1),
(450, 'UPDATE', 'Updated the post titled: title2 for program: good bye in unit: unit', 'Program Post - Program News', 5, 1, '2026-11-02 21:28:49', 1),
(451, 'UPDATE', 'Updated the post titled: title2 for program: good bye in unit: unit', 'Program Post - Program News', 5, 1, '2026-11-02 21:29:19', 1),
(452, 'CREATE', 'Created a new official profile for: hello', 'Executive Official', 9, 1, '2026-11-02 21:56:03', 1),
(453, 'UPDATE', 'Updated the official profile for: hello222', 'Executive Official', 9, 1, '2026-11-02 22:00:58', 1),
(454, 'DELETE', 'Deleted the official named: name', 'Executive Official', 8, 1, '2026-11-02 22:01:14', 1),
(455, 'CREATE', 'Created a new user named: uouoo', 'User', 4, 1, '2026-11-02 22:08:26', 1),
(456, 'UPDATE', 'Updated the user named: uouoo', 'User', 4, 1, '2026-11-02 22:08:45', 1),
(457, 'UPDATE', 'Updated the user named: uouoo', 'User', 4, 1, '2026-11-02 22:08:54', 1),
(458, 'CREATE', 'Created a new regent profile for: name1', 'Board Regent', 5, 1, '2026-11-02 22:10:45', 1),
(459, 'UPDATE', 'Updated the regent profile for: name1', 'Board Regent', 5, 1, '2026-11-02 22:13:51', 1),
(460, 'DELETE', 'Deleted the regent named: name1', 'Board Regent', 5, 1, '2026-11-02 22:13:56', 1),
(461, 'DELETE', 'Deleted the official named: name 1', 'Executive Official', 5, 1, '2026-11-02 22:15:04', 1),
(462, 'UNARCHIVE', 'Unarchived the post titled: title', 'Program Post', 4, 1, '2026-11-02 22:50:29', 1),
(463, 'ARCHIVE', 'Archived the post titled: title', 'University Post', 33, 1, '2026-11-02 22:50:54', 1),
(464, 'UNARCHIVE', 'Unarchived the post titled: title', 'University Post', 33, 1, '2026-11-02 22:51:04', 1),
(465, 'ARCHIVE', 'Archived the post titled: title', 'University Post', 33, 1, '2026-11-02 22:51:15', 1),
(466, 'DELETE', 'Deleted the archived post titled: title', 'University Post', 33, 1, '2026-11-02 22:51:22', 1),
(467, 'ARCHIVE', 'Archived the post titled: title23 for unit: unit', 'Unit Post', 4, 1, '2026-11-02 22:54:17', 1),
(468, 'UPDATE', 'Changed the password for user: mky', 'User', 1, 1, '2026-11-02 23:13:59', 1),
(469, 'CREATE', 'Created about information named: about us', 'About - History', 1, 1, '2026-11-02 23:39:38', 1),
(470, 'UPDATE', 'Updated about information named: about us', 'About - History', 1, 1, '2026-11-02 23:43:05', 1),
(471, 'CREATE', 'Created about information named: about us2', 'About - Opportunities', 2, 1, '2026-11-02 23:43:37', 1),
(472, 'DELETE', 'Deleted about information named: about us', 'About', 1, 1, '2026-11-02 23:43:44', 1),
(473, 'CREATE', 'Created a new campus named: UCC MAIN', 'Campus', 1, 1, '2026-11-03 00:07:21', 1),
(474, 'UPDATE', 'Updated the campus named: UCC MAIN', 'Campus', 1, 1, '2026-11-03 00:10:58', 1),
(475, 'CREATE', 'Created a new campus named: UCC MAIN2', 'Campus', 2, 1, '2026-11-03 00:13:02', 1),
(476, 'DELETE', 'Deleted campus named: UCC MAIN', 'Campus', 1, 1, '2026-11-03 00:13:06', 1),
(477, 'CREATE', 'Created a calendar event titled: title', 'Calendar Event', 1, 1, '2026-11-03 00:40:08', 1),
(478, 'UPDATE', 'Updated the calendar event titled: title', 'Calendar Event', 1, 1, '2026-11-03 00:40:19', 1),
(479, 'DELETE', 'Deleted the calendar event titled: title', 'Calendar Event', 1, 1, '2026-11-03 00:40:27', 1),
(480, 'CREATE', 'Created a calendar event titled: title', 'Calendar Event', 2, 1, '2026-11-03 00:40:46', 1),
(481, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-03 01:15:16', 1),
(482, 'LOGOUT', 'User mky logged out.', 'User', 1, 1, '2026-11-03 01:15:48', 1),
(483, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-03 01:21:21', 1),
(484, 'LOGIN', 'User mky logged in.', 'User', 1, 1, '2026-11-03 02:20:01', 1);

-- --------------------------------------------------------

--
-- Table structure for table `calendar`
--

CREATE TABLE `calendar` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(150) NOT NULL,
  `description` longtext NOT NULL,
  `featured_image` varchar(255) DEFAULT NULL,
  `views` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` enum('draft','published') NOT NULL DEFAULT 'draft',
  `author_id` int(10) UNSIGNED NOT NULL,
  `editor_id` int(10) UNSIGNED DEFAULT NULL,
  `published_at` datetime NOT NULL,
  `expires_at` datetime NOT NULL,
  `starts_at` datetime DEFAULT NULL,
  `ends_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `calendar`
--

INSERT INTO `calendar` (`id`, `title`, `description`, `featured_image`, `views`, `status`, `author_id`, `editor_id`, `published_at`, `expires_at`, `starts_at`, `ends_at`, `created_at`, `updated_at`, `active`) VALUES
(1, 'title', 'descriptionddd', 'https://res.cloudinary.com/mlphpwrz/image/upload/v1793540571/Wikipedia-logo-v2-webp.webp', 0, 'published', 1, 1, '2026-11-03 00:00:00', '2026-11-04 00:00:00', NULL, NULL, '2026-11-03 00:40:08', '2026-11-03 00:40:27', 0),
(2, 'title', 'description', 'https://res.cloudinary.com/mlphpwrz/image/upload/v1793540571/Wikipedia-logo-v2-webp.webp', 0, 'draft', 1, NULL, '2026-11-03 00:00:00', '2026-11-05 00:00:00', NULL, NULL, '2026-11-03 00:40:46', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `campuses`
--

CREATE TABLE `campuses` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `address` varchar(255) NOT NULL,
  `email` varchar(200) DEFAULT NULL,
  `contacts` text DEFAULT NULL,
  `google_maps_url` varchar(2048) NOT NULL,
  `featured_image` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `author_id` int(10) UNSIGNED NOT NULL,
  `editor_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `campuses`
--

INSERT INTO `campuses` (`id`, `name`, `address`, `email`, `contacts`, `google_maps_url`, `featured_image`, `status`, `author_id`, `editor_id`, `created_at`, `updated_at`, `active`) VALUES
(1, 'UCC MAIN', 'dito', NULL, NULL, 'https://www.youtube.com/watch?v=DCPbVr6esYks', 'https://res.cloudinary.com/mlphpwrz/image/upload/v1793540571/Wikipedia-logo-v2-webp.webp', 'active', 1, 1, '2026-11-03 00:07:21', '2026-11-03 00:13:06', 0),
(2, 'UCC MAIN2', 'adfa', NULL, NULL, 'http://localhost/phpmyadmin/index.php?route=/table/structure&db=ucc_cms&table=campuses', NULL, 'active', 1, NULL, '2026-11-03 00:13:02', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(70) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `entity_type` varchar(50) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `entity_type`, `active`) VALUES
(1, 'University News', 'university-news', 'university post', 1),
(2, 'Student Life', 'student-life', 'univeristy post', 1),
(3, 'Community and Extension Services', 'community-and-extension-services', 'university post', 1),
(4, 'Admission', 'admission', 'university post', 1),
(5, 'Alumni', 'alumni', 'university post', 1),
(6, 'Careers', 'careers', 'university post', 1);

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `email` varchar(200) NOT NULL,
  `phone_number` varchar(30) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `author_id` int(10) UNSIGNED NOT NULL,
  `editor_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `phone_number`, `status`, `author_id`, `editor_id`, `created_at`, `updated_at`, `active`) VALUES
(1, 'kapit bahay', 'dorenmarkjerald@gmail.com', '231414141', 'active', 1, NULL, '2026-11-02 16:17:21', NULL, 1),
(2, 'kapit bahay 2', 'dorenmarkjerald@gmail.com', '2344342', 'inactive', 1, NULL, '2026-11-02 16:18:35', NULL, 1),
(3, 'dkasd', 'dorenmarkjeralde@gmail.com', 'fdaad23', 'active', 1, NULL, '2026-11-02 16:19:57', NULL, 1),
(4, 'dfdfdfdf', 'dorenmarkjeralde@gmail.com', '2222222', 'active', 1, NULL, '2026-11-02 16:20:07', NULL, 1),
(5, 'dddddd', 'dorenmarkjeralde@gmail.com', '34324243232', 'active', 1, NULL, '2026-11-02 16:20:18', NULL, 1),
(6, 'dfdfdfdfd', 'dorenmarkjeralde@gmail.com', '232243242', 'active', 1, NULL, '2026-11-02 16:20:35', NULL, 1),
(7, 'dfdfdsdfs', 'dorenmarkjeralde@gmail.com', '131231313131313', 'active', 1, NULL, '2026-11-02 16:21:31', NULL, 1),
(8, 'dfdsdsfsdf', 'dorenmarkjeralde@gmail.com', '123424242432', 'active', 1, NULL, '2026-11-02 16:21:50', NULL, 1),
(9, 'dfdfdsfs', 'dorenmarkjeralde@gmail.com', '23424243243', 'inactive', 1, NULL, '2026-11-02 16:22:01', NULL, 1),
(10, 'fsfsfsdfsdfs', 'dorenmarkjeralde@gmail.com', '242424242424', 'active', 1, 1, '2026-11-02 16:22:20', '2026-11-02 16:32:22', 0),
(11, 'hello world', 'dorenmarkjeralde@gmail.com', '2342424243', 'active', 1, 1, '2026-11-02 16:24:41', '2026-11-02 16:30:22', 1),
(12, 'name', 'dorenmarkjerald@gmail.com', '204242', 'active', 1, NULL, '2026-11-02 17:33:05', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `eservices`
--

CREATE TABLE `eservices` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` longtext NOT NULL,
  `url` varchar(2048) NOT NULL,
  `featured_image` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `author_id` int(10) UNSIGNED NOT NULL,
  `editor_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `eservices`
--

INSERT INTO `eservices` (`id`, `name`, `description`, `url`, `featured_image`, `status`, `author_id`, `editor_id`, `created_at`, `updated_at`, `active`) VALUES
(1, 'aims', 'aims for goo', 'https://www.youtube.com/watch?v=jxIFe5yZhMA', NULL, 'active', 1, NULL, '2026-11-02 18:17:11', NULL, 1),
(2, 'aims-', 'good', 'https://www.youtube.com/watch?v=jxIFe5yZhMA', 'https://res.cloudinary.com/mlphpwrz/image/upload/v1793540571/Wikipedia-logo-v2-webp.webp', 'active', 1, NULL, '2026-11-02 18:20:06', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `images`
--

CREATE TABLE `images` (
  `id` int(10) UNSIGNED NOT NULL,
  `entity_type` varchar(50) NOT NULL,
  `entity_id` int(10) UNSIGNED NOT NULL,
  `stored_filename` varchar(255) NOT NULL,
  `original_filename` varchar(255) NOT NULL,
  `position` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `officials`
--

CREATE TABLE `officials` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `position` varchar(150) NOT NULL,
  `biography` longtext DEFAULT NULL,
  `featured_image` varchar(255) DEFAULT NULL,
  `order_number` int(10) UNSIGNED NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `author_id` int(10) UNSIGNED NOT NULL,
  `editor_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `officials`
--

INSERT INTO `officials` (`id`, `name`, `position`, `biography`, `featured_image`, `order_number`, `status`, `author_id`, `editor_id`, `created_at`, `updated_at`, `active`) VALUES
(1, 'hello', 'world', 'hello world', '596446bb19454bcc16b880df20db9328.webp', 1, 'inactive', 1, 1, '2026-10-30 11:49:00', '2026-10-30 14:00:06', 0),
(2, 'name', 'position', 'bio', '50ddb69117cb590ae6525018f7d3fd3f.webp', 0, 'active', 1, 1, '2026-10-30 14:24:53', '2026-10-30 14:40:33', 0),
(3, 'name 2', 'position 2', 'bio 2', NULL, 2, 'active', 1, 1, '2026-10-30 14:31:22', '2026-11-02 22:15:04', 1),
(4, 'name 3', 'position 3', 'bio 3', NULL, 0, 'active', 1, 1, '2026-10-30 14:31:38', '2026-10-30 14:40:18', 0),
(5, 'name 1', 'name 1', 'bio 1', '786c7fcb7622ac00f99e94462c8fc8c7.webp', 0, 'inactive', 1, 1, '2026-10-30 14:40:54', '2026-11-02 22:15:04', 0),
(6, 'name 3', 'position 3', 'bio 3', NULL, 0, 'inactive', 1, 1, '2026-10-30 14:41:21', '2026-10-30 14:55:22', 0),
(7, 'name 4', 'name 4', 'bio 4', '9fc51e2275cb3a609c060f0a8a4e3bce.webp', 1, 'active', 1, 1, '2026-10-30 15:13:54', '2026-11-02 22:00:58', 1),
(8, 'name', 'position', 'bio', '90f18c48748036d951b50869c8e0ccc1.webp', 0, 'inactive', 1, 1, '2026-10-30 16:25:27', '2026-11-02 22:01:14', 0),
(9, 'hello222', 'position', 'bio', 'https://res.cloudinary.com/mlphpwrz/image/upload/v1793540571/Wikipedia-logo-v2-webp.webp', 3, 'active', 1, 1, '2026-11-02 21:56:03', '2026-11-02 22:15:04', 1);

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `slug` varchar(250) NOT NULL,
  `excerpt` text NOT NULL,
  `content` longtext NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `status` enum('draft','published') NOT NULL DEFAULT 'draft',
  `author_id` int(10) UNSIGNED NOT NULL,
  `editor_id` int(10) UNSIGNED DEFAULT NULL,
  `published_at` datetime NOT NULL,
  `expires_at` datetime NOT NULL,
  `archived_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `post_views`
--

CREATE TABLE `post_views` (
  `post_id` int(10) UNSIGNED NOT NULL,
  `visitor_id` char(32) NOT NULL,
  `viewed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `programs`
--

CREATE TABLE `programs` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `vision` longtext NOT NULL,
  `mission` longtext NOT NULL,
  `unit_id` int(10) UNSIGNED NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `author_id` int(10) UNSIGNED NOT NULL,
  `editor_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `programs`
--

INSERT INTO `programs` (`id`, `name`, `vision`, `mission`, `unit_id`, `status`, `author_id`, `editor_id`, `created_at`, `updated_at`, `active`) VALUES
(1, 'name', 'vision', 'mission', 2, 'active', 1, 1, '2026-10-30 21:27:32', '2026-10-30 21:29:21', 0),
(2, 'name', 'vision', 'mission', 2, 'inactive', 1, 1, '2026-10-30 21:29:40', '2026-10-30 21:29:48', 1),
(3, 'name', 'vision', 'mission', 2, 'active', 1, NULL, '2026-10-30 21:46:06', NULL, 1),
(4, 'program 1', 'program 1', 'program 1', 2, 'active', 1, NULL, '2026-10-30 22:26:12', NULL, 1),
(5, 'good bye', 'not hello world', 'hello world', 3, 'active', 1, 1, '2026-11-02 20:13:32', '2026-11-02 20:21:37', 1),
(6, 'good bye2', 'vision', 'mission', 3, 'active', 1, 1, '2026-11-02 20:34:43', '2026-11-02 20:34:52', 1);

-- --------------------------------------------------------

--
-- Table structure for table `program_posts`
--

CREATE TABLE `program_posts` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(150) NOT NULL,
  `excerpt` text NOT NULL,
  `content` longtext NOT NULL,
  `featured_image` varchar(255) DEFAULT NULL,
  `program_id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `views` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` enum('draft','published') NOT NULL DEFAULT 'draft',
  `author_id` int(10) UNSIGNED NOT NULL,
  `editor_id` int(10) UNSIGNED DEFAULT NULL,
  `published_at` datetime NOT NULL,
  `expires_at` datetime NOT NULL,
  `archived_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `program_posts`
--

INSERT INTO `program_posts` (`id`, `title`, `excerpt`, `content`, `featured_image`, `program_id`, `category_id`, `views`, `status`, `author_id`, `editor_id`, `published_at`, `expires_at`, `archived_at`, `created_at`, `updated_at`, `active`) VALUES
(1, 'title', 'excerpt', 'content', '79a731352c762ac50d8da290bcd946f8.webp', 2, 8, 0, 'published', 1, 1, '2026-10-30 00:00:00', '2026-10-31 00:00:00', NULL, '2026-10-30 22:22:58', '2026-10-30 22:25:08', 0),
(2, 'title', 'excerpt', 'content', '4a6dbfda39ce2fe6e54c43c1b8940699.webp', 2, 8, 0, 'published', 1, 1, '2026-10-30 00:00:00', '2026-10-30 00:00:00', '2026-10-30 23:00:13', '2026-10-30 22:25:43', '2026-10-30 23:08:07', 0),
(3, 'title', 'excerpt', 'content', 'dd42d6d0a7a5a9ea7c19817b01aedaf6.webp', 4, 8, 0, 'draft', 1, 1, '2026-10-31 00:00:00', '2026-11-01 00:00:00', '2026-10-30 23:09:15', '2026-10-30 22:26:52', '2026-10-30 23:09:15', 1),
(4, 'title', 'excerpt', 'contetn', 'https://res.cloudinary.com/mlphpwrz/image/upload/v1793540571/Wikipedia-logo-v2-webp.webp', 5, 8, 0, 'draft', 1, 1, '2026-11-03 00:00:00', '2026-11-05 00:00:00', NULL, '2026-11-02 21:22:45', '2026-11-02 22:50:29', 1),
(5, 'title2', 'excerpt contente', 'contente', 'https://res.cloudinary.com/mlphpwrz/image/upload/v1793540571/Wikipedia-logo-v2-webp.webp', 5, 8, 0, 'draft', 1, 1, '2026-11-04 00:00:00', '2026-11-05 00:00:00', NULL, '2026-11-02 21:23:23', '2026-11-02 21:29:19', 1),
(6, 'title', 'excerpt', 'contetn', 'https://res.cloudinary.com/mlphpwrz/image/upload/v1793540571/Wikipedia-logo-v2-webp.webp', 6, 8, 0, 'published', 1, NULL, '2026-11-03 00:00:00', '2026-11-03 00:00:00', NULL, '2026-11-02 21:23:51', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `program_post_views`
--

CREATE TABLE `program_post_views` (
  `post_id` int(10) UNSIGNED NOT NULL,
  `visitor_id` char(32) NOT NULL,
  `viewed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `regents`
--

CREATE TABLE `regents` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `position` varchar(150) NOT NULL,
  `biography` longtext DEFAULT NULL,
  `featured_image` varchar(255) DEFAULT NULL,
  `order_number` int(10) UNSIGNED NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `author_id` int(10) UNSIGNED NOT NULL,
  `editor_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `regents`
--

INSERT INTO `regents` (`id`, `name`, `position`, `biography`, `featured_image`, `order_number`, `status`, `author_id`, `editor_id`, `created_at`, `updated_at`, `active`) VALUES
(1, 'name 1', 'position 1', 'bio 1', '95531a2e0fec9bde58c61b3babd44fd8.webp', 0, 'active', 1, 1, '2026-10-30 15:17:32', '2026-10-30 15:30:11', 0),
(2, 'name 2', 'position 2', 'bio 2', '9fe476fb6706996d604997c508809e9f.webp', 0, 'active', 1, 1, '2026-10-30 15:18:02', '2026-10-30 15:29:55', 0),
(3, 'name 3', 'position 3', 'bio 3', NULL, 1, 'active', 1, 1, '2026-10-30 15:20:09', '2026-11-02 22:13:56', 1),
(4, 'name', 'positon', 'bio', 'e69fe8baf38867f80a1a1ee4a1196348.webp', 2, 'active', 1, 1, '2026-10-30 16:26:00', '2026-11-02 22:13:56', 1),
(5, 'name1', 'positioin', 'bio', 'https://res.cloudinary.com/mlphpwrz/image/upload/v1793540571/Wikipedia-logo-v2-webp.webp', 0, 'inactive', 1, 1, '2026-11-02 22:10:45', '2026-11-02 22:13:56', 0);

-- --------------------------------------------------------

--
-- Table structure for table `site_settings`
--

CREATE TABLE `site_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `value` text DEFAULT NULL,
  `group` varchar(50) NOT NULL DEFAULT 'general',
  `value_type` enum('string','integer','boolean') NOT NULL DEFAULT 'string',
  `updated_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `site_settings`
--

INSERT INTO `site_settings` (`id`, `name`, `value`, `group`, `value_type`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'public_title', 'University of Caloocan City', 'general', 'string', NULL, '2026-11-18 07:58:10', NULL),
(2, 'admin_title', 'Content Management System', 'general', 'string', NULL, '2026-11-18 07:58:10', NULL),
(3, 'site_description', 'Webisite of Univeristy of Caloocan City', 'general', 'string', NULL, '2026-11-18 07:58:10', NULL),
(4, 'site_logo', NULL, 'general', 'string', NULL, '2026-11-18 07:58:10', NULL),
(5, 'site_favicon', NULL, 'general', 'string', NULL, '2026-11-18 07:58:10', NULL),
(6, 'contact_email', NULL, 'contact', 'string', NULL, '2026-11-18 07:58:10', NULL),
(7, 'contact_phone', NULL, 'contact', 'string', NULL, '2026-11-18 07:58:10', NULL),
(8, 'contact_address', NULL, 'contact', 'string', NULL, '2026-11-18 07:58:10', NULL),
(9, 'facebook_url', NULL, 'social', 'string', NULL, '2026-11-18 07:58:10', NULL),
(10, 'default_theme', 'classic', 'appearance', 'string', NULL, '2026-11-18 07:58:10', NULL),
(11, 'default_color_scheme', 'system', 'appearance', 'string', NULL, '2026-11-18 07:58:10', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `themes`
--

CREATE TABLE `themes` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(50) NOT NULL,
  `filename` varchar(100) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `units`
--

CREATE TABLE `units` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `dean` varchar(150) NOT NULL,
  `dean_image` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `author_id` int(10) UNSIGNED NOT NULL,
  `editor_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `units`
--

INSERT INTO `units` (`id`, `name`, `logo`, `dean`, `dean_image`, `status`, `author_id`, `editor_id`, `created_at`, `updated_at`, `active`) VALUES
(1, 'unit 1', NULL, 'dean 1', '2a14bf4f79ba4540d8db018bf570203c.png', 'active', 1, 1, '2026-10-30 16:24:47', '2026-10-30 16:42:49', 0),
(2, 'naem', 'a6b4cc072bce3ad2991b5902a4021869.png', 'name', 'd04ff1e582c36e81ddacfc90752d7dc9.webp', 'inactive', 1, 1, '2026-10-30 16:33:35', '2026-11-02 19:26:35', 0),
(3, 'unit', NULL, 'dean', NULL, 'inactive', 1, NULL, '2026-10-30 18:07:46', NULL, 1),
(4, 'unit1', 'https://res.cloudinary.com/mlphpwrz/image/upload/v1793540571/Wikipedia-logo-v2-webp.webp', 'ddd', 'https://res.cloudinary.com/mlphpwrz/image/upload/v1793540571/Wikipedia-logo-v2-webp.webp', 'active', 1, 1, '2026-11-02 19:24:57', '2026-11-02 19:26:30', 1);

-- --------------------------------------------------------

--
-- Table structure for table `unit_info`
--

CREATE TABLE `unit_info` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` longtext NOT NULL,
  `unit_id` int(10) UNSIGNED NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `author_id` int(10) UNSIGNED NOT NULL,
  `editor_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `unit_info`
--

INSERT INTO `unit_info` (`id`, `name`, `description`, `unit_id`, `status`, `author_id`, `editor_id`, `created_at`, `updated_at`, `active`) VALUES
(1, 'info', 'desc', 2, 'inactive', 1, 1, '2026-10-30 17:46:31', '2026-10-30 18:20:49', 0),
(2, 'name', 'desc', 2, 'active', 1, NULL, '2026-10-30 18:21:04', NULL, 1),
(3, 'name', 'discription', 3, 'active', 1, 1, '2026-11-02 20:32:59', '2026-11-02 20:36:50', 0),
(4, 'name1', 'description 2', 3, 'active', 1, 1, '2026-11-02 20:34:12', '2026-11-02 20:36:29', 1);

-- --------------------------------------------------------

--
-- Table structure for table `unit_posts`
--

CREATE TABLE `unit_posts` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(150) NOT NULL,
  `excerpt` text NOT NULL,
  `content` longtext NOT NULL,
  `featured_image` varchar(255) DEFAULT NULL,
  `unit_id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `views` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` enum('draft','published') NOT NULL DEFAULT 'draft',
  `author_id` int(10) UNSIGNED NOT NULL,
  `editor_id` int(10) UNSIGNED DEFAULT NULL,
  `published_at` datetime NOT NULL,
  `expires_at` datetime NOT NULL,
  `archived_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `unit_posts`
--

INSERT INTO `unit_posts` (`id`, `title`, `excerpt`, `content`, `featured_image`, `unit_id`, `category_id`, `views`, `status`, `author_id`, `editor_id`, `published_at`, `expires_at`, `archived_at`, `created_at`, `updated_at`, `active`) VALUES
(1, 'title', 'excerpt', 'content', NULL, 2, 7, 0, 'published', 1, 1, '2026-10-29 00:00:00', '2026-10-29 00:00:00', NULL, '2026-10-30 21:55:54', '2026-10-30 22:09:18', 0),
(2, 'title', 'excrpt', 'content', NULL, 2, 7, 0, 'draft', 1, 1, '2026-10-31 00:00:00', '2026-10-31 00:00:00', NULL, '2026-10-30 22:09:51', '2026-10-30 23:08:03', 1),
(3, 'title', 'excerpt', 'content', 'https://res.cloudinary.com/mlphpwrz/image/upload/v1793540571/Wikipedia-logo-v2-webp.webp', 3, 7, 0, 'published', 1, NULL, '2026-11-03 00:00:00', '2026-11-03 00:00:00', NULL, '2026-11-02 20:54:57', NULL, 1),
(4, 'title23', 'excerpt', 'content', NULL, 3, 7, 0, 'draft', 1, 1, '2026-11-10 00:00:00', '2026-11-10 00:00:00', '2026-11-02 22:54:17', '2026-11-02 20:59:11', '2026-11-02 22:54:17', 1);

-- --------------------------------------------------------

--
-- Table structure for table `unit_post_views`
--

CREATE TABLE `unit_post_views` (
  `post_id` int(10) UNSIGNED NOT NULL,
  `visitor_id` char(32) NOT NULL,
  `viewed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(200) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('superadmin','admin') NOT NULL,
  `last_logged_in` timestamp NULL DEFAULT NULL,
  `session_version` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `role`, `last_logged_in`, `session_version`, `created_at`, `active`) VALUES
(1, 'mky', 'doren.markjerald.bscs2024@gmail.com', '$2y$12$ZMRo6aBXXlbQXh1BfRE9iOhGWfaMR3aOJA.ixu2syHdjMPgcYnSN2', 'superadmin', '2026-12-03 00:27:49', 0, '2026-10-22 01:27:40', 1),
(3, 'uouo', 'uouo@gmail.com', '$2y$12$AGKAAoj5g1ytaggh6r5DAeX/2RGIRfiJQW9Ubl.a/xmxTvbIJgKG6', 'admin', NULL, 1, '2026-11-02 14:11:03', 1),
(4, 'uouoo', 'dorenmarkjeralde@gmail.com', '$2y$12$E/ee64pqRsiCpXp9whtqmuR/jiFY1j4SCc34ILzqNpJ4Bo8P3iGIq', 'superadmin', '2026-11-30 21:56:50', 5, '2026-11-02 22:08:26', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about`
--
ALTER TABLE `about`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_about_category` (`category_id`),
  ADD KEY `fk_about_author` (`author_id`),
  ADD KEY `fk_about_editor` (`editor_id`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_audit_logs_actor_id` (`actor_id`);

--
-- Indexes for table `audit_trail`
--
ALTER TABLE `audit_trail`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_audit_logs_user` (`user_id`);

--
-- Indexes for table `calendar`
--
ALTER TABLE `calendar`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_calendar_author` (`author_id`),
  ADD KEY `fk_calendar_editor` (`editor_id`);

--
-- Indexes for table `campuses`
--
ALTER TABLE `campuses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_campuses_author` (`author_id`),
  ADD KEY `fk_campuses_editor` (`editor_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_categories_type_slug` (`entity_type`,`slug`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_contacts_author` (`author_id`),
  ADD KEY `fk_contacts_editor` (`editor_id`);

--
-- Indexes for table `eservices`
--
ALTER TABLE `eservices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_eservices_author` (`author_id`),
  ADD KEY `fk_eservices_editor` (`editor_id`);

--
-- Indexes for table `images`
--
ALTER TABLE `images`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_images_stored_filename` (`stored_filename`),
  ADD KEY `idx_images_order` (`entity_type`,`entity_id`,`position`);

--
-- Indexes for table `officials`
--
ALTER TABLE `officials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_officials_author` (`author_id`),
  ADD KEY `fk_officials_editor` (`editor_id`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_posts_title` (`title`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `author_id` (`author_id`),
  ADD KEY `editor_id` (`editor_id`);

--
-- Indexes for table `post_views`
--
ALTER TABLE `post_views`
  ADD PRIMARY KEY (`post_id`,`visitor_id`);

--
-- Indexes for table `programs`
--
ALTER TABLE `programs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_programs_unit` (`unit_id`),
  ADD KEY `fk_programs_author` (`author_id`),
  ADD KEY `fk_programs_editor` (`editor_id`);

--
-- Indexes for table `program_posts`
--
ALTER TABLE `program_posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_program_posts_program` (`program_id`),
  ADD KEY `fk_program_posts_category` (`category_id`),
  ADD KEY `fk_program_posts_author` (`author_id`),
  ADD KEY `fk_program_posts_editor` (`editor_id`);

--
-- Indexes for table `program_post_views`
--
ALTER TABLE `program_post_views`
  ADD PRIMARY KEY (`post_id`,`visitor_id`);

--
-- Indexes for table `regents`
--
ALTER TABLE `regents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_regents_author` (`author_id`),
  ADD KEY `fk_regents_editor` (`editor_id`);

--
-- Indexes for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_name` (`name`),
  ADD KEY `idx_group` (`group`),
  ADD KEY `fk_settings_updated_by` (`updated_by`);

--
-- Indexes for table `themes`
--
ALTER TABLE `themes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_themes_name` (`name`);

--
-- Indexes for table `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_units_author` (`author_id`),
  ADD KEY `fk_units_editor` (`editor_id`);

--
-- Indexes for table `unit_info`
--
ALTER TABLE `unit_info`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_unit_info_unit` (`unit_id`),
  ADD KEY `fk_unit_info_author` (`author_id`),
  ADD KEY `fk_unit_info_editor` (`editor_id`);

--
-- Indexes for table `unit_posts`
--
ALTER TABLE `unit_posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_unit_posts_unit` (`unit_id`),
  ADD KEY `fk_unit_posts_category` (`category_id`),
  ADD KEY `fk_unit_posts_author` (`author_id`),
  ADD KEY `fk_unit_posts_editor` (`editor_id`);

--
-- Indexes for table `unit_post_views`
--
ALTER TABLE `unit_post_views`
  ADD PRIMARY KEY (`post_id`,`visitor_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_users_username` (`username`),
  ADD UNIQUE KEY `uq_users_email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about`
--
ALTER TABLE `about`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;

--
-- AUTO_INCREMENT for table `audit_trail`
--
ALTER TABLE `audit_trail`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=485;

--
-- AUTO_INCREMENT for table `calendar`
--
ALTER TABLE `calendar`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `campuses`
--
ALTER TABLE `campuses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `eservices`
--
ALTER TABLE `eservices`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `images`
--
ALTER TABLE `images`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `officials`
--
ALTER TABLE `officials`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `programs`
--
ALTER TABLE `programs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `program_posts`
--
ALTER TABLE `program_posts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `regents`
--
ALTER TABLE `regents`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `site_settings`
--
ALTER TABLE `site_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `themes`
--
ALTER TABLE `themes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `units`
--
ALTER TABLE `units`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `unit_info`
--
ALTER TABLE `unit_info`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `unit_posts`
--
ALTER TABLE `unit_posts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `about`
--
ALTER TABLE `about`
  ADD CONSTRAINT `fk_about_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_about_editor` FOREIGN KEY (`editor_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `fk_audit_logs_actor_id` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `audit_trail`
--
ALTER TABLE `audit_trail`
  ADD CONSTRAINT `fk_audit_logs_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `calendar`
--
ALTER TABLE `calendar`
  ADD CONSTRAINT `fk_calendar_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_calendar_editor` FOREIGN KEY (`editor_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `campuses`
--
ALTER TABLE `campuses`
  ADD CONSTRAINT `fk_campuses_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_campuses_editor` FOREIGN KEY (`editor_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `contacts`
--
ALTER TABLE `contacts`
  ADD CONSTRAINT `fk_contacts_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_contacts_editor` FOREIGN KEY (`editor_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `eservices`
--
ALTER TABLE `eservices`
  ADD CONSTRAINT `fk_eservices_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_eservices_editor` FOREIGN KEY (`editor_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `officials`
--
ALTER TABLE `officials`
  ADD CONSTRAINT `fk_officials_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_officials_editor` FOREIGN KEY (`editor_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `posts_ibfk_2` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `posts_ibfk_3` FOREIGN KEY (`editor_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `programs`
--
ALTER TABLE `programs`
  ADD CONSTRAINT `fk_programs_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_programs_editor` FOREIGN KEY (`editor_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_programs_unit` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`);

--
-- Constraints for table `program_posts`
--
ALTER TABLE `program_posts`
  ADD CONSTRAINT `fk_program_posts_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_program_posts_editor` FOREIGN KEY (`editor_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_program_posts_program` FOREIGN KEY (`program_id`) REFERENCES `programs` (`id`);

--
-- Constraints for table `program_post_views`
--
ALTER TABLE `program_post_views`
  ADD CONSTRAINT `fk_program_post_views_post` FOREIGN KEY (`post_id`) REFERENCES `program_posts` (`id`);

--
-- Constraints for table `regents`
--
ALTER TABLE `regents`
  ADD CONSTRAINT `fk_regents_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_regents_editor` FOREIGN KEY (`editor_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD CONSTRAINT `fk_settings_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `units`
--
ALTER TABLE `units`
  ADD CONSTRAINT `fk_units_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_units_editor` FOREIGN KEY (`editor_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `unit_info`
--
ALTER TABLE `unit_info`
  ADD CONSTRAINT `fk_unit_info_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_unit_info_editor` FOREIGN KEY (`editor_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_unit_info_unit` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`);

--
-- Constraints for table `unit_posts`
--
ALTER TABLE `unit_posts`
  ADD CONSTRAINT `fk_unit_posts_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_unit_posts_editor` FOREIGN KEY (`editor_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_unit_posts_unit` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`);

--
-- Constraints for table `unit_post_views`
--
ALTER TABLE `unit_post_views`
  ADD CONSTRAINT `fk_unit_post_views_post` FOREIGN KEY (`post_id`) REFERENCES `unit_posts` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
