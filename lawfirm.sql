-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307:3307
-- Generation Time: Oct 25, 2025 at 09:52 AM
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
-- Database: `lawfirm`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_messages`
--

CREATE TABLE `admin_messages` (
  `id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `recipient_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image_path` varchar(500) DEFAULT NULL,
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attorney_cases`
--

CREATE TABLE `attorney_cases` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `attorney_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `client_id` int(11) DEFAULT NULL,
  `case_type` varchar(100) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Active',
  `next_hearing` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attorney_documents`
--

CREATE TABLE `attorney_documents` (
  `id` int(11) NOT NULL,
  `file_size` bigint(20) DEFAULT NULL,
  `file_type` varchar(50) DEFAULT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `category` varchar(100) NOT NULL,
  `uploaded_by` int(11) NOT NULL,
  `upload_date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attorney_documents`
--

INSERT INTO `attorney_documents` (`id`, `file_size`, `file_type`, `file_name`, `file_path`, `category`, `uploaded_by`, `upload_date`) VALUES
(53, NULL, NULL, 'jose-rizal-in-dapitan-21-638.png', 'uploads/attorney/1761336866_0_jose-rizal-in-dapitan-21-638.png', 'Case Files', 1, '2025-10-24 13:14:26'),
(54, NULL, NULL, 'jose-rizal-in-dapitan-21-638.png', 'uploads/attorney/1761339351_0_jose-rizal-in-dapitan-21-638.png', 'Case Files', 1, '2025-10-24 13:55:51'),
(55, NULL, NULL, 'Screenshot 2023-05-04 173434.png', 'uploads/attorney/1761340503_0_Screenshot 2023-05-04 173434.png', 'Case Files', 1, '2025-10-24 14:15:03'),
(56, NULL, NULL, 'jose-rizal-in-dapitan-21-638.png', 'uploads/attorney/1761340596_0_jose-rizal-in-dapitan-21-638.png', 'Case Files', 1, '2025-10-24 14:16:36'),
(57, NULL, NULL, 'Screenshot 2023-05-04 173434.png', 'uploads/attorney/1761340786_0_Screenshot 2023-05-04 173434.png', 'Case Files', 1, '2025-10-24 14:19:46'),
(58, NULL, NULL, 'jose-rizal-in-dapitan-21-638.png', 'uploads/attorney/1761340851_0_jose-rizal-in-dapitan-21-638.png', 'Court Documents', 1, '2025-10-24 14:20:51'),
(60, NULL, NULL, 'jose-rizal-in-dapitan-21-638.png', 'uploads/attorney/1761340925_0_jose-rizal-in-dapitan-21-638.png', 'Case Files', 1, '2025-10-24 14:22:05'),
(61, NULL, NULL, 'A1977507-F0FE-4ED5-AC86-8A09F9117323 20230309151828.jpeg', 'uploads/attorney/1761340951_0_A1977507-F0FE-4ED5-AC86-8A09F9117323 20230309151828.jpeg', 'Case Files', 1, '2025-10-24 14:22:31'),
(62, NULL, NULL, 'jose-rizal-in-dapitan-21-638.png', 'uploads/attorney/1761341019_0_jose-rizal-in-dapitan-21-638.png', 'Case Files', 1, '2025-10-24 14:23:39'),
(63, NULL, NULL, 'jose-rizal-in-dapitan-21-638.png', 'uploads/attorney/1761341140_0_jose-rizal-in-dapitan-21-638.png', 'Case Files', 1, '2025-10-24 14:25:40'),
(64, NULL, NULL, 'Screenshot 2023-03-28 141841.png', 'uploads/attorney/1761341239_0_Screenshot 2023-03-28 141841.png', 'Case Files', 1, '2025-10-24 14:27:19'),
(65, NULL, NULL, 'jose-rizal-in-dapitan-21-638.png', 'uploads/attorney/1761341328_0_jose-rizal-in-dapitan-21-638.png', 'Court Documents', 1, '2025-10-24 14:28:48'),
(66, NULL, NULL, 'jose-rizal-in-dapitan-21-638.png', 'uploads/attorney/1761341409_0_jose-rizal-in-dapitan-21-638.png', 'Case Files', 1, '2025-10-24 14:30:09'),
(67, NULL, NULL, 'Screenshot 2023-05-04 173434.png', 'uploads/attorney/1761341455_0_Screenshot 2023-05-04 173434.png', 'Case Files', 1, '2025-10-24 14:30:55'),
(68, NULL, NULL, 'Screenshot 2023-03-28 141841.png', 'uploads/attorney/1761341471_0_Screenshot 2023-03-28 141841.png', 'Case Files', 1, '2025-10-24 14:31:11'),
(69, NULL, NULL, 'Screenshot 2023-03-28 141841.png', 'uploads/attorney/1761341646_0_Screenshot 2023-03-28 141841.png', 'Case Files', 1, '2025-10-24 14:34:06'),
(70, NULL, NULL, 'Screenshot 2023-03-28 141841.png', 'uploads/attorney/1761341673_0_Screenshot 2023-03-28 141841.png', 'Case Files', 1, '2025-10-24 14:34:33'),
(71, NULL, NULL, 'jose-rizal-in-dapitan-21-638.png', 'uploads/attorney/1761342058_0_jose-rizal-in-dapitan-21-638.png', 'Case Files', 1, '2025-10-24 14:40:58'),
(72, NULL, NULL, 'jose-rizal-in-dapitan-21-638.png', 'uploads/attorney/1761342286_0_jose-rizal-in-dapitan-21-638.png', 'Case Files', 1, '2025-10-24 14:44:46');

-- --------------------------------------------------------

--
-- Table structure for table `attorney_document_activity`
--

CREATE TABLE `attorney_document_activity` (
  `id` int(11) NOT NULL,
  `document_id` int(11) NOT NULL,
  `action` varchar(50) NOT NULL,
  `user_id` int(11) NOT NULL,
  `case_id` int(11) DEFAULT NULL,
  `file_name` varchar(255) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `user_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attorney_document_activity`
--

INSERT INTO `attorney_document_activity` (`id`, `document_id`, `action`, `user_id`, `case_id`, `file_name`, `timestamp`, `user_name`) VALUES
(13, 59, 'Deleted', 1, NULL, '344298048_1205210893529889_6331038226398881147_n.png', '2025-10-24 21:23:27', 'Opiña, Leif Laiglon Abriz');

-- --------------------------------------------------------

--
-- Table structure for table `attorney_messages`
--

CREATE TABLE `attorney_messages` (
  `id` int(11) NOT NULL,
  `attorney_id` int(11) NOT NULL,
  `recipient_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `sent_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `audit_trail`
--

CREATE TABLE `audit_trail` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `user_name` varchar(100) NOT NULL,
  `user_type` enum('admin','attorney','client','employee') NOT NULL,
  `action` varchar(255) NOT NULL,
  `module` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `status` enum('success','failed','warning','info') DEFAULT 'success',
  `priority` enum('low','medium','high','critical') DEFAULT 'low',
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `additional_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`additional_data`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_trail`
--

INSERT INTO `audit_trail` (`id`, `user_id`, `user_name`, `user_type`, `action`, `module`, `description`, `ip_address`, `user_agent`, `status`, `priority`, `timestamp`, `additional_data`) VALUES
(6486, 33, 'Miranda, Client to', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:47:12', NULL),
(6487, 33, 'Miranda, Client to', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:47:15', NULL),
(6488, 33, 'Miranda, Client to', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:47:15', NULL),
(6489, 33, 'Miranda, Client to', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:47:22', NULL),
(6490, 33, 'Miranda, Client to', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:47:23', NULL),
(6491, 33, 'Miranda, Client to', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:47:24', NULL),
(6492, 33, 'Miranda, Client to', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:47:26', NULL),
(6493, 33, 'Miranda, Client to', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:47:26', NULL),
(6494, 33, 'Miranda, Client to', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:47:27', NULL),
(6495, 33, 'Miranda, Client to', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:47:39', NULL),
(6496, 33, 'Miranda, Client to', 'client', 'Page Access', 'Page Access', 'Accessed page: client_about', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:47:40', NULL),
(6497, 33, 'Miranda, Client to', 'client', 'Page Access', 'Page Access', 'Accessed page: client_about', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:54:14', NULL),
(6498, 33, 'Miranda, Client to', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:54:15', NULL),
(6499, 33, 'Miranda, Client to', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:54:23', NULL),
(6500, 33, 'Miranda, Client to', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:54:26', NULL),
(6501, 33, 'Miranda, Client to', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:54:29', NULL),
(6502, 33, 'Miranda, Client to', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:54:32', NULL),
(6503, 0, 'System', '', 'Invalid Login Attempt', 'Security', 'Login attempt with non-existent email: mirandakianandrei25@gmail.com', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-23 14:54:45', NULL),
(6504, 54, 'Miranda, Kian Ligsay', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:55:57', NULL),
(6505, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:56:00', NULL),
(6506, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:56:01', NULL),
(6507, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:56:08', NULL),
(6508, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 14:56:11', NULL),
(6509, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:01:18', NULL),
(6510, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:01:22', NULL),
(6511, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:01:24', NULL),
(6512, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:01:28', NULL),
(6513, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:03:07', NULL),
(6514, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:03:20', NULL),
(6515, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:07:42', NULL),
(6516, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_request_access', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:08:23', NULL),
(6517, 54, 'Miranda, Kian Ligsay', 'client', 'Request Form Submission', 'Communication', 'Submitted messaging request form with ID: REQ-20251023-0054-7269', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-23 15:08:23', NULL),
(6518, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_request_access', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:08:23', NULL),
(6519, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:08:25', NULL),
(6520, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:08:27', NULL),
(6521, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:08:31', NULL),
(6522, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:08:32', NULL),
(6523, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:09:31', NULL),
(6524, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:09:48', NULL),
(6525, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_about', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:09:53', NULL),
(6526, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:10:00', NULL),
(6527, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:10:01', NULL),
(6528, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:10:03', NULL),
(6529, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:10:07', NULL),
(6530, 54, 'Miranda, Kian Ligsay', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:10:12', NULL),
(6531, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:10:21', NULL),
(6532, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:10:33', NULL),
(6533, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:10:49', NULL),
(6534, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:10:50', NULL),
(6535, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:11:08', NULL),
(6536, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:11:08', NULL),
(6537, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_schedule', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:11:10', NULL),
(6538, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:11:12', NULL),
(6539, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:11:15', NULL),
(6540, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:11:17', NULL),
(6541, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:11:27', NULL),
(6542, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:11:28', NULL),
(6543, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:11:29', NULL),
(6544, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:11:30', NULL),
(6545, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: add_user', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:12:11', NULL),
(6546, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Create', 'User Management', 'Created new employee account: employee, ire L (nelmiranda145@gmail.com) - Email sent successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-23 15:12:16', NULL),
(6547, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:12:16', NULL),
(6548, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:12:18', NULL),
(6549, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:12:21', NULL),
(6550, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: nelmiranda145@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-23 15:12:29', NULL),
(6551, 55, 'employee, ire L', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:12:37', NULL),
(6552, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:12:40', NULL),
(6553, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:13:19', NULL),
(6554, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:13:19', NULL),
(6555, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:13:19', NULL),
(6556, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:13:19', NULL),
(6557, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:13:20', NULL),
(6558, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:14:03', NULL),
(6559, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:14:11', NULL),
(6560, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:14:12', NULL),
(6561, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:14:12', NULL),
(6562, 55, 'employee, ire L', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:14:16', NULL),
(6563, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Failed Login Attempt', 'Security', 'Failed login attempt from IP: ::1 for email: leifopina25@gmail.com (Attempt 1/5)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'warning', 'medium', '2025-10-23 15:14:32', NULL),
(6564, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: leifopina25@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'warning', 'medium', '2025-10-23 15:14:32', NULL),
(6565, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:14:40', NULL),
(6566, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:14:42', NULL),
(6567, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:14:55', NULL),
(6568, 54, 'Miranda, Kian Ligsay', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:15:03', NULL),
(6569, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:15:05', NULL),
(6570, 54, 'Miranda, Kian Ligsay', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:15:14', NULL),
(6571, 55, 'employee, ire L', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:15:34', NULL),
(6572, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:15:36', NULL),
(6573, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:15:36', NULL),
(6574, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:15:41', NULL),
(6575, 55, 'employee, ire L', 'employee', 'Request Review', 'Communication', 'Request ID: 21 - Action: Approved with attorney assignment', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-23 15:15:41', NULL),
(6576, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:15:41', NULL),
(6577, 55, 'employee, ire L', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:15:44', NULL),
(6578, 54, 'Miranda, Kian Ligsay', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:15:56', NULL),
(6579, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:15:58', NULL),
(6580, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:16:24', NULL),
(6581, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:17:49', NULL),
(6582, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:18:21', NULL),
(6583, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:18:25', NULL),
(6584, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:18:25', NULL),
(6585, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:18:25', NULL),
(6586, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:18:25', NULL),
(6587, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:18:25', NULL),
(6588, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:18:55', NULL),
(6589, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:23:00', NULL),
(6590, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:23:00', NULL),
(6591, 54, 'Miranda, Kian Ligsay', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:23:15', NULL),
(6592, 54, 'Miranda, Kian Ligsay', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:23:23', NULL),
(6593, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:23:28', NULL),
(6594, 54, 'Miranda, Kian Ligsay', 'client', 'Document Submission', 'Document Generation', 'Submitted jointAffidavitSoloParent document with request ID: DOC_20251023172355_0054_9140', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-23 15:23:55', NULL),
(6595, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:24:05', NULL),
(6596, 54, 'Miranda, Kian Ligsay', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:24:08', NULL),
(6597, 55, 'employee, ire L', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:24:16', NULL),
(6598, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:24:18', NULL),
(6599, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:24:29', NULL),
(6600, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:24:33', NULL),
(6601, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:24:40', NULL),
(6602, 55, 'employee, ire L', 'employee', 'Document Approval', 'Document Management', 'Approved document with request ID: DOC_20251023172355_0054_9140 (Type: jointAffidavitSoloParent) for client: Miranda, Kian Ligsay', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-23 15:24:40', NULL),
(6603, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:24:41', NULL),
(6604, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:24:45', NULL),
(6605, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:24:52', NULL),
(6606, 55, 'employee, ire L', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:25:22', NULL),
(6607, 54, 'Miranda, Kian Ligsay', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:25:29', NULL),
(6608, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:25:31', NULL),
(6609, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:26:09', NULL),
(6610, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:27:56', NULL),
(6611, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:28:02', NULL),
(6612, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:28:13', NULL),
(6613, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:29:54', NULL),
(6614, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:29:55', NULL),
(6615, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:30:15', NULL),
(6616, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:32:59', NULL),
(6617, 54, 'Miranda, Kian Ligsay', 'client', 'Document Submission', 'Document Generation', 'Submitted soloParent document with request ID: DOC_20251023173321_0054_8662', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-23 15:33:21', NULL),
(6618, 55, 'employee, ire L', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:34:17', NULL),
(6619, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:34:20', NULL),
(6620, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:34:23', NULL),
(6621, 54, 'Miranda, Kian Ligsay', 'client', 'Document Submission', 'Document Generation', 'Submitted jointAffidavitSoloParent document with request ID: DOC_20251023173431_0054_2288', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-23 15:34:32', NULL),
(6622, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:34:36', NULL),
(6623, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:34:38', NULL),
(6624, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:34:47', NULL),
(6625, 55, 'employee, ire L', 'employee', 'Document Approval', 'Document Management', 'Approved document with request ID: DOC_20251023173431_0054_2288 (Type: jointAffidavitSoloParent) for client: Miranda, Kian Ligsay', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-23 15:34:47', NULL),
(6626, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:34:48', NULL),
(6627, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:34:50', NULL),
(6628, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:35:04', NULL),
(6629, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:35:09', NULL),
(6630, 55, 'employee, ire L', 'employee', 'Document Approval', 'Document Management', 'Approved document with request ID: DOC_20251023173321_0054_8662 (Type: soloParent) for client: Miranda, Kian Ligsay', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-23 15:35:09', NULL),
(6631, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:35:10', NULL),
(6632, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:35:12', NULL),
(6633, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:35:44', NULL),
(6634, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:40:23', NULL),
(6635, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:40:25', NULL),
(6636, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:40:26', NULL),
(6637, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:40:33', NULL),
(6638, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:40:41', NULL),
(6639, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:40:42', NULL),
(6640, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:44:32', NULL),
(6641, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:45:59', NULL),
(6642, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:46:40', NULL),
(6643, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:48:52', NULL),
(6644, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:50:27', NULL),
(6645, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:50:41', NULL),
(6646, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:55:25', NULL),
(6647, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:57:38', NULL),
(6648, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 15:59:14', NULL),
(6649, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:00:50', NULL),
(6650, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:02:10', NULL),
(6651, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:02:19', NULL),
(6652, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:02:53', NULL),
(6653, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:03:07', NULL),
(6654, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:05:00', NULL),
(6655, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:08:13', NULL),
(6656, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:15:59', NULL),
(6657, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:20:52', NULL),
(6658, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:29:21', NULL),
(6659, 54, 'Miranda, Kian Ligsay', 'client', 'Document Submission', 'Document Generation', 'Submitted pwdLoss document with request ID: DOC_20251023183012_0054_4687', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-23 16:30:12', NULL),
(6660, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:30:15', NULL);
INSERT INTO `audit_trail` (`id`, `user_id`, `user_name`, `user_type`, `action`, `module`, `description`, `ip_address`, `user_agent`, `status`, `priority`, `timestamp`, `additional_data`) VALUES
(6661, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:33:15', NULL),
(6662, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:38:10', NULL),
(6663, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:38:40', NULL),
(6664, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:38:41', NULL),
(6665, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:38:46', NULL),
(6666, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:39:08', NULL),
(6667, 55, 'employee, ire L', 'employee', 'Document Approval', 'Document Management', 'Approved document with request ID: DOC_20251023183012_0054_4687 (Type: pwdLoss) for client: Miranda, Kian Ligsay', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-23 16:39:08', NULL),
(6668, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:39:10', NULL),
(6669, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:39:15', NULL),
(6670, 54, 'Miranda, Kian Ligsay', 'client', 'Document Submission', 'Document Generation', 'Submitted jointAffidavit document with request ID: DOC_20251023184906_0054_8824', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-23 16:49:06', NULL),
(6671, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:49:10', NULL),
(6672, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:49:13', NULL),
(6673, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:49:18', NULL),
(6674, 55, 'employee, ire L', 'employee', 'Document Rejection', 'Document Management', 'Rejected document with request ID: DOC_20251023184906_0054_8824 (Type: jointAffidavit) for client: Miranda, Kian Ligsay. Reason: asdas', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'warning', 'medium', '2025-10-23 16:49:18', NULL),
(6675, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:49:19', NULL),
(6676, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:49:24', NULL),
(6677, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:52:55', NULL),
(6678, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:53:21', NULL),
(6679, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:53:24', NULL),
(6680, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 16:57:26', NULL),
(6681, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:00:27', NULL),
(6682, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:00:42', NULL),
(6683, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:07:45', NULL),
(6684, 54, 'Miranda, Kian Ligsay', 'client', 'Document Submission', 'Document Generation', 'Submitted swornAffidavitMother document with request ID: DOC_20251023190815_0054_9205', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-23 17:08:15', NULL),
(6685, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:08:20', NULL),
(6686, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:11:45', NULL),
(6687, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:12:14', NULL),
(6688, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:13:13', NULL),
(6689, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:13:15', NULL),
(6690, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:13:42', NULL),
(6691, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:13:44', NULL),
(6692, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:16:40', NULL),
(6693, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:16:51', NULL),
(6694, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:17:08', NULL),
(6695, 55, 'employee, ire L', 'employee', 'Document Approval', 'Document Management', 'Approved document with request ID: DOC_20251023190815_0054_9205 (Type: swornAffidavitMother) for client: Miranda, Kian Ligsay', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-23 17:17:08', NULL),
(6696, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:17:09', NULL),
(6697, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:20:21', NULL),
(6698, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:23:03', NULL),
(6699, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:23:36', NULL),
(6700, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:28:51', NULL),
(6701, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:28:53', NULL),
(6702, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:29:21', NULL),
(6703, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:29:23', NULL),
(6704, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:29:47', NULL),
(6705, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:29:51', NULL),
(6706, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:31:27', NULL),
(6707, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:31:30', NULL),
(6708, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:34:58', NULL),
(6709, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:35:02', NULL),
(6710, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:39:19', NULL),
(6711, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_handler', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:39:44', NULL),
(6712, 55, 'employee, ire L', 'employee', 'Document Generated', 'Document Generation', 'Generated soloParent document', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-23 17:39:44', NULL),
(6713, 55, 'employee, ire L', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:40:03', NULL),
(6714, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: leifopina25@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-23 17:40:13', NULL),
(6715, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:40:22', NULL),
(6716, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:40:24', NULL),
(6717, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:44:51', NULL),
(6718, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:52:29', NULL),
(6719, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:52:36', NULL),
(6720, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:52:53', NULL),
(6721, 55, 'employee, ire L', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:53:07', NULL),
(6722, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:53:10', NULL),
(6723, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:53:27', NULL),
(6724, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:53:36', NULL),
(6725, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:58:36', NULL),
(6726, 54, 'Miranda, Kian Ligsay', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:59:26', NULL),
(6727, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:59:34', NULL),
(6728, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:59:36', NULL),
(6729, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 17:59:59', NULL),
(6730, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 18:02:28', NULL),
(6731, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 18:03:30', NULL),
(6732, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 18:07:10', NULL),
(6733, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 18:10:32', NULL),
(6734, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 18:10:52', NULL),
(6735, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 18:15:56', NULL),
(6736, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 18:16:31', NULL),
(6737, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 18:17:50', NULL),
(6738, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 18:18:53', NULL),
(6739, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 18:19:00', NULL),
(6740, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 18:19:21', NULL),
(6741, 55, 'employee, ire L', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 23:48:32', NULL),
(6742, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 23:48:44', NULL),
(6743, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 23:48:47', NULL),
(6744, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 23:48:48', NULL),
(6745, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 23:48:50', NULL),
(6746, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 23:48:53', NULL),
(6747, 54, 'Miranda, Kian Ligsay', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 23:49:16', NULL),
(6748, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 23:49:22', NULL),
(6749, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 23:49:23', NULL),
(6750, 54, 'Miranda, Kian Ligsay', 'client', 'Document Submission', 'Document Generation', 'Submitted pwdLoss document with request ID: DOC_20251024014950_0054_9456', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-23 23:49:51', NULL),
(6751, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 23:50:03', NULL),
(6752, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 23:56:48', NULL),
(6753, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 23:57:40', NULL),
(6754, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 23:57:48', NULL),
(6755, 55, 'employee, ire L', 'employee', 'Document Rejection', 'Document Management', 'Rejected document with request ID: DOC_20251024014950_0054_9456 (Type: pwdLoss) for client: Miranda, Kian Ligsay. Reason: sdasdasd', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'warning', 'medium', '2025-10-23 23:57:48', NULL),
(6756, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 23:57:49', NULL),
(6757, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 23:58:02', NULL),
(6758, 54, 'Miranda, Kian Ligsay', 'client', 'Document Submission', 'Document Generation', 'Submitted pwdLoss document with request ID: DOC_20251024015835_0054_7284', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-23 23:58:35', NULL),
(6759, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-23 23:58:41', NULL),
(6760, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:00:02', NULL),
(6761, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:00:04', NULL),
(6762, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:00:25', NULL),
(6763, 55, 'employee, ire L', 'employee', 'Document Rejection', 'Document Management', 'Rejected document with request ID: DOC_20251024015835_0054_7284 (Type: pwdLoss) for client: Miranda, Kian Ligsay. Reason: sad sadasdas sad asdasdasd asdasd asd asdsadsad sadas asdas asdsad asd asd sad a sdasd  asdasd asdsa dsad sad asda sdas  asd asd sad asd asd asdas das', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'warning', 'medium', '2025-10-24 00:00:25', NULL),
(6764, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:00:26', NULL),
(6765, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:00:32', NULL),
(6766, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:00:39', NULL),
(6767, 54, 'Miranda, Kian Ligsay', 'client', 'Document Submission', 'Document Generation', 'Submitted pwdLoss document with request ID: DOC_20251024020056_0054_3512', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 00:00:56', NULL),
(6768, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:01:04', NULL),
(6769, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:02:38', NULL),
(6770, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:02:39', NULL),
(6771, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:02:57', NULL),
(6772, 55, 'employee, ire L', 'employee', 'Document Rejection', 'Document Management', 'Rejected document with request ID: DOC_20251024020056_0054_3512 (Type: pwdLoss) for client: Miranda, Kian Ligsay. Reason: zcsda', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'warning', 'medium', '2025-10-24 00:02:57', NULL),
(6773, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:02:59', NULL),
(6774, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:03:05', NULL),
(6775, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:03:09', NULL),
(6776, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:07:29', NULL),
(6777, 54, 'Miranda, Kian Ligsay', 'client', 'Document Submission', 'Document Generation', 'Submitted pwdLoss document with request ID: DOC_20251024020748_0054_1100', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 00:07:48', NULL),
(6778, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:07:55', NULL),
(6779, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:08:08', NULL),
(6780, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:08:15', NULL),
(6781, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:08:20', NULL),
(6782, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:10:12', NULL),
(6783, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:10:15', NULL),
(6784, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:11:47', NULL),
(6785, 55, 'employee, ire L', 'employee', 'Document Rejection', 'Document Management', 'Rejected document with request ID: DOC_20251024020748_0054_1100 (Type: pwdLoss) for client: Miranda, Kian Ligsay. Reason: qweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqw', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'warning', 'medium', '2025-10-24 00:11:47', NULL),
(6786, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:11:49', NULL),
(6787, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:11:54', NULL),
(6788, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:14:43', NULL),
(6789, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:17:59', NULL),
(6790, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:20:34', NULL),
(6791, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:20:52', NULL),
(6792, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:20:52', NULL),
(6793, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:22:40', NULL),
(6794, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:22:51', NULL),
(6795, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:24:59', NULL),
(6796, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:27:38', NULL),
(6797, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:29:15', NULL),
(6798, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:33:41', NULL),
(6799, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:33:44', NULL),
(6800, 54, 'Miranda, Kian Ligsay', 'client', 'Document Submission', 'Document Generation', 'Submitted pwdLoss document with request ID: DOC_20251024023400_0054_2307', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 00:34:00', NULL),
(6801, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:34:07', NULL),
(6802, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:34:10', NULL),
(6803, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:34:17', NULL),
(6804, 55, 'employee, ire L', 'employee', 'Document Approval', 'Document Management', 'Approved document with request ID: DOC_20251024023400_0054_2307 (Type: pwdLoss) for client: Miranda, Kian Ligsay', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 00:34:17', NULL),
(6805, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:34:19', NULL),
(6806, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 00:34:36', NULL),
(6807, 54, 'Miranda, Kian Ligsay', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:31:24', NULL),
(6808, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:31:26', NULL),
(6809, 54, 'Miranda, Kian Ligsay', 'client', 'Document Submission', 'Document Generation', 'Submitted pwdLoss document with request ID: DOC_20251024123147_0054_3220', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 10:31:47', NULL),
(6810, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:34:57', NULL),
(6811, 54, 'Miranda, Kian Ligsay', 'client', 'Document Submission', 'Document Generation', 'Submitted swornAffidavitMother document with request ID: DOC_20251024123531_0054_5173', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 10:35:31', NULL),
(6812, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:39:12', NULL),
(6813, 54, 'Miranda, Kian Ligsay', 'client', 'Document Submission', 'Document Generation', 'Submitted affidavitLoss document with request ID: DOC_20251024123925_0054_1733', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 10:39:25', NULL),
(6814, 54, 'Miranda, Kian Ligsay', 'client', 'Document Submission', 'Document Generation', 'Submitted pwdLoss document with request ID: DOC_20251024123934_0054_8074', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 10:39:34', NULL),
(6815, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:39:48', NULL),
(6816, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:40:57', NULL),
(6817, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:40:58', NULL),
(6818, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:41:07', NULL),
(6819, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_about', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:41:08', NULL),
(6820, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:41:09', NULL),
(6821, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:41:10', NULL),
(6822, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:41:11', NULL),
(6823, 54, 'Miranda, Kian Ligsay', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:48:32', NULL),
(6824, 55, 'employee, ire L', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:48:41', NULL),
(6825, 55, 'employee, ire L', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:48:52', NULL),
(6826, 54, 'Miranda, Kian Ligsay', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:49:01', NULL),
(6827, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:49:09', NULL),
(6828, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:49:11', NULL),
(6829, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:49:13', NULL),
(6830, 54, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_about', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:49:15', NULL),
(6831, 54, 'Miranda, Kian Ligsay', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:49:32', NULL);
INSERT INTO `audit_trail` (`id`, `user_id`, `user_name`, `user_type`, `action`, `module`, `description`, `ip_address`, `user_agent`, `status`, `priority`, `timestamp`, `additional_data`) VALUES
(6832, 55, 'employee, ire L', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:49:39', NULL),
(6833, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:50:06', NULL),
(6834, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:50:15', NULL),
(6835, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:50:17', NULL),
(6836, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:50:28', NULL),
(6837, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:50:38', NULL),
(6838, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:50:51', NULL),
(6839, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:50:52', NULL),
(6840, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:51:07', NULL),
(6841, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:51:30', NULL),
(6842, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:52:25', NULL),
(6843, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:55:17', NULL),
(6844, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:55:18', NULL),
(6845, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:55:21', NULL),
(6846, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:55:22', NULL),
(6847, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:55:22', NULL),
(6848, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:55:22', NULL),
(6849, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:55:22', NULL),
(6850, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:55:22', NULL),
(6851, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:55:22', NULL),
(6852, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:55:27', NULL),
(6853, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:56:45', NULL),
(6854, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:56:52', NULL),
(6855, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:56:53', NULL),
(6856, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:56:56', NULL),
(6857, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:58:03', NULL),
(6858, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 10:58:05', NULL),
(6859, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:00:03', NULL),
(6860, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:00:04', NULL),
(6861, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:00:05', NULL),
(6862, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:00:51', NULL),
(6863, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:00:52', NULL),
(6864, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:01:05', NULL),
(6865, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:03:17', NULL),
(6866, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:03:18', NULL),
(6867, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:03:23', NULL),
(6868, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:04:30', NULL),
(6869, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:04:31', NULL),
(6870, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:04:33', NULL),
(6871, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:04:36', NULL),
(6872, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:06:01', NULL),
(6873, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:06:02', NULL),
(6874, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:06:12', NULL),
(6875, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:06:14', NULL),
(6876, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:06:16', NULL),
(6877, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:06:18', NULL),
(6878, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:06:20', NULL),
(6879, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:06:25', NULL),
(6880, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:09:41', NULL),
(6881, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:09:51', NULL),
(6882, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:12:57', NULL),
(6883, 0, 'System', '', 'Invalid Login Attempt', 'Security', 'Login attempt with non-existent email: mirandakianandrei25@gmail.com', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-24 11:13:14', NULL),
(6884, 56, 'Miranda, Kian Ligsay', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:14:29', NULL),
(6885, 56, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:14:33', NULL),
(6886, 56, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:14:34', NULL),
(6887, 56, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:14:36', NULL),
(6888, 56, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_about', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:14:36', NULL),
(6889, 56, 'Miranda, Kian Ligsay', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:14:39', NULL),
(6890, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: nelmiranda145@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-24 11:14:53', NULL),
(6891, 56, 'Miranda, Kian Ligsay', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:15:00', NULL),
(6892, 56, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:15:02', NULL),
(6893, 56, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:15:03', NULL),
(6894, 56, 'Miranda, Kian Ligsay', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:15:05', NULL),
(6895, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: nelmiranda145@gmail.com (Attempt 2/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-24 11:15:16', NULL),
(6896, 55, 'employee, ire L', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:15:26', NULL),
(6897, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:15:27', NULL),
(6898, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:15:36', NULL),
(6899, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:15:38', NULL),
(6900, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:17:29', NULL),
(6901, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:18:35', NULL),
(6902, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:19:44', NULL),
(6903, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:22:00', NULL),
(6904, 55, 'employee, ire L', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:22:09', NULL),
(6905, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:22:17', NULL),
(6906, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:22:19', NULL),
(6907, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_schedule', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:29:17', NULL),
(6908, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:29:18', NULL),
(6909, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:29:19', NULL),
(6910, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:29:20', NULL),
(6911, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:31:35', NULL),
(6912, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:31:36', NULL),
(6913, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_schedule', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:31:37', NULL),
(6914, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:31:42', NULL),
(6915, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:31:46', NULL),
(6916, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:31:52', NULL),
(6917, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:31:52', NULL),
(6918, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:31:54', NULL),
(6919, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:31:55', NULL),
(6920, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_schedule', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:31:58', NULL),
(6921, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:31:59', NULL),
(6922, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:32:00', NULL),
(6923, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 11:48:22', NULL),
(6924, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:01:52', NULL),
(6925, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:06:08', NULL),
(6926, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:06:51', NULL),
(6927, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_schedule', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:06:53', NULL),
(6928, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:07:09', NULL),
(6929, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:07:30', NULL),
(6930, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:11:07', NULL),
(6931, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:12:47', NULL),
(6932, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:14:02', NULL),
(6933, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:14:43', NULL),
(6934, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:16:38', NULL),
(6935, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:17:27', NULL),
(6936, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:18:15', NULL),
(6937, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:18:29', NULL),
(6938, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:18:30', NULL),
(6939, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:18:49', NULL),
(6940, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:18:53', NULL),
(6941, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:18:54', NULL),
(6942, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:20:54', NULL),
(6943, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:20:56', NULL),
(6944, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:20:56', NULL),
(6945, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:24:08', NULL),
(6946, 55, 'employee, ire L', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:25:04', NULL),
(6947, 0, 'System', '', 'Invalid Login Attempt', 'Security', 'Login attempt with non-existent email: mirandakianandrei25@gmail.com', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-24 12:25:11', NULL),
(6948, 0, 'System', '', 'Invalid Login Attempt', 'Security', 'Login attempt with non-existent email: mirandakianandrei25@gmail.com', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-24 12:25:18', NULL),
(6949, 0, 'System', '', 'Invalid Login Attempt', 'Security', 'Login attempt with non-existent email: mirandakianandrei25@gmail.com', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-24 12:25:29', NULL),
(6950, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:25:38', NULL),
(6951, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:25:47', NULL),
(6952, 57, 'Miranda, Kian L', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:27:02', NULL),
(6953, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:27:19', NULL),
(6954, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:27:55', NULL),
(6955, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:27:56', NULL),
(6956, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:27:57', NULL),
(6957, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:27:57', NULL),
(6958, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:28:07', NULL),
(6959, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:29:17', NULL),
(6960, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:30:42', NULL),
(6961, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:33:42', NULL),
(6962, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:33:52', NULL),
(6963, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:33:53', NULL),
(6964, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:34:14', NULL),
(6965, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:39:29', NULL),
(6966, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:39:47', NULL),
(6967, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:39:47', NULL),
(6968, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:39:47', NULL),
(6969, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:39:47', NULL),
(6970, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:39:47', NULL),
(6971, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:39:47', NULL),
(6972, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:39:48', NULL),
(6973, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:39:48', NULL),
(6974, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:39:55', NULL),
(6975, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:41:17', NULL),
(6976, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:41:55', NULL),
(6977, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:41:56', NULL),
(6978, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:41:56', NULL),
(6979, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:42:17', NULL),
(6980, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:48:52', NULL),
(6981, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:48:58', NULL),
(6982, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:54:12', NULL),
(6983, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:54:44', NULL),
(6984, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 12:57:13', NULL),
(6985, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:00:57', NULL),
(6986, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_request_access', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:01:25', NULL),
(6987, 57, 'Miranda, Kian L', 'client', 'Request Form Submission', 'Communication', 'Submitted messaging request form with ID: REQ-20251024-0057-6748', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 13:01:26', NULL),
(6988, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_request_access', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:01:26', NULL),
(6989, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:01:27', NULL),
(6990, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:01:41', NULL),
(6991, 55, 'employee, ire L', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:01:49', NULL),
(6992, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:01:54', NULL),
(6993, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:01:57', NULL),
(6994, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:02:01', NULL),
(6995, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:02:59', NULL),
(6996, 55, 'employee, ire L', 'employee', 'Request Review', 'Communication', 'Request ID: 22 - Action: Rejected', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 13:02:59', NULL),
(6997, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:02:59', NULL),
(6998, 55, 'employee, ire L', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:03:03', NULL),
(6999, 57, 'Miranda, Kian L', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:03:12', NULL),
(7000, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:03:21', NULL),
(7001, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:03:27', NULL),
(7002, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:04:59', NULL),
(7003, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:05:09', NULL),
(7004, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:05:10', NULL),
(7005, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:05:12', NULL),
(7006, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:05:54', NULL),
(7007, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:06:11', NULL),
(7008, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:07:34', NULL),
(7009, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:10:14', NULL);
INSERT INTO `audit_trail` (`id`, `user_id`, `user_name`, `user_type`, `action`, `module`, `description`, `ip_address`, `user_agent`, `status`, `priority`, `timestamp`, `additional_data`) VALUES
(7010, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:10:29', NULL),
(7011, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:10:31', NULL),
(7012, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:14:23', NULL),
(7013, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:14:51', NULL),
(7014, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:14:53', NULL),
(7015, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:14:55', NULL),
(7016, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:16:17', NULL),
(7017, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:18:18', NULL),
(7018, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:22:36', NULL),
(7019, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:22:44', NULL),
(7020, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:24:31', NULL),
(7021, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:26:08', NULL),
(7022, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:28:14', NULL),
(7023, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:29:44', NULL),
(7024, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:31:22', NULL),
(7025, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:33:09', NULL),
(7026, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:33:20', NULL),
(7027, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:35:38', NULL),
(7028, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:36:28', NULL),
(7029, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:38:19', NULL),
(7030, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:39:44', NULL),
(7031, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:39:51', NULL),
(7032, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:39:57', NULL),
(7033, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:41:15', NULL),
(7034, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:41:23', NULL),
(7035, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:42:01', NULL),
(7036, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:46:59', NULL),
(7037, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:46:59', NULL),
(7038, 57, 'Miranda, Kian L', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:47:36', NULL),
(7039, 57, 'Miranda, Kian L', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 13:47:43', NULL),
(7040, 57, 'Miranda, Kian L', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:03:02', NULL),
(7041, 57, 'Miranda, Kian L', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:03:09', NULL),
(7042, 57, 'Miranda, Kian L', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:04:12', NULL),
(7043, 57, 'Miranda, Kian L', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:04:18', NULL),
(7044, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:07:11', NULL),
(7045, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:07:12', NULL),
(7046, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:07:13', NULL),
(7047, 57, 'Miranda, Kian L', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:07:25', NULL),
(7048, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:27:07', NULL),
(7049, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:27:36', NULL),
(7050, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:38:21', NULL),
(7051, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:38:28', NULL),
(7052, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_request_access', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:39:01', NULL),
(7053, 57, 'Miranda, Kian L', 'client', 'Request Form Submission', 'Communication', 'Submitted messaging request form with ID: REQ-20251024-0057-6628', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 14:39:01', NULL),
(7054, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_request_access', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:39:01', NULL),
(7055, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:39:48', NULL),
(7056, 57, 'Miranda, Kian L', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:40:01', NULL),
(7057, 55, 'employee, ire L', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:40:10', NULL),
(7058, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:40:23', NULL),
(7059, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:40:30', NULL),
(7060, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:40:45', NULL),
(7061, 55, 'employee, ire L', 'employee', 'Request Review', 'Communication', 'Request ID: 23 - Action: Rejected', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 14:40:45', NULL),
(7062, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:40:45', NULL),
(7063, 57, 'Miranda, Kian L', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:40:55', NULL),
(7064, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:41:02', NULL),
(7065, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_request_access', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:41:22', NULL),
(7066, 57, 'Miranda, Kian L', 'client', 'Request Form Submission', 'Communication', 'Submitted messaging request form with ID: REQ-20251024-0057-5918', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 14:41:22', NULL),
(7067, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_request_access', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:41:22', NULL),
(7068, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:41:25', NULL),
(7069, 55, 'employee, ire L', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:42:04', NULL),
(7070, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:42:06', NULL),
(7071, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:42:09', NULL),
(7072, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:45:21', NULL),
(7073, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:46:54', NULL),
(7074, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:47:34', NULL),
(7075, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:48:58', NULL),
(7076, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:51:17', NULL),
(7077, 55, 'employee, ire L', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:53:00', NULL),
(7078, 57, 'Miranda, Kian L', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:53:06', NULL),
(7079, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: nelmiranda145@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-24 14:54:47', NULL),
(7080, 55, 'employee, ire L', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:54:54', NULL),
(7081, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:54:58', NULL),
(7082, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:57:12', NULL),
(7083, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 14:58:30', NULL),
(7084, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:00:28', NULL),
(7085, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:01:55', NULL),
(7086, 55, 'employee, ire L', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:02:36', NULL),
(7087, 55, 'employee, ire L', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:04:08', NULL),
(7088, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:04:10', NULL),
(7089, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:06:30', NULL),
(7090, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:09:41', NULL),
(7091, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:09:44', NULL),
(7092, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:09:45', NULL),
(7093, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:09:47', NULL),
(7094, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:09:48', NULL),
(7095, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:09:49', NULL),
(7096, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:09:59', NULL),
(7097, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:10:00', NULL),
(7098, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:10:01', NULL),
(7099, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:10:03', NULL),
(7100, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:10:06', NULL),
(7101, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:10:09', NULL),
(7102, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:10:36', NULL),
(7103, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:10:38', NULL),
(7104, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:11:34', NULL),
(7105, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:12:54', NULL),
(7106, 55, 'employee, ire L', 'employee', 'Document Upload', 'Document Management', 'Uploaded document: SORIANO FRANCE OPIONA.pdf (Category: Notarized Documents, Doc #: 1, Book #: 10)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 15:12:54', NULL),
(7107, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:12:56', NULL),
(7108, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:13:31', NULL),
(7109, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:13:32', NULL),
(7110, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:13:34', NULL),
(7111, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:13:35', NULL),
(7112, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:13:37', NULL),
(7113, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:13:38', NULL),
(7114, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:13:40', NULL),
(7115, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:14:50', NULL),
(7116, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:14:57', NULL),
(7117, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:16:21', NULL),
(7118, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:16:42', NULL),
(7119, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:16:47', NULL),
(7120, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:17:12', NULL),
(7121, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:17:29', NULL),
(7122, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:18:12', NULL),
(7123, 55, 'employee, ire L', 'employee', 'Document Upload', 'Document Management', 'Uploaded document: 123.pdf (Category: Law Office Files, Doc #: 0, Book #: 0)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 15:18:12', NULL),
(7124, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:18:14', NULL),
(7125, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:20:09', NULL),
(7126, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:22:10', NULL),
(7127, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:22:12', NULL),
(7128, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:23:40', NULL),
(7129, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:24:18', NULL),
(7130, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:25:00', NULL),
(7131, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:25:01', NULL),
(7132, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:25:05', NULL),
(7133, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:26:02', NULL),
(7134, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:27:26', NULL),
(7135, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:28:37', NULL),
(7136, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:32:07', NULL),
(7137, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:32:25', NULL),
(7138, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:32:32', NULL),
(7139, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:32:34', NULL),
(7140, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:34:15', NULL),
(7141, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:34:27', NULL),
(7142, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:35:32', NULL),
(7143, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:35:44', NULL),
(7144, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:36:22', NULL),
(7145, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:36:51', NULL),
(7146, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:36:57', NULL),
(7147, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:38:00', NULL),
(7148, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:38:03', NULL),
(7149, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:39:25', NULL),
(7150, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:39:27', NULL),
(7151, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:39:28', NULL),
(7152, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:39:31', NULL),
(7153, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:40:36', NULL),
(7154, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:40:37', NULL),
(7155, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:40:39', NULL),
(7156, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:40:42', NULL),
(7157, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:40:43', NULL),
(7158, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:42:40', NULL),
(7159, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:42:53', NULL),
(7160, 55, 'employee, ire L', 'employee', 'Document Delete', 'Document Management', 'Deleted document: SORIANO, FRANCE OPIONA (Category: Notarized Documents, Doc #: 1, Book #: 10)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'high', '2025-10-24 15:42:53', NULL),
(7161, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:42:53', NULL),
(7162, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:43:14', NULL),
(7163, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:43:15', NULL),
(7164, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:45:05', NULL),
(7165, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:45:06', NULL),
(7166, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:45:14', NULL),
(7167, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:45:31', NULL),
(7168, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:45:34', NULL),
(7169, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:45:55', NULL),
(7170, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:45:59', NULL),
(7171, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:46:07', NULL),
(7172, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:46:14', NULL),
(7173, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:46:30', NULL),
(7174, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:46:41', NULL),
(7175, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:46:58', NULL),
(7176, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:46:59', NULL),
(7177, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:48:13', NULL),
(7178, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:49:16', NULL),
(7179, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:49:26', NULL),
(7180, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:49:32', NULL),
(7181, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:49:35', NULL),
(7182, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:58:53', NULL),
(7183, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 15:58:55', NULL),
(7184, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:00:20', NULL),
(7185, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:01:52', NULL),
(7186, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:02:53', NULL),
(7187, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:02:59', NULL);
INSERT INTO `audit_trail` (`id`, `user_id`, `user_name`, `user_type`, `action`, `module`, `description`, `ip_address`, `user_agent`, `status`, `priority`, `timestamp`, `additional_data`) VALUES
(7188, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:03:01', NULL),
(7189, 57, 'Miranda, Kian L', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:03:58', NULL),
(7190, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:04:19', NULL),
(7191, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:04:21', NULL),
(7192, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:04:22', NULL),
(7193, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:04:22', NULL),
(7194, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:04:22', NULL),
(7195, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:04:22', NULL),
(7196, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:04:22', NULL),
(7197, 55, 'employee, ire L', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:04:56', NULL),
(7198, 57, 'Miranda, Kian L', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:11:39', NULL),
(7199, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:11:48', NULL),
(7200, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:11:50', NULL),
(7201, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:11:51', NULL),
(7202, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_schedule', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 16:11:53', NULL),
(7203, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:28:14', NULL),
(7204, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:28:15', NULL),
(7205, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_schedule', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:28:16', NULL),
(7206, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:28:17', NULL),
(7207, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:28:19', NULL),
(7208, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:28:21', NULL),
(7209, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:28:23', NULL),
(7210, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:28:25', NULL),
(7211, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:28:27', NULL),
(7212, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_schedule', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:29:35', NULL),
(7213, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:29:47', NULL),
(7214, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:38:49', NULL),
(7215, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:40:30', NULL),
(7216, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:41:59', NULL),
(7217, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:42:05', NULL),
(7218, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:42:42', NULL),
(7219, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:42:50', NULL),
(7220, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:43:03', NULL),
(7221, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:45:19', NULL),
(7222, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:45:24', NULL),
(7223, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:47:23', NULL),
(7224, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:49:01', NULL),
(7225, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:49:22', NULL),
(7226, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:49:30', NULL),
(7227, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:49:31', NULL),
(7228, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:56:36', NULL),
(7229, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:57:41', NULL),
(7230, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:57:50', NULL),
(7231, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 19:59:20', NULL),
(7232, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:01:12', NULL),
(7233, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:02:17', NULL),
(7234, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:02:30', NULL),
(7235, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:03:34', NULL),
(7236, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:04:27', NULL),
(7237, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:04:54', NULL),
(7238, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:04:57', NULL),
(7239, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_audit', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:06:56', NULL),
(7240, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:07:16', NULL),
(7241, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:07:18', NULL),
(7242, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:09:56', NULL),
(7243, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:10:25', NULL),
(7244, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:10:28', NULL),
(7245, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: add_user', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:11:09', NULL),
(7246, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Create', 'User Management', 'Created new attorney account: juan, cruz I (aspifanny228@gmail.com) - Email sent successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 20:11:16', NULL),
(7247, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:11:16', NULL),
(7248, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:11:18', NULL),
(7249, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_schedule', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:11:34', NULL),
(7250, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:11:41', NULL),
(7251, 55, 'employee, ire L', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:12:53', NULL),
(7252, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:13:06', NULL),
(7253, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:13:11', NULL),
(7254, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:13:12', NULL),
(7255, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:14:06', NULL),
(7256, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:14:26', NULL),
(7257, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: jose-rizal-in-dapitan-21-638.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 20:14:26', NULL),
(7258, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:14:27', NULL),
(7259, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:16:14', NULL),
(7260, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:18:22', NULL),
(7261, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:18:26', NULL),
(7262, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:18:35', NULL),
(7263, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:20:36', NULL),
(7264, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:20:42', NULL),
(7265, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:20:42', NULL),
(7266, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:20:42', NULL),
(7267, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:20:54', NULL),
(7268, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:20:55', NULL),
(7269, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:20:56', NULL),
(7270, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:22:13', NULL),
(7271, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:22:30', NULL),
(7272, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:22:30', NULL),
(7273, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:22:33', NULL),
(7274, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:23:16', NULL),
(7275, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:23:24', NULL),
(7276, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:23:48', NULL),
(7277, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:24:27', NULL),
(7278, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:30:13', NULL),
(7279, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:32:23', NULL),
(7280, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:34:59', NULL),
(7281, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:37:04', NULL),
(7282, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:37:14', NULL),
(7283, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:39:34', NULL),
(7284, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:42:24', NULL),
(7285, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:42:40', NULL),
(7286, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:45:55', NULL),
(7287, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:48:07', NULL),
(7288, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:51:40', NULL),
(7289, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:55:25', NULL),
(7290, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:55:51', NULL),
(7291, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: jose-rizal-in-dapitan-21-638.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 20:55:51', NULL),
(7292, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:55:52', NULL),
(7293, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:57:29', NULL),
(7294, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:58:31', NULL),
(7295, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 20:58:37', NULL),
(7296, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:00:27', NULL),
(7297, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:01:43', NULL),
(7298, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:02:20', NULL),
(7299, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:03:50', NULL),
(7300, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:04:07', NULL),
(7301, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:06:04', NULL),
(7302, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:08:55', NULL),
(7303, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:09:05', NULL),
(7304, 57, 'Miranda, Kian L', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:09:13', NULL),
(7305, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:09:27', NULL),
(7306, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:09:27', NULL),
(7307, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:10:11', NULL),
(7308, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:10:14', NULL),
(7309, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:10:15', NULL),
(7310, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:11:56', NULL),
(7311, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:14:53', NULL),
(7312, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:15:03', NULL),
(7313, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: Screenshot 2023-05-04 173434.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:15:03', NULL),
(7314, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:15:03', NULL),
(7315, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:15:41', NULL),
(7316, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:15:43', NULL),
(7317, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:15:58', NULL),
(7318, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:16:19', NULL),
(7319, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:16:22', NULL),
(7320, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:16:23', NULL),
(7321, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:16:23', NULL),
(7322, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:16:23', NULL),
(7323, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:16:23', NULL),
(7324, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:16:23', NULL),
(7325, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:16:26', NULL),
(7326, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:16:27', NULL),
(7327, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:16:36', NULL),
(7328, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: jose-rizal-in-dapitan-21-638.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:16:36', NULL),
(7329, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:19:28', NULL),
(7330, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:19:31', NULL),
(7331, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:19:46', NULL),
(7332, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: Screenshot 2023-05-04 173434.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:19:46', NULL),
(7333, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:19:46', NULL),
(7334, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:20:39', NULL),
(7335, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:20:51', NULL),
(7336, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: jose-rizal-in-dapitan-21-638.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:20:51', NULL),
(7337, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:20:51', NULL),
(7338, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:21:28', NULL),
(7339, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: asd.png to employee documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:21:28', NULL),
(7340, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:21:28', NULL),
(7341, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:21:40', NULL),
(7342, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: 344298048_1205210893529889_6331038226398881147_n.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:21:40', NULL),
(7343, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:21:40', NULL),
(7344, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:22:05', NULL),
(7345, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: jose-rizal-in-dapitan-21-638.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:22:05', NULL),
(7346, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:22:06', NULL),
(7347, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:22:13', NULL),
(7348, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:22:31', NULL),
(7349, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: A1977507-F0FE-4ED5-AC86-8A09F9117323 20230309151828.jpeg to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:22:31', NULL),
(7350, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:22:34', NULL),
(7351, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:23:27', NULL),
(7352, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Delete', 'Document Management', 'Deleted document: 344298048_1205210893529889_6331038226398881147_n.png (Source: attorney)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'high', '2025-10-24 21:23:27', NULL),
(7353, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:23:28', NULL),
(7354, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:23:39', NULL),
(7355, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: jose-rizal-in-dapitan-21-638.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:23:39', NULL),
(7356, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:23:42', NULL),
(7357, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:25:26', NULL),
(7358, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:25:40', NULL),
(7359, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: jose-rizal-in-dapitan-21-638.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:25:40', NULL),
(7360, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:25:43', NULL),
(7361, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:27:08', NULL);
INSERT INTO `audit_trail` (`id`, `user_id`, `user_name`, `user_type`, `action`, `module`, `description`, `ip_address`, `user_agent`, `status`, `priority`, `timestamp`, `additional_data`) VALUES
(7362, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:27:19', NULL),
(7363, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: Screenshot 2023-03-28 141841.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:27:19', NULL),
(7364, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:27:22', NULL),
(7365, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:28:33', NULL),
(7366, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:28:48', NULL),
(7367, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: jose-rizal-in-dapitan-21-638.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:28:48', NULL),
(7368, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:28:51', NULL),
(7369, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:29:47', NULL),
(7370, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:29:50', NULL),
(7371, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:29:54', NULL),
(7372, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:30:09', NULL),
(7373, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: jose-rizal-in-dapitan-21-638.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:30:09', NULL),
(7374, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:30:12', NULL),
(7375, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:30:14', NULL),
(7376, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:30:55', NULL),
(7377, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: Screenshot 2023-05-04 173434.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:30:55', NULL),
(7378, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:30:57', NULL),
(7379, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:30:58', NULL),
(7380, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:30:58', NULL),
(7381, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:31:11', NULL),
(7382, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: Screenshot 2023-03-28 141841.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:31:11', NULL),
(7383, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:33:56', NULL),
(7384, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:33:57', NULL),
(7385, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:34:06', NULL),
(7386, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: Screenshot 2023-03-28 141841.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:34:06', NULL),
(7387, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:34:07', NULL),
(7388, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:34:08', NULL),
(7389, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:34:09', NULL),
(7390, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:34:22', NULL),
(7391, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: asd.png to employee documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:34:22', NULL),
(7392, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:34:23', NULL),
(7393, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:34:33', NULL),
(7394, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: Screenshot 2023-03-28 141841.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:34:33', NULL),
(7395, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:34:34', NULL),
(7396, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:34:42', NULL),
(7397, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:40:46', NULL),
(7398, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:40:58', NULL),
(7399, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: jose-rizal-in-dapitan-21-638.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:40:58', NULL),
(7400, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:41:01', NULL),
(7401, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:44:29', NULL),
(7402, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:44:34', NULL),
(7403, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:44:46', NULL),
(7404, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Document Upload', 'Document Management', 'Uploaded document: jose-rizal-in-dapitan-21-638.png to attorney documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 21:44:46', NULL),
(7405, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:44:49', NULL),
(7406, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:44:52', NULL),
(7407, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:44:57', NULL),
(7408, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:45:09', NULL),
(7409, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:46:37', NULL),
(7410, 57, 'Miranda, Kian L', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 21:46:49', NULL),
(7411, 57, 'Miranda, Kian L', 'client', 'Password Change', 'Security', 'User changed password via email verification', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 22:00:12', NULL),
(7412, 57, 'Miranda, Kian L', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 22:00:13', NULL),
(7413, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: mirandakianandrei25@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-24 22:00:20', NULL),
(7414, 57, 'Miranda, Kian L', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 22:00:28', NULL),
(7415, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 22:08:04', NULL),
(7416, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 22:08:10', NULL),
(7417, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_about', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 22:08:11', NULL),
(7418, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 22:08:12', NULL),
(7419, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 22:08:12', NULL),
(7420, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 22:09:47', NULL),
(7421, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 22:09:49', NULL),
(7422, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 22:09:51', NULL),
(7423, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 22:09:55', NULL),
(7424, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 22:10:01', NULL),
(7425, 57, 'Miranda, Kian L', 'client', 'Password Change', 'Security', 'User changed password via email verification', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-24 22:11:02', NULL),
(7426, 57, 'Miranda, Kian L', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 22:11:03', NULL),
(7427, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: mirandakianandrei25@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-24 22:11:10', NULL),
(7428, 57, 'Miranda, Kian L', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-24 22:11:17', NULL),
(7429, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:06:38', NULL),
(7430, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:06:55', NULL),
(7431, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:10:10', NULL),
(7432, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:10:25', NULL),
(7433, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:15:32', NULL),
(7434, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: add_user', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:16:24', NULL),
(7435, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Create', 'User Management', 'Created new employee account: Juan, Cruz II (wiseprimo001@gmail.com) - Email sent successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 02:16:33', NULL),
(7436, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:16:33', NULL),
(7437, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:16:34', NULL),
(7438, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:16:51', NULL),
(7439, 60, 'Juan, Cruz II', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:16:59', NULL),
(7440, 60, 'Juan, Cruz II', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:20:11', NULL),
(7441, 60, 'Juan, Cruz II', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:20:17', NULL),
(7442, 60, 'Juan, Cruz II', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:20:28', NULL),
(7443, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:20:38', NULL),
(7444, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:20:42', NULL),
(7445, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:20:55', NULL),
(7446, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Delete', 'User Management', 'Deleted user: Juan, Cruz II (wiseprimo001@gmail.com) - Type: employee', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'high', '2025-10-25 02:20:55', NULL),
(7447, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:20:55', NULL),
(7448, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: add_user', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:21:30', NULL),
(7449, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Create', 'User Management', 'Created new employee account: juan, cruz II (wiseprimo001@gmail.com) - Email sent successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 02:21:40', NULL),
(7450, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:21:40', NULL),
(7451, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:21:41', NULL),
(7452, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:21:47', NULL),
(7453, 62, 'juan, cruz II', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:21:56', NULL),
(7454, 62, 'juan, cruz II', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:22:39', NULL),
(7455, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: mirandakianandrei25@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:22:47', NULL),
(7456, 57, 'Miranda, Kian L', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:22:58', NULL),
(7457, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:23:06', NULL),
(7458, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:23:07', NULL),
(7459, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:23:11', NULL),
(7460, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_about', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:23:12', NULL),
(7461, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:23:18', NULL),
(7462, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:23:19', NULL),
(7463, 57, 'Miranda, Kian L', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:23:44', NULL),
(7464, 62, 'juan, cruz II', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:24:30', NULL),
(7465, 62, 'juan, cruz II', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:27:32', NULL),
(7466, 62, 'juan, cruz II', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:31:04', NULL),
(7467, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: leifopina25@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:31:12', NULL),
(7468, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:31:22', NULL),
(7469, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:31:29', NULL),
(7470, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:31:41', NULL),
(7471, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Delete', 'User Management', 'Deleted user: employee, ire L (nelmiranda145@gmail.com) - Type: employee', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'high', '2025-10-25 02:31:41', NULL),
(7472, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:31:41', NULL),
(7473, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: add_user', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:32:08', NULL),
(7474, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Create', 'User Management', 'Created new employee account: juan, cruz I (nelmiranda145@gmail.com) - Email sent successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 02:32:14', NULL),
(7475, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:32:14', NULL),
(7476, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:32:15', NULL),
(7477, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:32:20', NULL),
(7478, 63, 'juan, cruz I', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:32:48', NULL),
(7479, 63, 'juan, cruz I', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:35:27', NULL),
(7480, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: leifopina25@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:35:35', NULL),
(7481, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:35:40', NULL),
(7482, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:35:43', NULL),
(7483, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:35:58', NULL),
(7484, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Delete', 'User Management', 'Deleted user: juan, cruz II (wiseprimo001@gmail.com) - Type: employee', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'high', '2025-10-25 02:35:58', NULL),
(7485, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:35:58', NULL),
(7486, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: add_user', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:36:48', NULL),
(7487, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Create', 'User Management', 'Created new employee account: juan, cruz II (wiseprimo011@gmail.com) - Email sent successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 02:36:52', NULL),
(7488, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:36:52', NULL),
(7489, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:36:54', NULL),
(7490, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:36:57', NULL),
(7491, 0, 'System', '', 'Invalid Login Attempt', 'Security', 'Login attempt with non-existent email: wiseprimo001@gmail.com', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:37:13', NULL),
(7492, 0, 'System', '', 'Invalid Login Attempt', 'Security', 'Login attempt with non-existent email: wiseprimo001@gmail.com', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:37:24', NULL),
(7493, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:37:33', NULL),
(7494, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:37:36', NULL),
(7495, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:37:44', NULL),
(7496, 64, 'juan, cruz II', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:37:50', NULL),
(7497, 64, 'juan, cruz II', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:39:25', NULL),
(7498, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:39:33', NULL),
(7499, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:39:36', NULL),
(7500, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:39:46', NULL),
(7501, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Delete', 'User Management', 'Deleted user: juan, cruz II (wiseprimo011@gmail.com) - Type: employee', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'high', '2025-10-25 02:39:46', NULL),
(7502, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:39:46', NULL),
(7503, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: add_user', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:40:36', NULL),
(7504, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Create', 'User Management', 'Created new employee account: juan, cruz ii (wiseprimo011@gmail.com) - Email sent successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 02:40:42', NULL),
(7505, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:40:42', NULL),
(7506, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:40:49', NULL),
(7507, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:40:50', NULL),
(7508, 65, 'juan, cruz ii', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:40:56', NULL),
(7509, 65, 'juan, cruz ii', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:42:08', NULL),
(7510, 0, 'System', '', 'Invalid Login Attempt', 'Security', 'Login attempt with non-existent email: wiseprimo001@gmail.com', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:42:19', NULL),
(7511, 0, 'System', '', 'Invalid Login Attempt', 'Security', 'Login attempt with non-existent email: wiseprimo001@gmail.com', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:42:27', NULL),
(7512, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: wiseprimo011@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:42:38', NULL),
(7513, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:42:53', NULL),
(7514, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:42:56', NULL),
(7515, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:43:09', NULL),
(7516, 65, 'juan, cruz ii', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:43:16', NULL),
(7517, 65, 'juan, cruz ii', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:43:26', NULL),
(7518, 65, 'juan, cruz ii', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:43:34', NULL),
(7519, 65, 'juan, cruz ii', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:44:26', NULL),
(7520, 63, 'juan, cruz I', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:44:33', NULL),
(7521, 63, 'juan, cruz I', 'employee', 'Password Change', 'Security', 'User changed password via email verification', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 02:45:05', NULL),
(7522, 63, 'juan, cruz I', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:45:07', NULL),
(7523, 63, 'juan, cruz I', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:45:15', NULL),
(7524, 63, 'juan, cruz I', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:46:28', NULL),
(7525, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: nelmiranda145@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:46:34', NULL),
(7526, 63, 'juan, cruz I', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:46:40', NULL),
(7527, 63, 'juan, cruz I', 'employee', 'Password Change', 'Security', 'User changed password via email verification', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 02:47:19', NULL),
(7528, 63, 'juan, cruz I', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:47:20', NULL),
(7529, 63, 'juan, cruz I', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:47:26', NULL),
(7530, 63, 'juan, cruz I', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:47:32', NULL),
(7531, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: nelmiranda145@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:47:40', NULL),
(7532, 63, 'juan, cruz I', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:47:48', NULL),
(7533, 63, 'juan, cruz I', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:47:52', NULL),
(7534, 0, 'System', '', 'Invalid Login Attempt', 'Security', 'Login attempt with non-existent email: wiseprimo001@gmail.com', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:48:03', NULL),
(7535, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: wiseprimo011@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:48:09', NULL);
INSERT INTO `audit_trail` (`id`, `user_id`, `user_name`, `user_type`, `action`, `module`, `description`, `ip_address`, `user_agent`, `status`, `priority`, `timestamp`, `additional_data`) VALUES
(7536, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: wiseprimo011@gmail.com (Attempt 2/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:48:18', NULL),
(7537, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:48:26', NULL),
(7538, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:48:28', NULL),
(7539, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:48:28', NULL),
(7540, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:48:41', NULL),
(7541, 65, 'juan, cruz ii', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:48:51', NULL),
(7542, 65, 'juan, cruz ii', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:49:26', NULL),
(7543, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:49:36', NULL),
(7544, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:49:41', NULL),
(7545, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: add_user', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:50:29', NULL),
(7546, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Create', 'User Management', 'Created new employee account: juan, cruz II (wiseprimo001@gmail.com) - Email sent successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 02:50:35', NULL),
(7547, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:50:35', NULL),
(7548, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:50:36', NULL),
(7549, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:50:38', NULL),
(7550, 66, 'juan, cruz II', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:50:45', NULL),
(7551, 66, 'juan, cruz II', 'employee', 'Password Change', 'Security', 'User changed password via email verification', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 02:51:37', NULL),
(7552, 66, 'juan, cruz II', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:51:38', NULL),
(7553, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: wiseprimo001@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:51:46', NULL),
(7554, 66, 'juan, cruz II', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:51:55', NULL),
(7555, 66, 'juan, cruz II', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:53:12', NULL),
(7556, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: wiseprimo001@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:53:18', NULL),
(7557, 66, 'juan, cruz II', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:53:25', NULL),
(7558, 66, 'juan, cruz II', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:53:29', NULL),
(7559, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:53:39', NULL),
(7560, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:53:42', NULL),
(7561, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:53:49', NULL),
(7562, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Delete', 'User Management', 'Deleted user: juan, cruz I (nelmiranda145@gmail.com) - Type: employee', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'high', '2025-10-25 02:53:49', NULL),
(7563, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:53:49', NULL),
(7564, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:53:56', NULL),
(7565, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Delete', 'User Management', 'Deleted user: juan, cruz ii (wiseprimo011@gmail.com) - Type: employee', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'high', '2025-10-25 02:53:56', NULL),
(7566, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:53:56', NULL),
(7567, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:54:02', NULL),
(7568, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Delete', 'User Management', 'Deleted user: juan, cruz I (aspifanny228@gmail.com) - Type: attorney', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'high', '2025-10-25 02:54:02', NULL),
(7569, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:54:02', NULL),
(7570, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: add_user', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:54:24', NULL),
(7571, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Create', 'User Management', 'Created new employee account: juan, cruz i (nelmiranda145@gmail.com) - Email sent successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 02:54:29', NULL),
(7572, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:54:29', NULL),
(7573, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:54:30', NULL),
(7574, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:54:32', NULL),
(7575, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: nelmiranda145@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:54:50', NULL),
(7576, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: nelmiranda145@gmail.com (Attempt 2/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:55:01', NULL),
(7577, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:55:15', NULL),
(7578, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:55:16', NULL),
(7579, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:55:27', NULL),
(7580, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: nelmiranda145@gmail.com (Attempt 3/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 02:55:34', NULL),
(7581, 0, 'System', '', 'Account Locked - Password Reset Required', 'Security', 'Account locked for email: nelmiranda145@gmail.com after 4 failed attempts - Password reset required', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'high', '2025-10-25 02:55:43', NULL),
(7582, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:56:12', NULL),
(7583, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:56:14', NULL),
(7584, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:56:23', NULL),
(7585, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Delete', 'User Management', 'Deleted user: juan, cruz i (nelmiranda145@gmail.com) - Type: employee', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'high', '2025-10-25 02:56:23', NULL),
(7586, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:56:23', NULL),
(7587, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: add_user', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:56:46', NULL),
(7588, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Create', 'User Management', 'Created new employee account: juan, cruz I (nelmiranda145@gmail.com) - Email sent successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 02:56:52', NULL),
(7589, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:56:52', NULL),
(7590, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:56:53', NULL),
(7591, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:56:55', NULL),
(7592, 68, 'juan, cruz I', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:57:05', NULL),
(7593, 68, 'juan, cruz I', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:57:15', NULL),
(7594, 68, 'juan, cruz I', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:57:22', NULL),
(7595, 68, 'juan, cruz I', 'employee', 'Password Change', 'Security', 'User changed password via email verification', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 02:58:15', NULL),
(7596, 68, 'juan, cruz I', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:58:17', NULL),
(7597, 68, 'juan, cruz I', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:58:26', NULL),
(7598, 68, 'juan, cruz I', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:59:02', NULL),
(7599, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:59:12', NULL),
(7600, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:59:14', NULL),
(7601, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 02:59:16', NULL),
(7602, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:17:32', NULL),
(7603, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: nelmiranda145@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 04:17:39', NULL),
(7604, 0, 'System', '', 'Invalid Login Attempt', 'Security', 'Login attempt with non-existent email: wiseprimo011@gmail.com', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 04:17:45', NULL),
(7605, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: wiseprimo001@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 04:17:51', NULL),
(7606, 66, 'juan, cruz II', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:17:56', NULL),
(7607, 66, 'juan, cruz II', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:17:58', NULL),
(7608, 66, 'juan, cruz II', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:18:01', NULL),
(7609, 57, 'Miranda, Kian L', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:18:46', NULL),
(7610, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:18:51', NULL),
(7611, 66, 'juan, cruz II', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:18:58', NULL),
(7612, 66, 'juan, cruz II', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:19:03', NULL),
(7613, 66, 'juan, cruz II', 'employee', 'Request Review', 'Communication', 'Request ID: 24 - Action: Approved with attorney assignment', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 04:19:03', NULL),
(7614, 66, 'juan, cruz II', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:19:04', NULL),
(7615, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:19:09', NULL),
(7616, 57, 'Miranda, Kian L', 'client', 'Document Submission', 'Document Generation', 'Submitted jointAffidavitSoloParent document with request ID: DOC_20251025061935_0057_5581', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 04:19:36', NULL),
(7617, 66, 'juan, cruz II', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_request_management', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:19:42', NULL),
(7618, 66, 'juan, cruz II', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:19:45', NULL),
(7619, 66, 'juan, cruz II', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:19:49', NULL),
(7620, 66, 'juan, cruz II', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:20:27', NULL),
(7621, 66, 'juan, cruz II', 'employee', 'Document Approval', 'Document Management', 'Approved document with request ID: DOC_20251025061935_0057_5581 (Type: jointAffidavitSoloParent) for client: Miranda, Kian L', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 04:20:27', NULL),
(7622, 66, 'juan, cruz II', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:20:29', NULL),
(7623, 66, 'juan, cruz II', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:20:34', NULL),
(7624, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: nelmiranda145@gmail.com (Attempt 2/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 04:20:45', NULL),
(7625, 68, 'juan, cruz I', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:20:52', NULL),
(7626, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:27:25', NULL),
(7627, 57, 'Miranda, Kian L', 'client', 'Document Submission', 'Document Generation', 'Submitted jointAffidavitSoloParent document with request ID: DOC_20251025062742_0057_6966', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 04:27:42', NULL),
(7628, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:27:50', NULL),
(7629, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:27:56', NULL),
(7630, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:28:00', NULL),
(7631, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:28:09', NULL),
(7632, 68, 'juan, cruz I', 'employee', 'Document Rejection', 'Document Management', 'Rejected document with request ID: DOC_20251025062742_0057_6966 (Type: jointAffidavitSoloParent) for client: Miranda, Kian L. Reason: asdasdasdasd', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'warning', 'medium', '2025-10-25 04:28:09', NULL),
(7633, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:28:11', NULL),
(7634, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:33:08', NULL),
(7635, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:33:13', NULL),
(7636, 57, 'Miranda, Kian L', 'client', 'Document Submission', 'Document Generation', 'Submitted pwdLoss document with request ID: DOC_20251025063326_0057_8320', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 04:33:26', NULL),
(7637, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:33:30', NULL),
(7638, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:33:33', NULL),
(7639, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:33:35', NULL),
(7640, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:34:55', NULL),
(7641, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:34:56', NULL),
(7642, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:35:00', NULL),
(7643, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:35:01', NULL),
(7644, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:38:18', NULL),
(7645, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:38:19', NULL),
(7646, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:38:36', NULL),
(7647, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:38:40', NULL),
(7648, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:43:56', NULL),
(7649, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:43:58', NULL),
(7650, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:46:26', NULL),
(7651, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:46:27', NULL),
(7652, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:47:04', NULL),
(7653, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:47:08', NULL),
(7654, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:47:47', NULL),
(7655, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:47:50', NULL),
(7656, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:50:15', NULL),
(7657, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:50:21', NULL),
(7658, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:51:32', NULL),
(7659, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:51:33', NULL),
(7660, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:51:44', NULL),
(7661, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:51:46', NULL),
(7662, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:52:30', NULL),
(7663, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:52:32', NULL),
(7664, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:52:41', NULL),
(7665, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:52:42', NULL),
(7666, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:52:50', NULL),
(7667, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:52:51', NULL),
(7668, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:53:08', NULL),
(7669, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:53:09', NULL),
(7670, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:54:34', NULL),
(7671, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:54:36', NULL),
(7672, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:56:10', NULL),
(7673, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:56:12', NULL),
(7674, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:59:55', NULL),
(7675, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 04:59:57', NULL),
(7676, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:00:00', NULL),
(7677, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:00:00', NULL),
(7678, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:00:01', NULL),
(7679, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:00:01', NULL),
(7680, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:00:03', NULL),
(7681, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:00:05', NULL),
(7682, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:01:25', NULL),
(7683, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:01:27', NULL),
(7684, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:01:29', NULL),
(7685, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:01:31', NULL),
(7686, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:01:44', NULL),
(7687, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:01:46', NULL),
(7688, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:01:58', NULL),
(7689, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:02:00', NULL),
(7690, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:02:03', NULL),
(7691, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:02:04', NULL),
(7692, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:02:18', NULL),
(7693, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:02:18', NULL),
(7694, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:02:43', NULL),
(7695, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:02:45', NULL),
(7696, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:02:56', NULL),
(7697, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:02:57', NULL),
(7698, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:05:39', NULL),
(7699, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:05:41', NULL),
(7700, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:06:05', NULL),
(7701, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:06:06', NULL),
(7702, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:06:57', NULL),
(7703, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:06:59', NULL),
(7704, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:07:20', NULL),
(7705, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:07:22', NULL),
(7706, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:07:25', NULL),
(7707, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:07:27', NULL),
(7708, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:08:07', NULL),
(7709, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:08:08', NULL),
(7710, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:08:15', NULL);
INSERT INTO `audit_trail` (`id`, `user_id`, `user_name`, `user_type`, `action`, `module`, `description`, `ip_address`, `user_agent`, `status`, `priority`, `timestamp`, `additional_data`) VALUES
(7711, 68, 'juan, cruz I', 'employee', 'Document Rejection', 'Document Management', 'Rejected document with request ID: DOC_20251025063326_0057_8320 (Type: pwdLoss) for client: Miranda, Kian L. Reason: asd', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'warning', 'medium', '2025-10-25 05:08:15', NULL),
(7712, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:08:16', NULL),
(7713, 57, 'Miranda, Kian L', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:08:18', NULL),
(7714, 57, 'Miranda, Kian L', 'client', 'Document Submission', 'Document Generation', 'Submitted pwdLoss document with request ID: DOC_20251025070829_0057_4951', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 05:08:29', NULL),
(7715, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:08:35', NULL),
(7716, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:08:36', NULL),
(7717, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:11:20', NULL),
(7718, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:11:22', NULL),
(7719, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:11:26', NULL),
(7720, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:11:28', NULL),
(7721, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:13:45', NULL),
(7722, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:13:46', NULL),
(7723, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:14:22', NULL),
(7724, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:14:29', NULL),
(7725, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:17:56', NULL),
(7726, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:17:58', NULL),
(7727, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:18:11', NULL),
(7728, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:18:12', NULL),
(7729, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:20:44', NULL),
(7730, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:20:51', NULL),
(7731, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:20:53', NULL),
(7732, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:21:24', NULL),
(7733, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:21:26', NULL),
(7734, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:21:33', NULL),
(7735, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:21:35', NULL),
(7736, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:21:45', NULL),
(7737, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:21:47', NULL),
(7738, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:21:48', NULL),
(7739, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:21:50', NULL),
(7740, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:23:32', NULL),
(7741, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:23:34', NULL),
(7742, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:23:36', NULL),
(7743, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:23:37', NULL),
(7744, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:24:02', NULL),
(7745, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:24:04', NULL),
(7746, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:24:06', NULL),
(7747, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:24:08', NULL),
(7748, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:24:32', NULL),
(7749, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:24:33', NULL),
(7750, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:24:49', NULL),
(7751, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:24:50', NULL),
(7752, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:24:55', NULL),
(7753, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:24:57', NULL),
(7754, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:25:18', NULL),
(7755, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:25:19', NULL),
(7756, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:25:21', NULL),
(7757, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:25:35', NULL),
(7758, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:25:36', NULL),
(7759, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:26:09', NULL),
(7760, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:26:10', NULL),
(7761, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:26:12', NULL),
(7762, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:26:24', NULL),
(7763, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:26:26', NULL),
(7764, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:26:28', NULL),
(7765, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:26:37', NULL),
(7766, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:26:39', NULL),
(7767, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:26:47', NULL),
(7768, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:26:49', NULL),
(7769, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:26:51', NULL),
(7770, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:26:57', NULL),
(7771, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:26:59', NULL),
(7772, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:27:19', NULL),
(7773, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:27:20', NULL),
(7774, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:27:38', NULL),
(7775, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:27:40', NULL),
(7776, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:27:59', NULL),
(7777, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:28:00', NULL),
(7778, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:28:02', NULL),
(7779, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_send_files', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:28:13', NULL),
(7780, 68, 'juan, cruz I', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:28:45', NULL),
(7781, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:28:58', NULL),
(7782, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:29:04', NULL),
(7783, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:29:22', NULL),
(7784, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Delete', 'User Management', 'Deleted user: Miranda, Kian L (mirandakianandrei25@gmail.com) - Type: client', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'high', '2025-10-25 05:29:22', NULL),
(7785, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:29:23', NULL),
(7786, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:29:26', NULL),
(7787, 0, 'System', '', 'Invalid Login Attempt', 'Security', 'Login attempt with non-existent email: mirandakianandrei25@gmail.com', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 05:29:37', NULL),
(7788, 69, 'Miranda, Kian Ligsay', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:32:00', NULL),
(7789, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:32:10', NULL),
(7790, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:42:22', NULL),
(7791, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:43:22', NULL),
(7792, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:43:54', NULL),
(7793, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:44:00', NULL),
(7794, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:46:32', NULL),
(7795, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:46:58', NULL),
(7796, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:47:59', NULL),
(7797, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:49:18', NULL),
(7798, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:54:22', NULL),
(7799, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:54:23', NULL),
(7800, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:54:25', NULL),
(7801, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_about', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:54:26', NULL),
(7802, 69, 'Miranda, Kian Ligsay', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:54:30', NULL),
(7803, 69, 'Miranda, Kian Ligsay', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:54:37', NULL),
(7804, 69, 'Miranda, Kian Ligsay', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:56:53', NULL),
(7805, 69, 'Miranda, Kian Ligsay', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:56:59', NULL),
(7806, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:57:03', NULL),
(7807, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:57:04', NULL),
(7808, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:57:06', NULL),
(7809, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:57:06', NULL),
(7810, 69, 'Miranda, Kian Ligsay', 'client', 'Page Access', 'Page Access', 'Accessed page: client_about', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:57:07', NULL),
(7811, 69, 'Miranda, Kian Ligsay', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:57:13', NULL),
(7812, 69, 'Miranda, Kian Ligsay', 'client', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 05:57:22', NULL),
(7813, 69, 'Miranda, Kian Ligsay', 'client', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:03:12', NULL),
(7814, 0, 'System', '', 'Failed Login Attempt', 'Security', 'Failed login attempt for email: nelmiranda145@gmail.com (Attempt 1/4)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'failed', 'medium', '2025-10-25 06:03:18', NULL),
(7815, 68, 'juan, cruz I', 'employee', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:03:27', NULL),
(7816, 68, 'juan, cruz I', 'employee', 'Page Access', 'Page Access', 'Accessed page: employee_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:03:43', NULL),
(7817, 68, 'juan, cruz I', 'employee', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:03:49', NULL),
(7818, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:04:05', NULL),
(7819, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:05:46', NULL),
(7820, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:05:48', NULL),
(7821, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_schedule', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:05:50', NULL),
(7822, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:05:52', NULL),
(7823, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:05:53', NULL),
(7824, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_clients', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:05:54', NULL),
(7825, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:05:55', NULL),
(7826, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:25:23', NULL),
(7827, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_document_generation', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:25:25', NULL),
(7828, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_managecases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:41:31', NULL),
(7829, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:41:33', NULL),
(7830, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: add_user', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:42:24', NULL),
(7831, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Create', 'User Management', 'Created new attorney account: juan, cruz II (aspifanny228@gmail.com) - Email sent successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'medium', '2025-10-25 06:42:29', NULL),
(7832, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:42:29', NULL),
(7833, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'Page Access', 'Page Access', 'Accessed page: admin_usermanagement', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:42:30', NULL),
(7834, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:42:33', NULL),
(7835, 70, 'juan, cruz II', 'attorney', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:42:40', NULL),
(7836, 70, 'juan, cruz II', 'attorney', 'Page Access', 'Page Access', 'Accessed page: attorney_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:42:59', NULL),
(7837, 70, 'juan, cruz II', 'attorney', 'Page Access', 'Page Access', 'Accessed page: attorney_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:43:01', NULL),
(7838, 70, 'juan, cruz II', 'attorney', 'Page Access', 'Page Access', 'Accessed page: attorney_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:43:03', NULL),
(7839, 70, 'juan, cruz II', 'attorney', 'Page Access', 'Page Access', 'Accessed page: attorney_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:43:08', NULL),
(7840, 70, 'juan, cruz II', 'attorney', 'Page Access', 'Page Access', 'Accessed page: attorney_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:45:23', NULL),
(7841, 70, 'juan, cruz II', 'attorney', 'Page Access', 'Page Access', 'Accessed page: attorney_messages', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:45:31', NULL),
(7842, 70, 'juan, cruz II', 'attorney', 'Page Access', 'Page Access', 'Accessed page: attorney_cases', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:45:34', NULL),
(7843, 70, 'juan, cruz II', 'attorney', 'Page Access', 'Page Access', 'Accessed page: attorney_documents', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 06:45:36', NULL),
(7844, 70, 'juan, cruz II', 'attorney', 'User Logout', 'Authentication', 'User logged out successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 07:34:30', NULL),
(7845, 1, 'Opiña, Leif Laiglon Abriz', 'admin', 'User Login', 'Authentication', 'User logged in successfully', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'success', 'low', '2025-10-25 07:34:47', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `available_colors`
--

CREATE TABLE `available_colors` (
  `id` int(11) NOT NULL,
  `schedule_card_color` varchar(7) NOT NULL,
  `calendar_event_color` varchar(7) NOT NULL,
  `color_name` varchar(50) NOT NULL,
  `is_available` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `case_documents`
--

CREATE TABLE `case_documents` (
  `id` int(11) NOT NULL,
  `case_id` int(11) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `category` varchar(100) NOT NULL,
  `uploaded_by` int(11) NOT NULL,
  `file_size` int(11) NOT NULL,
  `file_type` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `case_schedules`
--

CREATE TABLE `case_schedules` (
  `id` int(11) NOT NULL,
  `case_id` int(11) DEFAULT NULL,
  `attorney_id` int(11) DEFAULT NULL,
  `client_id` int(11) DEFAULT NULL,
  `walkin_client_name` varchar(255) DEFAULT NULL,
  `walkin_client_contact` varchar(50) DEFAULT NULL,
  `type` enum('Hearing','Appointment','Free Legal Advice') NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `created_by_employee_id` int(11) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Scheduled',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_attorney_assignments`
--

CREATE TABLE `client_attorney_assignments` (
  `id` int(11) NOT NULL,
  `conversation_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `attorney_id` int(11) NOT NULL,
  `assigned_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `seen_status` enum('Not Seen','Seen') DEFAULT 'Not Seen'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_attorney_conversations`
--

CREATE TABLE `client_attorney_conversations` (
  `id` int(11) NOT NULL,
  `assignment_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `attorney_id` int(11) NOT NULL,
  `conversation_status` enum('Active','Completed','Closed') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_attorney_messages`
--

CREATE TABLE `client_attorney_messages` (
  `id` int(11) NOT NULL,
  `conversation_id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `sender_type` enum('client','attorney') NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_seen` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_document_generation`
--

CREATE TABLE `client_document_generation` (
  `id` int(11) NOT NULL,
  `request_id` varchar(100) NOT NULL,
  `client_id` int(11) NOT NULL,
  `document_type` varchar(100) NOT NULL,
  `document_data` text NOT NULL,
  `pdf_file_path` varchar(500) DEFAULT NULL,
  `pdf_filename` varchar(255) DEFAULT NULL,
  `status` enum('Pending','Approved','Rejected') DEFAULT 'Pending',
  `rejection_reason` text DEFAULT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `reviewed_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_employee_conversations`
--

CREATE TABLE `client_employee_conversations` (
  `id` int(11) NOT NULL,
  `request_form_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `conversation_status` enum('Active','Completed','Closed') DEFAULT 'Active',
  `concern_identified` tinyint(1) DEFAULT 0,
  `concern_description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_employee_messages`
--

CREATE TABLE `client_employee_messages` (
  `id` int(11) NOT NULL,
  `conversation_id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `sender_type` enum('client','employee') NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_seen` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_messages`
--

CREATE TABLE `client_messages` (
  `id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `recipient_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `sent_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `client_request_form`
--

CREATE TABLE `client_request_form` (
  `id` int(11) NOT NULL,
  `request_id` varchar(50) NOT NULL,
  `client_id` int(11) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `sex` enum('Male','Female') NOT NULL,
  `valid_id_path` varchar(500) NOT NULL,
  `valid_id_filename` varchar(255) NOT NULL,
  `valid_id_front_path` varchar(500) NOT NULL,
  `valid_id_front_filename` varchar(255) NOT NULL,
  `valid_id_back_path` varchar(500) NOT NULL,
  `valid_id_back_filename` varchar(255) NOT NULL,
  `privacy_consent` tinyint(1) NOT NULL DEFAULT 0,
  `concern_description` text DEFAULT NULL,
  `legal_category` varchar(100) DEFAULT NULL,
  `urgency_level` enum('Low','Medium','High','Critical') DEFAULT 'Medium',
  `status` enum('Pending','Approved','Rejected') DEFAULT 'Pending',
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `reviewed_by` int(11) DEFAULT NULL,
  `review_notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `document_requests`
--

CREATE TABLE `document_requests` (
  `id` int(11) NOT NULL,
  `case_id` int(11) NOT NULL,
  `attorney_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `status` enum('Requested','Submitted','Reviewed','Approved','Rejected','Cancelled') DEFAULT 'Requested',
  `attorney_comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `document_request_comments`
--

CREATE TABLE `document_request_comments` (
  `id` int(11) NOT NULL,
  `request_id` int(11) NOT NULL,
  `attorney_id` int(11) NOT NULL,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `document_request_files`
--

CREATE TABLE `document_request_files` (
  `id` int(11) NOT NULL,
  `request_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `efiling_history`
--

CREATE TABLE `efiling_history` (
  `id` int(11) NOT NULL,
  `attorney_id` int(11) NOT NULL,
  `case_id` int(11) DEFAULT NULL,
  `document_category` varchar(50) DEFAULT NULL,
  `file_name` varchar(255) NOT NULL,
  `original_file_name` varchar(255) DEFAULT NULL,
  `stored_file_path` varchar(500) DEFAULT NULL,
  `receiver_email` varchar(255) NOT NULL,
  `message` text DEFAULT NULL,
  `status` enum('Sent','Failed') NOT NULL DEFAULT 'Sent',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `efiling_history`
--

INSERT INTO `efiling_history` (`id`, `attorney_id`, `case_id`, `document_category`, `file_name`, `original_file_name`, `stored_file_path`, `receiver_email`, `message`, `status`, `created_at`) VALUES
(22, 1, NULL, 'Motion', 'Soriano_Petition.pdf', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fb6257318cc5.65589005_Soriano_Petition.pdf', 'mirandakianandrei25@gmail.com', 'asdas', 'Sent', '2025-10-24 11:26:23'),
(23, 1, NULL, 'Motion', 'Soriano_Petition.pdf', 'ASSESSMENT-TASK1.pdf', 'uploads/efiling/ef_68fb62774b0d03.34515914_Soriano_Petition.pdf', 'legalcourt@gmail.com', 'sadsa', 'Sent', '2025-10-24 11:26:53'),
(24, 1, NULL, 'Motion', 'Soriano_Petition.pdf', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fbc8ab9fb5f8.35099173_Soriano_Petition.pdf', 'legalcourt@gmail.com', 'asdas', 'Sent', '2025-10-24 18:43:01'),
(25, 1, NULL, 'Motion', 'Soriano_Petition.pdf', 'ASSESSMENT-TASK1.pdf', 'uploads/efiling/ef_68fbc8eaefdf70.64656469_Soriano_Petition.pdf', 'mirandakianandrei25@gmail.com', 'asdasd', 'Sent', '2025-10-24 18:44:01'),
(26, 1, NULL, 'Motion', 'Soriano_Petition.pdf', 'BSIT_CCS106-Social and Professional Issues (20230529210512).pdf', 'uploads/efiling/ef_68fbc9f2ed84a8.01807781_Soriano_Petition.pdf', 'mirandakianandrei25@gmail.com', 'asd', 'Sent', '2025-10-24 18:48:25'),
(27, 1, NULL, 'Motion', '213124.pdf', 'CCS108-Week-5-Prelim-Project-1.pdf', 'uploads/efiling/ef_68fbca59cf4a89.68227175_213124.pdf', 'mirandakianandrei25@gmail.com', 'sadasd', 'Sent', '2025-10-24 18:50:09'),
(28, 1, NULL, 'Motion', 'asdas.pdf', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fbcb78c0c376.56277299_asdas.pdf', 'mirandakianandrei25@gmail.com', '', 'Sent', '2025-10-24 18:54:53'),
(29, 1, NULL, 'Motion', 'asdas.pdf', 'ASSESSMENT-TASK1.pdf', 'uploads/efiling/ef_68fbcc6be62f41.31303969_asdas.pdf', 'mirandakianandrei25@gmail.com', 'asdas', 'Sent', '2025-10-24 18:58:56'),
(30, 1, NULL, 'Motion', 'sda.pdf', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fbcd33bfd931.43849712_sda.pdf', 'mirandakianandrei25@gmail.com', '', 'Sent', '2025-10-24 19:02:17'),
(31, 1, NULL, 'Motion', 'asdasd.pdf', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fbcda9aa15d5.84468745_asdasd.pdf', 'mirandakianandrei25@gmail.com', '', 'Sent', '2025-10-24 19:04:15'),
(32, 1, NULL, 'Motion', 'asdas.pdf', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fbcddca86466.01697654_asdas.pdf', 'mirandakianandrei25@gmail.com', '', 'Sent', '2025-10-24 19:05:06'),
(33, 1, NULL, 'Motion', 'asdsad.pdf', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fbd3e5651fd8.94138489_asdsad.pdf', 'mirandakianandrei25@gmail.com', '', 'Sent', '2025-10-24 19:30:50'),
(34, 1, NULL, 'Petition', '213124.pdf', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fbd418a6cff5.90687388_213124.pdf', 'mirandakianandrei25@gmail.com', '', 'Sent', '2025-10-24 19:31:41'),
(35, 1, NULL, 'Motion', 'asd.pdf', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fbd44924ac86.58273226_asd.pdf', 'mirandakianandrei25@gmail.com', '', 'Sent', '2025-10-24 19:32:30'),
(36, 1, NULL, 'Motion', 'sda.pdf', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fbd4a0ad0719.85533264_sda.pdf', 'mirandakianandrei25@gmail.com', '', 'Sent', '2025-10-24 19:33:57'),
(37, 1, NULL, 'Motion', 'asdas.pdf', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fbd52212bd57.59775925_asdas.pdf', 'mirandakianandrei25@gmail.com', '', 'Sent', '2025-10-24 19:36:06'),
(38, 1, NULL, 'Motion', 'asdsad.pdf', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fbd5a95a5ca3.14572124_asdsad.pdf', 'mirandakianandrei25@gmail.com', '', 'Sent', '2025-10-24 19:38:21'),
(39, 1, NULL, 'Electronic Filing', 'EF-20251025054342-e3c105', 'Electronic Filing Submission', NULL, 'mirandakianandrei25@gmail.com', 'Electronic filing information submitted', 'Sent', '2025-10-25 03:43:46'),
(40, 1, NULL, 'Electronic Filing', 'EF-20251025054637-d9b581', 'jose-rizal-in-dapitan-21-638.png', 'uploads/efiling/ef_68fc481d9b6fd4.94387230_jose-rizal-in-dapitan-21-638.png', 'mirandakianandrei25@gmail.com', 'Electronic filing with document attachment submitted', 'Sent', '2025-10-25 03:46:43'),
(41, 1, NULL, 'Electronic Filing', 'EF-20251025054928-8de0de', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fc48c8de3618.64154973_PROOFOFMEETING_BIGBOYS3.pdf', 'mirandakianandrei25@gmail.com', 'Electronic filing with document attachment submitted', 'Sent', '2025-10-25 03:49:34'),
(42, 1, NULL, 'Electronic Filing', 'EF-20251025055118-6267cb', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fc49362687b1.67246721_PROOFOFMEETING_BIGBOYS3.pdf', 'mirandakianandrei25@gmail.com', 'Electronic filing with document attachment submitted', 'Sent', '2025-10-25 03:51:23'),
(43, 1, NULL, 'Electronic Filing', 'EF-20251025055857-1c50a5', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fc4b01c525e2.79909846_PROOFOFMEETING_BIGBOYS3.pdf', 'mirandakianandrei25@gmail.com', 'Electronic filing with document attachment submitted', 'Sent', '2025-10-25 03:59:03'),
(44, 1, NULL, 'Electronic Filing', 'EF-20251025060221-d39197', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fc4bcd394a77.28080563_PROOFOFMEETING_BIGBOYS3.pdf', 'mirandakianandrei25@gmail.com', 'Electronic filing with document attachment submitted', 'Sent', '2025-10-25 04:02:27'),
(45, 1, NULL, 'Electronic Filing', 'EF-20251025060456-87a80c', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fc4c687ab805.60573256_PROOFOFMEETING_BIGBOYS3.pdf', 'mirandakianandrei25@gmail.com', 'Electronic filing with document attachment submitted', 'Sent', '2025-10-25 04:05:01'),
(46, 1, NULL, 'Electronic Filing', 'EF-20251025060728-0c2d73', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fc4d00c2f2f9.91815381_PROOFOFMEETING_BIGBOYS3.pdf', 'mirandakianandrei25@gmail.com', 'Electronic filing with document attachment submitted', 'Sent', '2025-10-25 04:07:34'),
(47, 1, NULL, 'Electronic Filing', 'EF-20251025061355-3e62bb', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fc4e83e64ad5.37208308_PROOFOFMEETING_BIGBOYS3.pdf', 'mirandakianandrei25@gmail.com', 'Electronic filing with document attachment submitted', 'Sent', '2025-10-25 04:14:02'),
(48, 1, NULL, 'Electronic Filing', 'EF-20251025082818-2b8f15', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fc6e02b908b7.86332988_PROOFOFMEETING_BIGBOYS3.pdf', 'mirandakianandrei25@gmail.com', 'Electronic filing with document attachment submitted', 'Sent', '2025-10-25 06:28:26'),
(49, 1, NULL, 'Electronic Filing', 'EF-20251025083427-37e784', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fc6f737e7f75.62960428_PROOFOFMEETING_BIGBOYS3.pdf', 'mirandakianandrei25@gmail.com', 'Electronic filing with document attachment submitted', 'Sent', '2025-10-25 06:34:34'),
(50, 70, NULL, 'Electronic Filing', 'EF-20251025092525-53b13c', 'ASSESSMENT-TASK1.pdf', 'uploads/efiling/ef_68fc7b653b2ee5.64994778_ASSESSMENT-TASK1.pdf', 'mirandakianandrei25@gmail.com', 'Electronic filing with document attachment submitted', 'Sent', '2025-10-25 07:25:33'),
(51, 70, NULL, 'Electronic Filing', 'EF-20251025093356-4e911c', 'PROOFOFMEETING_BIGBOYS3.pdf', 'uploads/efiling/ef_68fc7d64e91ad2.15896002_PROOFOFMEETING_BIGBOYS3.pdf', 'mirandakianandrei25@gmail.com', 'Electronic filing with document attachment submitted', 'Sent', '2025-10-25 07:34:04');

-- --------------------------------------------------------

--
-- Table structure for table `employee_documents`
--

CREATE TABLE `employee_documents` (
  `id` int(11) NOT NULL,
  `doc_number` int(11) NOT NULL,
  `book_number` int(11) NOT NULL,
  `document_name` varchar(255) DEFAULT NULL,
  `affidavit_type` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `file_size` bigint(20) DEFAULT NULL,
  `file_type` varchar(50) DEFAULT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `category` varchar(100) NOT NULL,
  `uploaded_by` int(11) NOT NULL,
  `upload_date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee_documents`
--

INSERT INTO `employee_documents` (`id`, `doc_number`, `book_number`, `document_name`, `affidavit_type`, `description`, `file_size`, `file_type`, `file_name`, `file_path`, `category`, `uploaded_by`, `upload_date`) VALUES
(50, 0, 0, '123', '', NULL, 122357, '0', '123.pdf', 'uploads/employee/1761319092_0_123.pdf', 'Law Office Files', 55, '2025-10-24 08:18:12'),
(51, 0, 0, 'asd', '', NULL, NULL, NULL, 'asd.png', 'uploads/employee/1761340888_0_asd.png', 'Law Office Files', 1, '2025-10-24 14:21:28'),
(52, 0, 0, 'asd', '', NULL, NULL, NULL, 'asd.png', 'uploads/employee/1761341662_0_asd.png', 'Law Office Files', 1, '2025-10-24 14:34:22');

-- --------------------------------------------------------

--
-- Table structure for table `employee_document_activity`
--

CREATE TABLE `employee_document_activity` (
  `id` int(11) NOT NULL,
  `document_id` int(11) NOT NULL,
  `action` varchar(50) NOT NULL,
  `user_id` int(11) NOT NULL,
  `form_number` int(11) DEFAULT NULL,
  `file_name` varchar(255) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `user_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_messages`
--

CREATE TABLE `employee_messages` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `recipient_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_read` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_request_reviews`
--

CREATE TABLE `employee_request_reviews` (
  `id` int(11) NOT NULL,
  `request_form_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `action` enum('Approved','Rejected') NOT NULL,
  `review_notes` text DEFAULT NULL,
  `reviewed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `maintenance_settings`
--

CREATE TABLE `maintenance_settings` (
  `id` int(11) NOT NULL,
  `maintenance_mode` tinyint(1) DEFAULT 0,
  `maintenance_message` text DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `maintenance_settings`
--

INSERT INTO `maintenance_settings` (`id`, `maintenance_mode`, `maintenance_message`, `updated_at`) VALUES
(1, 1, 'wait lang ya', '2025-10-25 07:46:32');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `user_type` enum('admin','attorney','client','employee') NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `type` enum('info','success','warning','error') DEFAULT 'info',
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `user_type`, `title`, `message`, `type`, `is_read`, `created_at`) VALUES
(335, 54, 'client', 'Request Approved!', 'Your request has been approved! You can now start messaging with our team and your assigned attorney.', 'success', 0, '2025-10-23 15:15:41'),
(336, 1, 'attorney', 'New Client Assignment', 'You have been assigned to a new client: Miranda, Kian Ligsay. You can now start communicating with them.', 'success', 0, '2025-10-23 15:15:41'),
(337, 54, 'client', 'Document Approved', 'Your Two Disinterested PersonsSoloParent document (Request ID: DOC_20251023172355_0054_9140) has been approved by our legal team. You can now proceed with the next steps.', 'success', 0, '2025-10-23 15:24:40'),
(338, 54, 'client', 'Document Approved', 'Your Two Disinterested PersonsSoloParent document (Request ID: DOC_20251023173431_0054_2288) has been approved by our legal team. You can now proceed with the next steps.', 'success', 0, '2025-10-23 15:34:47'),
(339, 54, 'client', 'Document Approved', 'Your Solo Parent document (Request ID: DOC_20251023173321_0054_8662) has been approved by our legal team. You can now proceed with the next steps.', 'success', 0, '2025-10-23 15:35:09'),
(340, 54, 'client', 'Document Approved', 'Your PWD ID Loss document (Request ID: DOC_20251023183012_0054_4687) has been approved by our legal team. You can now proceed with the next steps.', 'success', 0, '2025-10-23 16:39:08'),
(341, 54, 'client', 'Document Rejected', 'Your Two Disinterested Persons document (Request ID: DOC_20251023184906_0054_8824) has been rejected. Reason: asdas. Please review the requirements and submit a new request if needed.', 'error', 0, '2025-10-23 16:49:18'),
(342, 54, 'client', 'Document Approved', 'Your Sworn Affidavit Of Mother document (Request ID: DOC_20251023190815_0054_9205) has been approved by our legal team. You can now proceed with the next steps.', 'success', 0, '2025-10-23 17:17:08'),
(343, 54, 'client', 'Document Rejected', 'Your PWD ID Loss document (Request ID: DOC_20251024014950_0054_9456) has been rejected. Reason: sdasdasd. Please review the requirements and submit a new request if needed.', 'error', 0, '2025-10-23 23:57:48'),
(344, 54, 'client', 'Document Rejected', 'Your PWD ID Loss document (Request ID: DOC_20251024015835_0054_7284) has been rejected. Reason: sad sadasdas sad asdasdasd asdasd asd asdsadsad sadas asdas asdsad asd asd sad a sdasd  asdasd asdsa dsad sad asda sdas  asd asd sad asd asd asdas das. Please review the requirements and submit a new request if needed.', 'error', 0, '2025-10-24 00:00:25'),
(345, 54, 'client', 'Document Rejected', 'Your PWD ID Loss document (Request ID: DOC_20251024020056_0054_3512) has been rejected. Reason: zcsda. Please review the requirements and submit a new request if needed.', 'error', 0, '2025-10-24 00:02:57'),
(346, 54, 'client', 'Document Rejected', 'Your PWD ID Loss document (Request ID: DOC_20251024020748_0054_1100) has been rejected. Reason: qweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqwqweqwqw. Please review the requirements and submit a new request if needed.', 'error', 0, '2025-10-24 00:11:47'),
(347, 54, 'client', 'Document Approved', 'Your PWD ID Loss document (Request ID: DOC_20251024023400_0054_2307) has been approved by our legal team. You can now proceed with the next steps.', 'success', 0, '2025-10-24 00:34:17'),
(348, 55, 'employee', 'New Client Request', 'Client Miranda, Kian L has submitted a new messaging request (ID: REQ-20251024-0057-6748). Please review and process the request.', 'info', 0, '2025-10-24 13:01:26'),
(349, 55, 'employee', 'New Client Request', 'Client Miranda, Kian L has submitted a new messaging request (ID: REQ-20251024-0057-6628). Please review and process the request.', 'info', 0, '2025-10-24 14:39:01'),
(350, 55, 'employee', 'New Client Request', 'Client Miranda, Kian L has submitted a new messaging request (ID: REQ-20251024-0057-5918). Please review and process the request.', 'info', 0, '2025-10-24 14:41:22'),
(351, 57, 'client', 'Request Approved!', 'Your request has been approved! You can now start messaging with our team and your assigned attorney.', 'success', 0, '2025-10-25 04:19:03'),
(352, 1, 'attorney', 'New Client Assignment', 'You have been assigned to a new client: Miranda, Kian L. You can now start communicating with them.', 'success', 0, '2025-10-25 04:19:03'),
(353, 57, 'client', 'Document Approved', 'Your Two Disinterested PersonsSoloParent document (Request ID: DOC_20251025061935_0057_5581) has been approved by our legal team. You can now proceed with the next steps.', 'success', 0, '2025-10-25 04:20:27'),
(354, 57, 'client', 'Document Rejected', 'Your Two Disinterested PersonsSoloParent document (Request ID: DOC_20251025062742_0057_6966) has been rejected. Reason: asdasdasdasd. Please review the requirements and submit a new request if needed.', 'error', 0, '2025-10-25 04:28:09'),
(355, 57, 'client', 'Document Rejected', 'Your PWD ID Loss document (Request ID: DOC_20251025063326_0057_8320) has been rejected. Reason: asd. Please review the requirements and submit a new request if needed.', 'error', 0, '2025-10-25 05:08:15');

-- --------------------------------------------------------

--
-- Table structure for table `user_colors`
--

CREATE TABLE `user_colors` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `user_type` enum('admin','attorney','client','employee') NOT NULL,
  `schedule_card_color` varchar(7) NOT NULL COMMENT 'Hex color for schedule cards',
  `calendar_event_color` varchar(7) NOT NULL COMMENT 'Hex color for calendar events',
  `color_name` varchar(50) DEFAULT NULL COMMENT 'Human readable color name',
  `is_active` tinyint(1) DEFAULT 1 COMMENT '1 if color is in use, 0 if freed',
  `assigned_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `freed_at` timestamp NULL DEFAULT NULL COMMENT 'When color was freed due to user deletion'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_colors`
--

INSERT INTO `user_colors` (`id`, `user_id`, `user_type`, `schedule_card_color`, `calendar_event_color`, `color_name`, `is_active`, `assigned_at`, `freed_at`) VALUES
(0, 1, 'admin', '#E6B0AA', '#800000', 'Admin Maroon', 1, '2025-10-04 15:44:05', NULL),
(0, 2, 'attorney', '#ADD8E6', '#87CEEB', 'Attorney Sky Blue', 1, '2025-10-04 15:46:15', NULL),
(0, 3, 'attorney', '#90EE90', '#008000', 'Attorney Light Green', 1, '2025-10-04 15:47:36', NULL),
(0, 7, 'attorney', '#ADD8E6', '#87CEEB', 'Attorney Sky Blue', 1, '2025-10-05 06:39:26', NULL),
(0, 8, 'attorney', '#90EE90', '#008000', 'Attorney Light Green', 1, '2025-10-05 06:40:12', NULL),
(0, 12, 'attorney', '#ADD8E6', '#87CEEB', 'Attorney Sky Blue', 1, '2025-10-06 05:54:19', NULL),
(0, 13, 'attorney', '#90EE90', '#008000', 'Attorney Light Green', 1, '2025-10-06 05:55:26', NULL),
(0, 17, 'attorney', '#ADD8E6', '#87CEEB', 'Attorney Sky Blue', 1, '2025-10-07 09:47:14', NULL),
(0, 19, 'attorney', '#90EE90', '#008000', 'Attorney Light Green', 1, '2025-10-07 09:50:58', NULL),
(0, 22, 'attorney', '#ADD8E6', '#87CEEB', 'Attorney Sky Blue', 1, '2025-10-08 01:10:33', NULL),
(0, 23, 'attorney', '#90EE90', '#008000', 'Attorney Light Green', 1, '2025-10-08 01:11:25', NULL),
(0, 1, 'admin', '#E6B0AA', '#800000', 'Admin Maroon', 1, '2025-10-04 15:44:05', NULL),
(0, 2, 'attorney', '#ADD8E6', '#87CEEB', 'Attorney Sky Blue', 1, '2025-10-04 15:46:15', NULL),
(0, 3, 'attorney', '#90EE90', '#008000', 'Attorney Light Green', 1, '2025-10-04 15:47:36', NULL),
(0, 7, 'attorney', '#ADD8E6', '#87CEEB', 'Attorney Sky Blue', 1, '2025-10-05 06:39:26', NULL),
(0, 8, 'attorney', '#90EE90', '#008000', 'Attorney Light Green', 1, '2025-10-05 06:40:12', NULL),
(0, 12, 'attorney', '#ADD8E6', '#87CEEB', 'Attorney Sky Blue', 1, '2025-10-06 05:54:19', NULL),
(0, 13, 'attorney', '#90EE90', '#008000', 'Attorney Light Green', 1, '2025-10-06 05:55:26', NULL),
(0, 17, 'attorney', '#ADD8E6', '#87CEEB', 'Attorney Sky Blue', 1, '2025-10-07 09:47:14', NULL),
(0, 19, 'attorney', '#90EE90', '#008000', 'Attorney Light Green', 1, '2025-10-07 09:50:58', NULL),
(0, 22, 'attorney', '#ADD8E6', '#87CEEB', 'Attorney Sky Blue', 1, '2025-10-08 01:10:33', NULL),
(0, 23, 'attorney', '#90EE90', '#008000', 'Attorney Light Green', 1, '2025-10-08 01:11:25', NULL),
(0, 27, 'attorney', '#ADD8E6', '#87CEEB', 'Attorney Sky Blue', 1, '2025-10-10 16:21:18', NULL),
(0, 28, 'attorney', '#90EE90', '#008000', 'Attorney Light Green', 1, '2025-10-10 18:45:25', NULL),
(0, 35, 'attorney', '#ADD8E6', '#87CEEB', 'Attorney Sky Blue', 1, '2025-10-12 08:40:06', NULL),
(0, 36, 'attorney', '#ADD8E6', '#87CEEB', 'Attorney Sky Blue', 1, '2025-10-14 11:51:36', NULL),
(0, 58, 'attorney', '#ADD8E6', '#87CEEB', 'Attorney Sky Blue', 1, '2025-10-24 20:11:16', NULL),
(0, 70, 'attorney', '#ADD8E6', '#87CEEB', 'Attorney Sky Blue', 1, '2025-10-25 06:42:29', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_form`
--

CREATE TABLE `user_form` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `user_type` enum('admin','attorney','client','employee') DEFAULT 'client',
  `login_attempts` int(11) DEFAULT 0,
  `last_failed_login` timestamp NULL DEFAULT NULL,
  `account_locked` tinyint(1) DEFAULT 0,
  `first_login` tinyint(1) DEFAULT 1,
  `waiver_accepted` tinyint(1) DEFAULT 0,
  `password_changed` tinyint(1) DEFAULT 0,
  `lockout_until` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_form`
--

INSERT INTO `user_form` (`id`, `name`, `profile_image`, `last_login`, `email`, `phone_number`, `password`, `user_type`, `login_attempts`, `last_failed_login`, `account_locked`, `first_login`, `waiver_accepted`, `password_changed`, `lockout_until`, `created_at`, `created_by`) VALUES
(1, 'Opiña, Leif Laiglon Abriz', 'uploads/admin/1_1759828076_093758914f59d137.jpg', '2025-10-25 00:34:47', 'leifopina25@gmail.com', '09283262333', '$2y$10$VFyQmcbe/.cdjVY7DWDxS.40nxC8.wRe7pBFX5zVoYxPHAM2DzrA2', 'admin', 0, NULL, 0, 1, 0, 0, NULL, '2025-10-04 18:16:17', NULL),
(66, 'juan, cruz II', NULL, '2025-10-24 21:17:56', 'wiseprimo001@gmail.com', '09876543211', '$2y$10$./bIxCf3v9uExTT1i02EGeubjO0OPPFb.knnYsfJ8aP.TzQPpFAsG', 'employee', 0, NULL, 0, 0, 0, 0, NULL, '2025-10-25 02:50:35', NULL),
(68, 'juan, cruz I', NULL, '2025-10-24 23:03:27', 'nelmiranda145@gmail.com', '09876543211', '$2y$10$K4zIE3rv/rwTezhERHgpP.eDk0Zs3HqCsa9ib0YX.LRcaUaBGrdge', 'employee', 0, NULL, 0, 0, 0, 0, NULL, '2025-10-25 02:56:52', NULL),
(69, 'Miranda, Kian Ligsay', NULL, '2025-10-24 22:57:22', 'mirandakianandrei25@gmail.com', '09123456789', '$2y$10$i5TNww3VWYZ07rQMo51dWOCEn6HAoxmCb2vG6fJVbqFBu5mAfHCrW', 'client', 0, NULL, 0, 1, 0, 0, NULL, '2025-10-25 05:31:52', NULL),
(70, 'juan, cruz II', NULL, '2025-10-24 23:42:40', 'aspifanny228@gmail.com', '09876543211', '$2y$10$O.eUEHL4D6BUq/2DGpV8O.DGVdM5ImGOwQN7FcjngmzQyogSgffYK', 'attorney', 0, NULL, 0, 1, 0, 0, NULL, '2025-10-25 06:42:29', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_messages`
--
ALTER TABLE `admin_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `admin_id` (`admin_id`),
  ADD KEY `recipient_id` (`recipient_id`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attorney_cases`
--
ALTER TABLE `attorney_cases`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attorney_id` (`attorney_id`),
  ADD KEY `client_id` (`client_id`);

--
-- Indexes for table `attorney_documents`
--
ALTER TABLE `attorney_documents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attorney_document_activity`
--
ALTER TABLE `attorney_document_activity`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attorney_messages`
--
ALTER TABLE `attorney_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `audit_trail`
--
ALTER TABLE `audit_trail`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `timestamp` (`timestamp`);

--
-- Indexes for table `case_documents`
--
ALTER TABLE `case_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `case_id` (`case_id`),
  ADD KEY `uploaded_by` (`uploaded_by`);

--
-- Indexes for table `case_schedules`
--
ALTER TABLE `case_schedules`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `client_attorney_assignments`
--
ALTER TABLE `client_attorney_assignments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `conversation_id` (`conversation_id`),
  ADD KEY `client_id` (`client_id`),
  ADD KEY `attorney_id` (`attorney_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `client_attorney_conversations`
--
ALTER TABLE `client_attorney_conversations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assignment_id` (`assignment_id`),
  ADD KEY `client_id` (`client_id`),
  ADD KEY `attorney_id` (`attorney_id`);

--
-- Indexes for table `client_attorney_messages`
--
ALTER TABLE `client_attorney_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `conversation_id` (`conversation_id`),
  ADD KEY `sender_id` (`sender_id`);

--
-- Indexes for table `client_document_generation`
--
ALTER TABLE `client_document_generation`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `request_id` (`request_id`),
  ADD KEY `idx_client_id` (`client_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_document_type` (`document_type`),
  ADD KEY `idx_submitted_at` (`submitted_at`),
  ADD KEY `reviewed_by` (`reviewed_by`);

--
-- Indexes for table `client_employee_conversations`
--
ALTER TABLE `client_employee_conversations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `request_form_id` (`request_form_id`),
  ADD KEY `client_id` (`client_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `client_employee_messages`
--
ALTER TABLE `client_employee_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `conversation_id` (`conversation_id`),
  ADD KEY `sender_id` (`sender_id`);

--
-- Indexes for table `client_messages`
--
ALTER TABLE `client_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `client_request_form`
--
ALTER TABLE `client_request_form`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `request_id` (`request_id`),
  ADD KEY `client_id` (`client_id`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `efiling_history`
--
ALTER TABLE `efiling_history`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employee_documents`
--
ALTER TABLE `employee_documents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employee_document_activity`
--
ALTER TABLE `employee_document_activity`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employee_messages`
--
ALTER TABLE `employee_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `employee_request_reviews`
--
ALTER TABLE `employee_request_reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `request_form_id` (`request_form_id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `maintenance_settings`
--
ALTER TABLE `maintenance_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `is_read` (`is_read`);

--
-- Indexes for table `user_form`
--
ALTER TABLE `user_form`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_messages`
--
ALTER TABLE `admin_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `attorney_cases`
--
ALTER TABLE `attorney_cases`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `attorney_documents`
--
ALTER TABLE `attorney_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `attorney_document_activity`
--
ALTER TABLE `attorney_document_activity`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `attorney_messages`
--
ALTER TABLE `attorney_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `audit_trail`
--
ALTER TABLE `audit_trail`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7846;

--
-- AUTO_INCREMENT for table `case_documents`
--
ALTER TABLE `case_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `case_schedules`
--
ALTER TABLE `case_schedules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT for table `client_attorney_assignments`
--
ALTER TABLE `client_attorney_assignments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `client_attorney_conversations`
--
ALTER TABLE `client_attorney_conversations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `client_attorney_messages`
--
ALTER TABLE `client_attorney_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `client_document_generation`
--
ALTER TABLE `client_document_generation`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `client_employee_conversations`
--
ALTER TABLE `client_employee_conversations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `client_employee_messages`
--
ALTER TABLE `client_employee_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `client_messages`
--
ALTER TABLE `client_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `client_request_form`
--
ALTER TABLE `client_request_form`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `efiling_history`
--
ALTER TABLE `efiling_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `employee_documents`
--
ALTER TABLE `employee_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `employee_document_activity`
--
ALTER TABLE `employee_document_activity`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `employee_messages`
--
ALTER TABLE `employee_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employee_request_reviews`
--
ALTER TABLE `employee_request_reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `maintenance_settings`
--
ALTER TABLE `maintenance_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=356;

--
-- AUTO_INCREMENT for table `user_form`
--
ALTER TABLE `user_form`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `case_documents`
--
ALTER TABLE `case_documents`
  ADD CONSTRAINT `case_documents_ibfk_1` FOREIGN KEY (`case_id`) REFERENCES `attorney_cases` (`id`),
  ADD CONSTRAINT `case_documents_ibfk_2` FOREIGN KEY (`uploaded_by`) REFERENCES `user_form` (`id`);

--
-- Constraints for table `client_attorney_assignments`
--
ALTER TABLE `client_attorney_assignments`
  ADD CONSTRAINT `client_attorney_assignments_ibfk_1` FOREIGN KEY (`conversation_id`) REFERENCES `client_employee_conversations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `client_attorney_assignments_ibfk_2` FOREIGN KEY (`client_id`) REFERENCES `user_form` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `client_attorney_assignments_ibfk_3` FOREIGN KEY (`employee_id`) REFERENCES `user_form` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `client_attorney_assignments_ibfk_4` FOREIGN KEY (`attorney_id`) REFERENCES `user_form` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `client_attorney_conversations`
--
ALTER TABLE `client_attorney_conversations`
  ADD CONSTRAINT `client_attorney_conversations_ibfk_1` FOREIGN KEY (`assignment_id`) REFERENCES `client_attorney_assignments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `client_attorney_conversations_ibfk_2` FOREIGN KEY (`client_id`) REFERENCES `user_form` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `client_attorney_conversations_ibfk_3` FOREIGN KEY (`attorney_id`) REFERENCES `user_form` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `client_attorney_messages`
--
ALTER TABLE `client_attorney_messages`
  ADD CONSTRAINT `client_attorney_messages_ibfk_1` FOREIGN KEY (`conversation_id`) REFERENCES `client_attorney_conversations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `client_attorney_messages_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `user_form` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `client_document_generation`
--
ALTER TABLE `client_document_generation`
  ADD CONSTRAINT `client_document_generation_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `user_form` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `client_document_generation_ibfk_2` FOREIGN KEY (`reviewed_by`) REFERENCES `user_form` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `client_employee_conversations`
--
ALTER TABLE `client_employee_conversations`
  ADD CONSTRAINT `client_employee_conversations_ibfk_1` FOREIGN KEY (`request_form_id`) REFERENCES `client_request_form` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `client_employee_conversations_ibfk_2` FOREIGN KEY (`client_id`) REFERENCES `user_form` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `client_employee_conversations_ibfk_3` FOREIGN KEY (`employee_id`) REFERENCES `user_form` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `client_employee_messages`
--
ALTER TABLE `client_employee_messages`
  ADD CONSTRAINT `client_employee_messages_ibfk_1` FOREIGN KEY (`conversation_id`) REFERENCES `client_employee_conversations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `client_employee_messages_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `user_form` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `client_request_form`
--
ALTER TABLE `client_request_form`
  ADD CONSTRAINT `client_request_form_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `user_form` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `employee_request_reviews`
--
ALTER TABLE `employee_request_reviews`
  ADD CONSTRAINT `employee_request_reviews_ibfk_1` FOREIGN KEY (`request_form_id`) REFERENCES `client_request_form` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `employee_request_reviews_ibfk_2` FOREIGN KEY (`employee_id`) REFERENCES `user_form` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
