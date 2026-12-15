-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 15, 2026 at 06:40 AM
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
-- Database: `smartattend_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `activity` varchar(255) DEFAULT NULL,
  `ip_address` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `attendance_date` date NOT NULL,
  `check_in` time DEFAULT NULL,
  `check_out` time DEFAULT NULL,
  `status` enum('Present','Absent','Late','Leave') NOT NULL DEFAULT 'Present',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `teacher_id`, `attendance_date`, `check_in`, `check_out`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, '2026-08-08', '09:00:00', '17:00:00', 'Present', '2026-08-08 10:35:47', '2026-08-08 10:37:44');

-- --------------------------------------------------------

--
-- Table structure for table `attendance_settings`
--

CREATE TABLE `attendance_settings` (
  `id` int(11) NOT NULL,
  `school_start_time` time NOT NULL,
  `school_end_time` time NOT NULL,
  `teacher_checkin_time` time NOT NULL,
  `teacher_late_after` time NOT NULL,
  `attendance_mode` enum('Manual','QR','Manual+QR') DEFAULT 'Manual+QR',
  `allow_edit` enum('Yes','No') DEFAULT 'Yes',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance_settings`
--

INSERT INTO `attendance_settings` (`id`, `school_start_time`, `school_end_time`, `teacher_checkin_time`, `teacher_late_after`, `attendance_mode`, `allow_edit`, `created_at`) VALUES
(1, '08:00:00', '15:00:00', '07:45:00', '08:05:00', 'Manual+QR', 'Yes', '2026-08-05 14:15:47');

-- --------------------------------------------------------

--
-- Table structure for table `classes`
--

CREATE TABLE `classes` (
  `id` int(11) NOT NULL,
  `class_name` varchar(30) NOT NULL,
  `section` char(1) NOT NULL,
  `room_no` varchar(20) DEFAULT NULL,
  `class_teacher_id` int(11) DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `classes`
--

INSERT INTO `classes` (`id`, `class_name`, `section`, `room_no`, `class_teacher_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Class 1', 'A', '', 1, 'Active', '2026-08-05 14:07:10', '2026-10-02 15:11:34'),
(3, 'Class 2', 'A', '', 5, 'Active', '2026-08-05 14:07:10', '2026-10-02 15:12:03'),
(5, 'Class 3', 'A', '', 25, 'Active', '2026-08-05 14:07:10', '2026-10-03 12:45:55'),
(7, 'Class 4', 'A', '', 22, 'Active', '2026-08-05 14:07:10', '2026-10-03 12:46:17'),
(9, 'Class 5', 'A', '', 13, 'Active', '2026-08-05 14:07:10', '2026-10-03 12:46:39'),
(10, 'Class 5', 'B', '', 4, 'Active', '2026-08-05 14:07:10', '2026-10-16 10:38:00');

-- --------------------------------------------------------

--
-- Table structure for table `class_timetable`
--

CREATE TABLE `class_timetable` (
  `id` int(11) NOT NULL,
  `teacher_class_subject_id` int(11) NOT NULL,
  `day_of_week` tinyint(4) NOT NULL COMMENT '1=Monday ... 7=Sunday',
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `room_no` varchar(30) DEFAULT NULL,
  `effective_from` date DEFAULT NULL,
  `effective_until` date DEFAULT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Dumping data for table `class_timetable`
--

INSERT INTO `class_timetable` (`id`, `teacher_class_subject_id`, `day_of_week`, `start_time`, `end_time`, `room_no`, `effective_from`, `effective_until`, `status`, `created_at`, `updated_at`) VALUES
(3, 30, 6, '09:00:00', '10:00:00', '-', NULL, NULL, 'Active', '2026-12-12 04:19:49', '2026-12-12 04:19:49'),
(4, 29, 6, '10:00:00', '11:00:00', NULL, NULL, NULL, 'Active', '2026-12-12 04:42:58', '2026-12-12 04:42:58'),
(5, 30, 6, '12:00:00', '13:00:00', NULL, NULL, NULL, 'Active', '2026-12-12 06:39:07', '2026-12-12 06:39:07');

-- --------------------------------------------------------

--
-- Table structure for table `holidays`
--

CREATE TABLE `holidays` (
  `id` int(11) NOT NULL,
  `holiday_name` varchar(100) DEFAULT NULL,
  `holiday_date` date DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `title` varchar(150) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `role` enum('Admin','Teacher','Student','All') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `school_settings`
--

CREATE TABLE `school_settings` (
  `id` int(11) NOT NULL,
  `school_name` varchar(150) NOT NULL,
  `school_code` varchar(20) DEFAULT NULL,
  `principal_name` varchar(100) NOT NULL,
  `address` text DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `pincode` varchar(10) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `website` varchar(100) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `academic_year` varchar(20) DEFAULT NULL,
  `timezone` varchar(50) DEFAULT 'Asia/Kolkata',
  `currency` varchar(10) DEFAULT 'INR',
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `school_settings`
--

INSERT INTO `school_settings` (`id`, `school_name`, `school_code`, `principal_name`, `address`, `city`, `state`, `pincode`, `phone`, `email`, `website`, `logo`, `academic_year`, `timezone`, `currency`, `status`, `created_at`, `updated_at`) VALUES
(1, 'SmartAttend Rural School', 'SRS001', 'Principal Name', 'Village Name', 'Ahmedabad', 'Gujarat', '382715', '9876543210', 'info@smartattend.edu', NULL, NULL, '2026-2027', 'Asia/Kolkata', 'INR', 'Active', '2026-08-05 14:06:38', '2026-08-05 14:06:38');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `school_name` varchar(255) DEFAULT NULL,
  `school_email` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `school_name`, `school_email`, `phone`, `address`, `updated_at`) VALUES
(1, 'My School', 'school@gmail.com', '1234567890', 'My Address', '2026-08-09 08:32:52');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `admission_no` varchar(20) NOT NULL,
  `roll_no` varchar(20) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `dob` date NOT NULL,
  `blood_group` varchar(5) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `qr_token` varchar(100) DEFAULT NULL,
  `qr_image` varchar(255) DEFAULT NULL,
  `class_id` int(11) NOT NULL,
  `parent_name` varchar(100) NOT NULL,
  `parent_phone` varchar(15) NOT NULL,
  `parent_email` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `admission_date` date NOT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `qr_code` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `admission_no`, `roll_no`, `first_name`, `last_name`, `gender`, `dob`, `blood_group`, `photo`, `qr_token`, `qr_image`, `class_id`, `parent_name`, `parent_phone`, `parent_email`, `address`, `admission_date`, `status`, `created_at`, `updated_at`, `qr_code`) VALUES
(1, 'STD000001', '1', 'Rahul', 'Patel', 'Male', '2015-05-12', 'AB+', NULL, '2925a2611e7ebd36e9d0055a1219a0030b812034204b1fcac831150feb33612c', NULL, 1, 'Mahesh Patel', '9876543210', 'mahesh@gmail.com', 'Village Rampur', '2026-08-05', 'Active', '2026-08-05 14:11:46', '2026-09-04 09:04:57', NULL),
(4, 'STD000003', '2', 'Diya', 'Shah', 'Female', '2020-10-03', 'B+', NULL, '3bf157b5e54282691e3693484e613c4356255d71652765f3', NULL, 1, 'Amit Shah', '9876500112', 'parent.class1A.2@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-21 14:27:31', NULL),
(5, 'STD000004', '3', 'Vivaan', 'Shah', 'Male', '2020-10-03', 'O+', NULL, '360df1932406e066d628e10f351bcbaf4f06518079501e8215f0ea256326eb16', NULL, 1, 'Suresh Mehta', '9876500113', 'parent.class1A.3@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-21 14:51:00', NULL),
(6, 'STD000005', '4', 'Anaya', 'Shah', 'Female', '2020-10-03', 'AB+', NULL, '1c2145893c93f238c364b0507b351c7dc76f0f85f7ac9291a38315800a042669', NULL, 1, 'Kiran Joshi', '9876500114', 'parent.class1A.4@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-21 14:51:00', NULL),
(10, 'STD000009', '1', 'Aarav', 'Mehta', 'Male', '2019-10-03', 'A+', NULL, 'df475700325dd8aa644af9d03d88dca2cc8ae6ee2332a57d120a596af4f3a6fe', NULL, 3, 'Rajesh Patel', '9876500211', 'parent.class2A.1@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-16 10:34:29', NULL),
(11, 'STD000010', '2', 'Diya', 'Mehta', 'Female', '2019-10-03', 'B+', NULL, '356a0af5808a07c4aee982bc271b1312e6c98bde70a0386653ec626cbb26c399', NULL, 3, 'Amit Shah', '9876500212', 'parent.class2A.2@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-21 14:52:16', NULL),
(12, 'STD000011', '3', 'Vivaan', 'Mehta', 'Male', '2019-10-03', 'O+', NULL, '7092df933f2e40277114f209736cf50d205347ba64268570', NULL, 3, 'Suresh Mehta', '9876500213', 'parent.class2A.3@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-21 08:05:41', NULL),
(13, 'STD000012', '4', 'Anaya', 'Mehta', 'Female', '2019-10-03', 'AB+', NULL, '3aa6012e22e481fd666bca430404e8bca2d48e9170423049', NULL, 3, 'Kiran Joshi', '9876500214', 'parent.class2A.4@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-21 08:03:56', NULL),
(18, 'STD000017', '1', 'Aarav', 'Joshi', 'Male', '2018-10-03', 'A+', NULL, '9b28142f5bdce6b788d619b48d46c1b0cbe94b9aab21dac6fcacec6ada5c2085', NULL, 5, 'Rajesh Patel', '9876500311', 'parent.class3A.1@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-21 14:52:36', NULL),
(19, 'STD000018', '2', 'Diya', 'Joshi', 'Female', '2018-10-03', 'B+', NULL, 'fb0f8babf7a792134b2a7054f1af89cbd4617cda6406de7358c65ad9f84a962e', NULL, 5, 'Amit Shah', '9876500312', 'parent.class3A.2@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-21 14:52:36', NULL),
(20, 'STD000019', '3', 'Vivaan', 'Joshi', 'Male', '2018-10-03', 'O+', NULL, 'e725d940461f8a3c471829d42703923771ddc75322343142f33b819aef8e4891', NULL, 5, 'Suresh Mehta', '9876500313', 'parent.class3A.3@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-21 14:52:36', NULL),
(21, 'STD000020', '4', 'Anaya', 'Joshi', 'Female', '2018-10-03', 'AB+', NULL, 'ab91f6e39989601b3b4958851fd99867fb6327f78b8663c47327b0c2891761ee', NULL, 5, 'Kiran Joshi', '9876500314', 'parent.class3A.4@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-21 14:52:36', NULL),
(26, 'STD000025', '1', 'Aarav', 'Patel', 'Male', '2017-10-03', 'A+', NULL, NULL, NULL, 7, 'Rajesh Patel', '9876500411', 'parent.class4A.1@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-03 13:33:55', NULL),
(27, 'STD000026', '2', 'Diya', 'Patel', 'Female', '2017-10-03', 'B+', NULL, NULL, NULL, 7, 'Amit Shah', '9876500412', 'parent.class4A.2@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-03 13:33:55', NULL),
(28, 'STD000027', '3', 'Vivaan', 'Patel', 'Male', '2017-10-03', 'O+', NULL, NULL, NULL, 7, 'Suresh Mehta', '9876500413', 'parent.class4A.3@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-03 13:33:55', NULL),
(29, 'STD000028', '4', 'Anaya', 'Patel', 'Female', '2017-10-03', 'AB+', NULL, NULL, NULL, 7, 'Kiran Joshi', '9876500414', 'parent.class4A.4@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-03 13:33:55', NULL),
(34, 'STD000033', '1', 'Aarav', 'Shah', 'Male', '2016-10-03', 'A+', NULL, NULL, NULL, 9, 'Rajesh Patel', '9876500511', 'parent.class5A.1@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-03 13:33:55', NULL),
(35, 'STD000034', '2', 'Diya', 'Shah', 'Female', '2016-10-03', 'B+', NULL, NULL, NULL, 9, 'Amit Shah', '9876500512', 'parent.class5A.2@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-03 13:33:55', NULL),
(36, 'STD000035', '3', 'Vivaan', 'Shah', 'Male', '2016-10-03', 'O+', NULL, 'a3cfe6bf0944a45d96661ba940910b62aba09f510a7bd5ae1d8a08232a2290c7', NULL, 9, 'Suresh Mehta', '9876500513', 'parent.class5A.3@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-16 10:34:20', NULL),
(37, 'STD000036', '4', 'Anaya', 'Shah', 'Female', '2016-10-03', 'AB+', NULL, NULL, NULL, 9, 'Kiran Joshi', '9876500514', 'parent.class5A.4@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-03 13:33:55', NULL),
(38, 'STD000037', '1', 'Aarav', 'Mehta', 'Male', '2016-10-03', 'A+', NULL, NULL, NULL, 10, 'Rajesh Patel', '9876500521', 'parent.class5B.1@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-03 13:33:55', NULL),
(39, 'STD000038', '2', 'Diya', 'Mehta', 'Female', '2016-10-03', 'B+', NULL, NULL, NULL, 10, 'Amit Shah', '9876500522', 'parent.class5B.2@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-03 13:33:55', NULL),
(40, 'STD000039', '3', 'Vivaan', 'Mehta', 'Male', '2016-10-03', 'O+', NULL, NULL, NULL, 10, 'Suresh Mehta', '9876500523', 'parent.class5B.3@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-03 13:33:55', NULL),
(41, 'STD000040', '4', 'Anaya', 'Mehta', 'Female', '2016-10-03', 'AB+', NULL, 'e52266148fb94bef0b10a01eae54e4ff881e36fee0785796c1f22139dd679a4c', NULL, 10, 'Kiran Joshi', '9876500524', 'parent.class5B.4@example.com', 'Ahmedabad, Gujarat', '2026-10-03', 'Active', '2026-10-03 13:33:55', '2026-10-16 10:34:11', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `student_attendance`
--

CREATE TABLE `student_attendance` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `teacher_class_subject_id` int(11) NOT NULL,
  `timetable_id` int(11) DEFAULT NULL,
  `attendance_date` date NOT NULL,
  `status` enum('Present','Absent','Late','Leave') NOT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `marked_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_attendance`
--

INSERT INTO `student_attendance` (`id`, `student_id`, `teacher_class_subject_id`, `timetable_id`, `attendance_date`, `status`, `remarks`, `marked_by`, `created_at`) VALUES
(11, 6, 29, 4, '2026-12-12', 'Present', NULL, 14, '2026-12-12 04:47:48'),
(12, 5, 29, 4, '2026-12-12', 'Present', NULL, 14, '2026-12-12 04:47:58'),
(13, 1, 29, 4, '2026-12-12', 'Present', NULL, 14, '2026-12-12 04:48:08');

-- --------------------------------------------------------

--
-- Table structure for table `student_attendance_requests`
--

CREATE TABLE `student_attendance_requests` (
  `id` int(11) NOT NULL,
  `session_id` int(11) DEFAULT NULL,
  `student_id` int(11) NOT NULL,
  `teacher_class_subject_id` int(11) NOT NULL,
  `request_date` date NOT NULL,
  `status` enum('Pending','Approved','Rejected','Completed','Expired') NOT NULL DEFAULT 'Pending',
  `approved_by` int(11) DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_attendance_sessions`
--

CREATE TABLE `student_attendance_sessions` (
  `id` int(11) NOT NULL,
  `teacher_class_subject_id` int(11) NOT NULL,
  `timetable_id` int(11) DEFAULT NULL,
  `session_date` date NOT NULL,
  `qr_token` varchar(100) NOT NULL,
  `starts_at` datetime NOT NULL,
  `expires_at` datetime NOT NULL,
  `status` enum('Open','Closed','Expired') NOT NULL DEFAULT 'Open',
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `closed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_attendance_sessions`
--

INSERT INTO `student_attendance_sessions` (`id`, `teacher_class_subject_id`, `timetable_id`, `session_date`, `qr_token`, `starts_at`, `expires_at`, `status`, `created_by`, `created_at`, `closed_at`) VALUES
(13, 30, 3, '2026-12-12', '3e11cc110b54b0232578a6d165e15722cc7f5ce39c73e3b9df5363939d6eee09', '2026-12-12 05:21:08', '2026-12-12 23:59:59', 'Open', 5, '2026-12-12 04:21:08', NULL),
(14, 29, 4, '2026-12-12', 'da23292314122f6307dcf1657f8493874ffc5434e58cce816cec949cf7e1710e', '2026-12-12 05:44:47', '2026-12-12 23:59:59', 'Open', 14, '2026-12-12 04:44:47', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `id` int(11) NOT NULL,
  `subject_name` varchar(100) NOT NULL,
  `subject_code` varchar(20) NOT NULL,
  `class_id` int(11) NOT NULL,
  `teacher_id` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`id`, `subject_name`, `subject_code`, `class_id`, `teacher_id`, `description`, `status`, `created_at`, `updated_at`) VALUES
(1, 'English', 'ENG101', 1, NULL, NULL, 'Active', '2026-08-05 14:09:29', '2026-08-05 14:09:29'),
(2, 'Mathematics', 'MAT101', 1, NULL, NULL, 'Active', '2026-08-05 14:09:29', '2026-08-05 14:09:29'),
(4, 'Hindi', 'HIN101', 1, NULL, NULL, 'Active', '2026-08-05 14:09:29', '2026-08-05 14:09:29'),
(5, 'Gujarati', 'GUJ101', 1, NULL, NULL, 'Active', '2026-08-05 14:09:29', '2026-08-05 14:09:29'),
(6, 'Computer', 'COM101', 1, NULL, NULL, 'Active', '2026-08-05 14:09:29', '2026-08-05 14:09:29'),
(7, 'Drawing', 'DRW101', 1, NULL, NULL, 'Active', '2026-08-05 14:09:29', '2026-08-05 14:09:29'),
(13, 'Environmental Studies', 'EVS101', 1, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(19, 'Computer', 'COM202', 3, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(20, 'Environmental Studies', 'EVS202', 3, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(21, 'Gujarati', 'GUJ202', 3, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(22, 'Hindi', 'HIN202', 3, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(23, 'Mathematics', 'MAT202', 3, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(24, 'English', 'ENG202', 3, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(31, 'Computer', 'COM303', 5, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(32, 'Environmental Studies', 'EVS303', 5, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(33, 'Gujarati', 'GUJ303', 5, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(34, 'Hindi', 'HIN303', 5, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(35, 'Mathematics', 'MAT303', 5, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(36, 'English', 'ENG303', 5, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(43, 'Computer', 'COM404', 7, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(44, 'Environmental Studies', 'EVS404', 7, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(45, 'Gujarati', 'GUJ404', 7, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(46, 'Hindi', 'HIN404', 7, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(47, 'Mathematics', 'MAT404', 7, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(48, 'English', 'ENG404', 7, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(55, 'Computer', 'COM505', 9, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(56, 'Environmental Studies', 'EVS505', 9, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(57, 'Gujarati', 'GUJ505', 9, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(58, 'Hindi', 'HIN505', 9, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(59, 'Mathematics', 'MAT505', 9, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(60, 'English', 'ENG505', 9, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(61, 'Computer', 'COM505', 10, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(62, 'Environmental Studies', 'EVS505', 10, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(63, 'Gujarati', 'GUJ505', 10, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(64, 'Hindi', 'HIN505', 10, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(65, 'Mathematics', 'MAT505', 10, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02'),
(66, 'English', 'ENG505', 10, NULL, NULL, 'Active', '2026-10-05 10:55:02', '2026-10-05 10:55:02');

-- --------------------------------------------------------

--
-- Table structure for table `teachers`
--

CREATE TABLE `teachers` (
  `id` int(11) NOT NULL,
  `teacher_code` varchar(20) NOT NULL,
  `barcode_token` varchar(100) DEFAULT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `dob` date DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `qualification` varchar(100) DEFAULT NULL,
  `experience` int(11) DEFAULT 0,
  `joining_date` date DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `face_image` varchar(255) DEFAULT NULL,
  `face_descriptor` text DEFAULT NULL,
  `qr_image` varchar(255) DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teachers`
--

INSERT INTO `teachers` (`id`, `teacher_code`, `barcode_token`, `first_name`, `last_name`, `gender`, `dob`, `email`, `phone`, `address`, `qualification`, `experience`, `joining_date`, `photo`, `face_image`, `face_descriptor`, `qr_image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'TCH001', 'TCHBAR-TCH001-951274902E11', 'Sarah', 'Johnson', 'Female', '2026-09-02', 'Sara123@gmail.com', '+91 8849156586', '', 'MBA', 5, '2026-09-02', NULL, 'uploads/teachers/faces/teacher_1_30c8244bcf47d9f3.jpg', '[-0.09882698208093643,0.09581508487462997,0.030588679015636444,-0.07760218530893326,-0.05132034793496132,0.032301902770996094,-0.07746823132038116,-0.06954403221607208,0.14959178864955902,-0.15749616920948029,0.14309056103229523,-0.019265560433268547,-0.18583427369594574,-0.08920108526945114,-0.10447423160076141,0.08302213251590729,-0.09398888051509857,-0.1666954904794693,-0.0912277027964592,-0.10229290276765823,-0.03706136718392372,0.07532040774822235,-0.006964662112295628,0.006802155636250973,-0.11005757749080658,-0.38599029183387756,-0.09256329387426376,-0.09353750944137573,-0.004671851173043251,-0.11384271830320358,0.03973155841231346,0.010531900450587273,-0.17252536118030548,0.011629407294094563,-0.05332989618182182,0.05407418683171272,-0.04827403277158737,0.04314800351858139,0.152055561542511,0.06482238322496414,-0.12078601866960526,0.013246806338429451,0.029608484357595444,0.33870357275009155,0.1969066709280014,0.10067099332809448,0.010637590661644936,-0.05350647494196892,0.07620066404342651,-0.19687342643737793,0.04600200802087784,0.1494617760181427,-0.0009978230809792876,0.03767790645360947,0.08290703594684601,-0.0722254291176796,-0.029311813414096832,0.09196638315916061,-0.12767712771892548,0.08167921751737595,0.0002931786293629557,-0.04035266116261482,-0.07871472835540771,-0.017875364050269127,0.23627176880836487,0.08487558364868164,-0.08206558972597122,-0.15250766277313232,0.19955137372016907,-0.23425652086734772,-0.02890232391655445,0.05429530516266823,-0.052867576479911804,-0.12161732465028763,-0.20638735592365265,0.08307867497205734,0.46665719151496887,0.17355963587760925,-0.09635882824659348,0.05510282143950462,-0.0663134902715683,-0.06376051902770996,0.1143219918012619,0.048057012259960175,-0.10814867913722992,-0.0205722376704216,-0.07289327681064606,0.024640154093503952,0.19535109400749207,0.05590376630425453,-0.05320025980472565,0.13045382499694824,-0.006945346016436815,0.019481824710965157,0.051589857786893845,-0.023407578468322754,-0.1635093092918396,0.02012748271226883,-0.13645946979522705,-0.06217281147837639,0.008112458512187004,-0.04270397126674652,0.015927208587527275,0.09729873389005661,-0.06618250161409378,0.20897486805915833,0.0007391691324301064,-0.035959456115961075,0.01282419078052044,0.12666518986225128,-0.08764223754405975,-0.09185228496789932,0.15449415147304535,-0.18433788418769836,0.1317686289548874,0.11839166283607483,0.05862007290124893,0.1669086217880249,0.1309521198272705,0.1183282807469368,-0.020945386961102486,0.04110797867178917,-0.15000417828559875,-0.08224837481975555,-0.00785877089947462,-0.01564142107963562,0.10836780816316605,0.01063037570565939]', NULL, 'Active', '2026-08-07 14:17:57', '2026-12-11 16:24:25'),
(4, 'TCH002', 'TCHBAR-TCH002-9191BE8DD939', 'priya', 'sharma', 'Female', NULL, NULL, '', '', '0', 0, NULL, NULL, NULL, NULL, NULL, 'Active', '2026-08-09 11:27:14', '2026-09-10 08:07:25'),
(5, 'TCH003', 'TCHBAR-TCH003-6528322955B9', 'Jay', 'Suthar', 'Male', '2004-09-23', 'jaysuthar4589@gmail.com', '+91 8849156586', '', 'MCA', 3, '2024-01-09', NULL, 'uploads/teachers/faces/teacher_5_f7bf6e508ab33177.jpg', '[-0.12004813551902771,0.10255461931228638,0.07015617936849594,-0.004811612423509359,-0.005389882251620293,0.012548201717436314,-0.05818356201052666,-0.11999224871397018,0.15368427336215973,-0.06965794414281845,0.2935740649700165,0.08227881044149399,-0.1785268485546112,-0.2206089049577713,0.06321623921394348,0.10008928924798965,-0.1657000184059143,-0.14932142198085785,-0.10834874957799911,-0.1179681047797203,-0.06175823509693146,0.030503803864121437,0.05986732244491577,0.015606969594955444,-0.12403234094381332,-0.42015644907951355,-0.054199956357479095,-0.13388590514659882,0.061615951359272,-0.06870731711387634,-0.08314979821443558,0.05407629534602165,-0.20977795124053955,-0.035326749086380005,-0.02339944615960121,0.09888151288032532,0.0692041888833046,0.04263431206345558,0.13443371653556824,0.018921056762337685,-0.16069896519184113,0.0065258038230240345,0.03137998282909393,0.20901156961917877,0.25484174489974976,0.016418328508734703,0.046915311366319656,-0.013064755126833916,0.06426718831062317,-0.17286919057369232,0.10283903032541275,0.13816361129283905,0.14017368853092194,0.0429193414747715,0.0548664927482605,-0.18419615924358368,-0.13102403283119202,0.06559468805789948,-0.037638213485479355,0.05363910272717476,-0.01714770495891571,-0.07985948026180267,-0.09115875512361526,-0.024648748338222504,0.21798734366893768,0.11543196439743042,-0.1214052140712738,-0.13734444975852966,0.15893760323524475,-0.11567752808332443,-0.0577348917722702,0.06253449618816376,-0.13310781121253967,-0.11990667879581451,-0.2929760217666626,0.1341726928949356,0.4198284149169922,0.07320094108581543,-0.24861027300357819,0.0025186098646372557,-0.14671900868415833,-0.05167556554079056,-0.0041846525855362415,0.08988665044307709,-0.07220827788114548,0.012185889296233654,-0.10136635601520538,0.009623551741242409,0.1806400716304779,0.07365977764129639,-0.006888139061629772,0.21412447094917297,-0.05979624018073082,0.11417374014854431,0.03141942620277405,0.07470113784074783,-0.06070337072014809,-0.0024476938415318727,-0.09923820197582245,-0.05022536590695381,0.03976963087916374,-0.09836943447589874,-0.013787854462862015,0.09057281911373138,-0.1809505969285965,0.13935506343841553,0.019721200689673424,0.0461886040866375,0.09393132477998734,0.08970510959625244,0.01136723067611456,-0.08845320343971252,0.14589270949363708,-0.2371058613061905,0.21342195570468903,0.20502501726150513,0.03500206768512726,0.19389759004116058,0.06469789892435074,0.13467298448085785,-0.018600694835186005,-0.020641138777136803,-0.15022996068000793,-0.05503853037953377,-0.016017209738492966,-0.07206874340772629,-0.008362787775695324,0.07390285283327103]', NULL, 'Active', '2026-09-02 19:40:32', '2026-12-12 06:37:43'),
(6, 'TCH004', 'TCHBAR-TCH004-52CFA4E5358A', 'Neha', 'Shah', 'Female', '1994-11-29', 'neha.shah@gmail.com', '9000000007', 'Vadodara, Gujarat', 'M.Sc, B.Ed', 5, '2026-06-04', NULL, NULL, NULL, NULL, 'Active', '2026-10-02 15:28:23', '2026-10-05 10:10:43'),
(7, 'TCH005', 'TCHBAR-TCH005-C4DCB3D17A01', 'Karan', 'Desai', 'Male', '1989-03-18', 'karan.desai@example.com', '9000000008', 'Surat, Gujarat', 'M.A, B.Ed', 7, '2026-12-07', NULL, NULL, NULL, NULL, 'Active', '2026-10-02 15:30:54', '2026-10-03 12:52:10'),
(8, 'TCH006', NULL, 'Anjali', 'Joshi', 'Female', '1990-07-12', 'anjali.joshi@gmail.com', '9000000009', 'Rajkot,Gujrat', 'M.Sc, B.Ed', 6, '2026-06-06', NULL, NULL, NULL, NULL, 'Active', '2026-10-02 15:33:54', '2026-10-02 15:33:54'),
(9, 'TCH010', NULL, 'Riya', 'Trivedi', 'Female', '1992-04-16', 'riya.trivedi@example.com', '9000000010', 'Ahmedabad, Gujarat', 'M.A, B.Ed', 5, '2026-06-07', NULL, NULL, NULL, NULL, 'Active', '2026-10-03 12:25:43', '2026-10-03 12:25:43'),
(11, 'TCH012', NULL, 'Pooja', 'Joshi', 'Female', '1994-01-12', 'pooja.joshi@example.com', '9000000012', 'Vadodara, Gujarat', 'B.A, B.Ed', 4, '2026-06-09', NULL, NULL, NULL, NULL, 'Active', '2026-10-03 12:25:43', '2026-10-03 12:25:43'),
(12, 'TCH013', NULL, 'Harsh', 'Patel', 'Male', '1985-12-08', 'harsh.patel@example.com', '9000000013', 'Surat, Gujarat', 'M.Com, B.Ed', 11, '2026-06-10', NULL, NULL, NULL, NULL, 'Active', '2026-10-03 12:25:43', '2026-10-03 12:25:43'),
(13, 'TCH014', NULL, 'Meera', 'Desai', 'Female', '1990-06-25', 'meera.desai@example.com', '9000000014', 'Rajkot, Gujarat', 'M.Sc, B.Ed', 7, '2026-06-11', NULL, NULL, NULL, NULL, 'Active', '2026-10-03 12:25:43', '2026-10-03 12:25:43'),
(21, 'TCH016', NULL, 'Sonal', 'Parikh', 'Female', '1992-03-15', 'sonal.parikh@example.com', '9000000016', 'Ahmedabad, Gujarat', 'M.Sc, B.Ed', 6, '2026-06-13', NULL, NULL, NULL, NULL, 'Active', '2026-10-03 12:29:33', '2026-10-03 12:29:33'),
(23, 'TCH018', NULL, 'Kavita', 'Shah', 'Female', '1991-02-11', 'kavita.shah@example.com', '9000000018', 'Vadodara, Gujarat', 'M.Com, B.Ed', 7, '2026-06-15', NULL, NULL, NULL, NULL, 'Active', '2026-10-03 12:29:33', '2026-10-03 12:29:33'),
(24, 'TCH019', NULL, 'Manish', 'Joshi', 'Male', '1985-10-25', 'manish.joshi@example.com', '9000000019', 'Surat, Gujarat', 'M.Sc, B.Ed', 12, '2026-06-16', NULL, NULL, NULL, NULL, 'Active', '2026-10-03 12:29:33', '2026-10-03 12:29:33'),
(25, 'TCH020', NULL, 'Nisha', 'Mehta', 'Female', '1993-05-09', 'nisha.mehta@example.com', '9000000020', 'Rajkot, Gujarat', 'M.A, B.Ed', 5, '2026-06-17', NULL, NULL, NULL, NULL, 'Active', '2026-10-03 12:29:33', '2026-10-03 12:29:33');

-- --------------------------------------------------------

--
-- Table structure for table `teacher_attendance`
--

CREATE TABLE `teacher_attendance` (
  `id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `attendance_date` date NOT NULL,
  `check_in` time DEFAULT NULL,
  `check_in_latitude` decimal(10,7) DEFAULT NULL,
  `check_in_longitude` decimal(10,7) DEFAULT NULL,
  `check_out` time DEFAULT NULL,
  `check_out_latitude` decimal(10,7) DEFAULT NULL,
  `check_out_longitude` decimal(10,7) DEFAULT NULL,
  `qr_token` varchar(100) DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `status` enum('Present','Late','Absent') DEFAULT 'Present',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teacher_attendance`
--

INSERT INTO `teacher_attendance` (`id`, `teacher_id`, `attendance_date`, `check_in`, `check_in_latitude`, `check_in_longitude`, `check_out`, `check_out_latitude`, `check_out_longitude`, `qr_token`, `verified_at`, `status`, `created_at`) VALUES
(1, 1, '2026-09-02', '15:56:02', 23.0069371, 72.6671473, '19:33:55', NULL, NULL, '64ebe59a6c4e74eb5089671e6951a5c59b879353706f19ec281ad9b217cc31a0', '2026-09-02 15:56:02', 'Present', '2026-09-02 10:26:02'),
(2, 4, '2026-09-02', '22:15:56', 23.0069433, 72.6671919, '01:46:21', NULL, NULL, NULL, '2026-09-03 01:45:56', 'Late', '2026-09-02 20:15:56'),
(3, 1, '2026-09-04', '13:18:17', 23.0069248, 72.6671307, '16:48:26', NULL, NULL, NULL, '2026-09-04 16:48:17', 'Late', '2026-09-04 11:18:17'),
(4, 1, '2026-09-05', '13:39:58', 23.0069193, 72.6671719, '17:10:09', NULL, NULL, NULL, '2026-09-05 17:09:58', 'Late', '2026-09-05 11:39:58'),
(5, 4, '2026-09-05', '14:45:22', 23.0069389, 72.6671805, '18:15:24', NULL, NULL, NULL, '2026-09-05 18:15:22', 'Late', '2026-09-05 12:45:22'),
(6, 5, '2026-09-05', '16:49:38', 23.0071150, 72.6673294, '20:19:44', NULL, NULL, NULL, '2026-09-05 16:49:38', 'Late', '2026-09-05 14:49:38'),
(7, 5, '2026-09-10', '10:14:49', 23.2402211, 72.6550025, '13:45:00', NULL, NULL, NULL, '2026-09-10 10:14:49', 'Late', '2026-09-10 08:14:49'),
(8, 1, '2026-12-11', '17:33:28', 23.2556531, 72.6596355, NULL, NULL, NULL, NULL, '2026-12-11 17:33:28', 'Late', '2026-12-11 16:33:28');

-- --------------------------------------------------------

--
-- Table structure for table `teacher_attendance_tokens`
--

CREATE TABLE `teacher_attendance_tokens` (
  `id` int(11) NOT NULL,
  `qr_token` varchar(100) NOT NULL,
  `otp_code` varchar(10) NOT NULL,
  `expires_at` datetime NOT NULL,
  `is_used` tinyint(1) NOT NULL DEFAULT 0,
  `used_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teacher_attendance_tokens`
--

INSERT INTO `teacher_attendance_tokens` (`id`, `qr_token`, `otp_code`, `expires_at`, `is_used`, `used_at`, `created_by`, `created_at`) VALUES
(1, '020fbb8eed1e7d647a0d4583ee5ebf006f091b974d831a2dea51f930cc46d599', '903478', '2026-09-02 12:00:02', 0, NULL, 2, '2026-09-02 09:58:02'),
(2, '1d6f8cfe720aa69ac2de33da7357bdba8ef3749a08d55c87188e93a6b3d1a996', '853228', '2026-09-02 12:00:29', 0, NULL, 2, '2026-09-02 09:58:29'),
(3, 'd3bbb1192794227a096d3bdbd372d4b499a753e86bb9c8daa44d12d737ce738a', '782844', '2026-09-02 12:23:10', 0, NULL, 2, '2026-09-02 10:21:10'),
(4, '2c7bee59dc1a3fb6ebd5edea56259df60cf651b496e256b306c9775cf3ec986d', '904925', '2026-09-02 12:23:17', 0, NULL, 2, '2026-09-02 10:21:17'),
(5, '78b76518e9e7c4c4400dc49dbc27f007976b02e74fcd5a3ce21bbecaa3258607', '209063', '2026-09-02 12:23:22', 0, NULL, 2, '2026-09-02 10:21:22'),
(6, '64ebe59a6c4e74eb5089671e6951a5c59b879353706f19ec281ad9b217cc31a0', '185198', '2026-09-02 12:26:22', 1, '2026-09-02 15:56:02', 2, '2026-09-02 10:24:22');

-- --------------------------------------------------------

--
-- Table structure for table `teacher_class_subjects`
--

CREATE TABLE `teacher_class_subjects` (
  `id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `academic_year` varchar(20) NOT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teacher_class_subjects`
--

INSERT INTO `teacher_class_subjects` (`id`, `teacher_id`, `class_id`, `subject_id`, `academic_year`, `status`, `created_at`) VALUES
(3, 7, 7, 43, '2026-2027', 'Active', '2026-10-05 11:10:27'),
(8, 8, 1, 1, '2026-2027', 'Active', '2026-10-21 15:07:43'),
(14, 1, 1, 13, '2026-2027', 'Active', '2026-10-21 15:07:43'),
(29, 12, 1, 1, '2026-2027', 'Active', '2026-10-21 15:15:57'),
(30, 5, 1, 13, '2026-2027', 'Active', '2026-10-21 15:15:57'),
(31, 23, 1, 6, '2026-2027', 'Active', '2026-10-21 15:15:57'),
(32, 24, 1, 4, '2026-2027', 'Active', '2026-10-21 15:15:57'),
(33, 13, 1, 7, '2026-2027', 'Active', '2026-10-21 15:15:57'),
(34, 6, 1, 2, '2026-2027', 'Active', '2026-10-21 15:15:57'),
(35, 21, 1, 5, '2026-2027', 'Active', '2026-10-21 15:15:57'),
(36, 5, 3, 19, '2026-2027', 'Active', '2026-10-21 15:16:16'),
(37, 23, 3, 23, '2026-2027', 'Active', '2026-10-21 15:16:16'),
(38, 25, 3, 20, '2026-2027', 'Active', '2026-10-21 15:16:16'),
(39, 11, 3, 22, '2026-2027', 'Active', '2026-10-21 15:16:16'),
(40, 9, 3, 21, '2026-2027', 'Active', '2026-10-21 15:16:16'),
(41, 1, 3, 24, '2026-2027', 'Active', '2026-10-21 15:16:16');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('Admin','Teacher','Student') NOT NULL,
  `teacher_id` int(11) DEFAULT NULL,
  `student_id` int(11) DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `last_login` datetime DEFAULT NULL,
  `remember_token_hash` varchar(255) DEFAULT NULL,
  `remember_token_expires` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `teacher_id`, `student_id`, `status`, `last_login`, `remember_token_hash`, `remember_token_expires`, `created_at`, `updated_at`) VALUES
(2, 'admin1', '$2y$10$xGQb5w4XfLR9yxfYnGllwOUk61.KNT46myBegGRFecR.VD142dAvi', 'Admin', NULL, NULL, 'Active', '2026-09-05 15:52:22', NULL, NULL, '2026-08-05 16:42:44', '2026-09-05 10:22:22'),
(3, 'TCH001', '$2y$10$Rh6LoWxo1K4RzyRHUYO3Y.eTlJF0tJH.I9LgCM96sXU.PprLtDyzq', 'Teacher', 1, NULL, 'Active', NULL, NULL, NULL, '2026-08-05 16:42:44', '2026-09-02 19:59:47'),
(4, 'STD1A1', '$2y$10$vsNZxGOutedGuB7bH4ODp.gT/SbIrE2ce9qgth/sUCs7/Vbaadekm', 'Student', NULL, 1, 'Active', NULL, NULL, NULL, '2026-08-05 16:42:44', '2026-10-20 17:25:51'),
(5, 'TCH003', '$2y$10$qxsBjoeHYGVS5knpFAkLdO/4yQSjFxlxwI9B.T/T0IXKrQnEiTOCe', 'Teacher', 5, NULL, 'Active', NULL, NULL, NULL, '2026-09-02 19:40:32', '2026-09-05 11:55:09'),
(6, 'TCH002', '$2y$10$qfPgBfw1FqoajbhgE/tPAOPUSO03iAZaXTFZCrN4jm2hT.n4hzEGm', 'Teacher', 4, NULL, 'Active', NULL, NULL, NULL, '2026-09-02 19:59:47', '2026-09-02 19:59:47'),
(8, 'TCH004', '$2y$10$LIwdahYY90FRw/RAMZZQkOdQSeSZU85Bt9xXz9.StYkFv7Hi0tZHi', 'Teacher', 6, NULL, 'Active', NULL, NULL, NULL, '2026-10-02 15:28:23', '2026-10-02 15:28:23'),
(9, 'TCH005', '$2y$10$rAZIDTbf8kDpyfvBnIr6tehY4KJiaAlpNKAHGxN.t.DMlxrAKOVxi', 'Teacher', 7, NULL, 'Active', NULL, NULL, NULL, '2026-10-02 15:30:54', '2026-10-02 15:30:54'),
(10, 'TCH006', '$2y$10$kUKlsrnhoSCipqpqsptL8eALrV.Uq64oXnIUGd0BcXxv//9cqhmpW', 'Teacher', 8, NULL, 'Active', NULL, NULL, NULL, '2026-10-02 15:33:54', '2026-10-02 15:33:54'),
(11, 'TCH010', '$2y$12$eVhrs.pJ9IHuJd6pgX5Ma.MV6HbqEl8L4vpoWG8rRnQYcZiQ8Tr3.', 'Teacher', 9, NULL, 'Active', NULL, NULL, NULL, '2026-10-03 12:25:43', '2026-10-03 12:25:43'),
(13, 'TCH012', '$2y$12$8H6g.bBgJGRLEHm.tS.N.uXw8d7R3mUvUG438Xt1Bm48F0xBAxtgm', 'Teacher', 11, NULL, 'Active', NULL, NULL, NULL, '2026-10-03 12:25:43', '2026-10-03 12:25:43'),
(14, 'TCH013', '$2y$12$AjD3R9O.FvsX.L2Q5myWhOv8pT1uCPh3Ma4G8Vh9TjH2KOoHcn06.', 'Teacher', 12, NULL, 'Active', NULL, NULL, NULL, '2026-10-03 12:25:43', '2026-10-03 12:25:43'),
(15, 'TCH014', '$2y$12$x/plAqsopUaHLOskGX2eIuhDfFM7aTCIV47dL0sG7SPiDJitzuRyW', 'Teacher', 13, NULL, 'Active', NULL, NULL, NULL, '2026-10-03 12:25:43', '2026-10-03 12:25:43'),
(18, 'TCH016', '$2y$12$H2dBFO8HjzeBy/fwNRq7GOd9WFA.CfrfIe7gvN2AnGD8jsSYlsRUq', 'Teacher', 21, NULL, 'Active', NULL, NULL, NULL, '2026-10-03 12:29:33', '2026-10-03 12:29:33'),
(20, 'TCH018', '$2y$12$J62ewxiKzuUKsqUNf7PfkeCPNfkYxgIe22FLnEy4h.Jv1b3YteHxC', 'Teacher', 23, NULL, 'Active', NULL, NULL, NULL, '2026-10-03 12:29:33', '2026-10-03 12:29:33'),
(21, 'TCH019', '$2y$12$iSAvlALDkeGv2uAF4Z3Ol.NgUNGTXdzYowLvJe9i1tIgldAs3qgfG', 'Teacher', 24, NULL, 'Active', NULL, NULL, NULL, '2026-10-03 12:29:33', '2026-10-03 12:29:33'),
(22, 'TCH020', '$2y$12$TuxEzOIhmWCinalvn1srWurgp3jBw16TZWUNcZdKYg6gpeW3sbtnm', 'Teacher', 25, NULL, 'Active', NULL, NULL, NULL, '2026-10-03 12:29:33', '2026-10-03 12:29:33'),
(27, 'STD54', '$2y$10$YSGPxYmYZHijBOJwdeEnI.qv4OJi/j6DCLztsLIr4HjS2Vk3rT8pC', 'Student', NULL, 41, 'Active', NULL, NULL, NULL, '2026-10-15 10:19:42', '2026-10-20 16:43:00'),
(28, 'STD43', '$2y$10$jZLXkPxoqnFze/40s7ZJX.pNDZiJp8U58Q9g0LUFH9Y4HWOIbtJDm', 'Student', NULL, 28, 'Active', NULL, NULL, NULL, '2026-10-15 10:35:37', '2026-10-16 09:59:27'),
(29, 'STUD005', '$2y$10$O0RlInuf2bMvkcrOEGfkG.OsYmo4E.ChY36rMeyaVOJMZFEwuX2Wa', 'Student', NULL, 29, 'Active', NULL, NULL, NULL, '2026-10-15 10:35:37', '2026-10-15 10:35:37'),
(30, 'STUD006', '$2y$10$dvqlNZ6nMcJAaMYr01WKB.LW3p8YB7G8ti3p569P99mW/DhMUBQja', 'Student', NULL, 34, 'Active', NULL, NULL, NULL, '2026-10-15 10:35:37', '2026-10-15 10:35:37'),
(31, 'STUD007', '$2y$10$fX1xJAsBOWAfUal4IqUHNeE6aShpqiwFWI/xqUQ63A4mUuwKc7GsC', 'Student', NULL, 35, 'Active', NULL, NULL, NULL, '2026-10-15 10:35:37', '2026-10-15 10:35:37'),
(32, 'STUD008', '$2y$10$EXFyalc561PEb162Mte4P.0AQDAlSCaBMgEeC553ztrv0HMr0htgW', 'Student', NULL, 36, 'Active', NULL, NULL, NULL, '2026-10-15 10:35:37', '2026-10-15 10:35:37'),
(33, 'STUD009', '$2y$10$ee48KX0nYGyeqruZoY4Tdev8SDs5L579/XVu3bMHN4rog9luJU0eG', 'Student', NULL, 37, 'Active', NULL, NULL, NULL, '2026-10-15 10:35:37', '2026-10-15 10:35:37'),
(34, 'STUD010', '$2y$10$BdpvtkQXd1SoQIphdExPKeb/rDSauMSfRKWcMzST3biyJwM.OxBiy', 'Student', NULL, 38, 'Active', NULL, NULL, NULL, '2026-10-15 10:35:37', '2026-10-15 10:35:37'),
(35, 'STD502', '$2y$10$QNyeQESIx1iYHij3seyu9.efH8fKponMBTwrUbT/UrM50F9NOgdlS', 'Student', NULL, 39, 'Active', NULL, NULL, NULL, '2026-10-15 10:35:38', '2026-10-16 10:35:21'),
(36, 'STD503', '$2y$10$BlSUHzUCFgeEeUB.Mp.CXebG7snlpX6t.UdMHFizVmBa6OSqgN3dq', 'Student', NULL, 40, 'Active', NULL, NULL, NULL, '2026-10-15 10:35:38', '2026-10-16 10:35:09'),
(37, 'STD2A4', '$2y$10$iIl8MndSGIShm8nLNgRe3Ouf8guW2Xep3QqACTYLXLsDIt1GmVP.q', 'Student', NULL, 13, 'Active', NULL, NULL, NULL, '2026-10-15 10:48:31', '2026-10-21 08:03:12'),
(38, 'STD42', '$2y$10$peMiafjGYx9yPzuNu5S8qOL3vof6S/W.RJqPbDbi4WFdhpUtn3XV.', 'Student', NULL, 27, 'Active', NULL, NULL, NULL, '2026-10-15 11:03:26', '2026-10-15 11:03:26'),
(39, 'STD41', '$2y$10$jJnXMoNia4P7vE2d9UfmS.SIZJN2xeLQFz5KKqaHMlXGcPfjDR32G', 'Student', NULL, 26, 'Active', NULL, NULL, NULL, '2026-10-15 11:03:39', '2026-10-15 11:03:39'),
(40, 'STD34', '$2y$10$e7H7L0bp7nJnsCSTVvEsreHqRwLnP5Dmmqt7Ehv68bN/Z72YeNSxa', 'Student', NULL, 21, 'Active', NULL, NULL, NULL, '2026-10-15 11:04:02', '2026-10-15 11:04:02'),
(41, 'STD33', '$2y$10$LsLv.KR10gg/6Yy679asH.cty7C8Z63xVNwdF1nUHQs9C8hPXx/4G', 'Student', NULL, 20, 'Active', NULL, NULL, NULL, '2026-10-15 11:04:15', '2026-10-15 11:04:15'),
(42, 'STD32', '$2y$10$8DcQH1MKMkB3jUKc3rNNqeyl.f9UwY.Hr8HrckjnEv23lXt/JBuZa', 'Student', NULL, 19, 'Active', NULL, NULL, NULL, '2026-10-15 11:05:59', '2026-10-15 11:05:59'),
(43, 'STD31', '$2y$10$aKpWdWjhhECtEH3cO2jo.O14vsbmRs5TPohTGKNFeq3N7xVFbLeS6', 'Student', NULL, 18, 'Active', NULL, NULL, NULL, '2026-10-15 11:06:13', '2026-10-15 11:06:13'),
(44, 'STD2A3', '$2y$10$wAsG117SbV/RC3KfMivDOezeMKNkvfv80VlOeHDbr2ZZIEnzk1HDm', 'Student', NULL, 12, 'Active', NULL, NULL, NULL, '2026-10-15 11:06:29', '2026-10-20 17:44:53'),
(45, 'STD1A4', '$2y$10$UIthX9fS/JXodxKAlOzWxO9y/JLel5dImkoRMxtksfe0.IL1mc1Ue', 'Student', NULL, 6, 'Active', NULL, NULL, NULL, '2026-10-16 10:10:45', '2026-12-12 05:08:54'),
(46, 'STD1A3', '$2y$10$IFxDKyy8.hmv83z0bEbUhOty.34k2GVb/.dlp/99NE78tx5/IL4Pe', 'Student', NULL, 5, 'Active', NULL, NULL, NULL, '2026-10-16 10:11:21', '2026-10-20 17:28:38'),
(47, 'STD1A2', '$2y$10$qlhtqH9mZwSvJIm6.DbmuuicW1hZaD0ooNrW/a2Q7vpY9yo9GTWAS', 'Student', NULL, 4, 'Active', NULL, NULL, NULL, '2026-10-16 10:11:44', '2026-10-20 17:28:21'),
(48, 'STD2A2', '$2y$10$QzII6g5gZZ2OIdOGRpIPF.W6/wVfIGx7ZH29Ni8LvZblaM.D/5X4S', 'Student', NULL, 11, 'Active', NULL, NULL, NULL, '2026-10-16 10:34:46', '2026-10-20 17:45:01'),
(49, 'STD2A1', '$2y$10$F.1O3GnxQeNGpzfjZz82wOXO1V0GSPCHxNAHqyQ.Bpfs7yim1yw1O', 'Student', NULL, 10, 'Active', NULL, NULL, NULL, '2026-10-20 17:45:11', '2026-10-20 17:45:37');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_teacher_date` (`teacher_id`,`attendance_date`);

--
-- Indexes for table `attendance_settings`
--
ALTER TABLE `attendance_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `classes`
--
ALTER TABLE `classes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_class_section` (`class_name`,`section`);

--
-- Indexes for table `class_timetable`
--
ALTER TABLE `class_timetable`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_timetable_day_status` (`day_of_week`,`status`),
  ADD KEY `idx_timetable_assignment` (`teacher_class_subject_id`);

--
-- Indexes for table `holidays`
--
ALTER TABLE `holidays`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `school_settings`
--
ALTER TABLE `school_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `school_code` (`school_code`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admission_no` (`admission_no`),
  ADD UNIQUE KEY `qr_token` (`qr_token`),
  ADD KEY `fk_student_class` (`class_id`);

--
-- Indexes for table `student_attendance`
--
ALTER TABLE `student_attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_lecture_attendance` (`student_id`,`timetable_id`,`attendance_date`),
  ADD KEY `fk_sa_assignment` (`teacher_class_subject_id`),
  ADD KEY `fk_sa_user` (`marked_by`);

--
-- Indexes for table `student_attendance_requests`
--
ALTER TABLE `student_attendance_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_student_request` (`student_id`,`request_date`),
  ADD KEY `idx_teacher_subject_request` (`teacher_class_subject_id`,`request_date`),
  ADD KEY `idx_request_status` (`status`),
  ADD KEY `idx_approved_by` (`approved_by`),
  ADD KEY `idx_request_session` (`session_id`);

--
-- Indexes for table `student_attendance_sessions`
--
ALTER TABLE `student_attendance_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_session_qr_token` (`qr_token`),
  ADD KEY `idx_session_assignment_date` (`teacher_class_subject_id`,`session_date`),
  ADD KEY `idx_session_status` (`status`),
  ADD KEY `idx_session_expiry` (`expires_at`),
  ADD KEY `idx_session_created_by` (`created_by`),
  ADD KEY `idx_sas_timetable` (`timetable_id`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_class_subject_code` (`class_id`,`subject_code`);

--
-- Indexes for table `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `teacher_code` (`teacher_code`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `unique_teacher_barcode` (`barcode_token`);

--
-- Indexes for table `teacher_attendance`
--
ALTER TABLE `teacher_attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_teacher_day` (`teacher_id`,`attendance_date`),
  ADD UNIQUE KEY `unique_teacher_attendance` (`teacher_id`,`attendance_date`);

--
-- Indexes for table `teacher_attendance_tokens`
--
ALTER TABLE `teacher_attendance_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_qr_token` (`qr_token`),
  ADD KEY `idx_expires_at` (`expires_at`),
  ADD KEY `idx_otp_code` (`otp_code`);

--
-- Indexes for table `teacher_class_subjects`
--
ALTER TABLE `teacher_class_subjects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_assignment` (`teacher_id`,`class_id`,`subject_id`,`academic_year`),
  ADD KEY `fk_tcs_class` (`class_id`),
  ADD KEY `fk_tcs_subject` (`subject_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `fk_user_teacher` (`teacher_id`),
  ADD KEY `fk_user_student` (`student_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `attendance_settings`
--
ALTER TABLE `attendance_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `classes`
--
ALTER TABLE `classes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `class_timetable`
--
ALTER TABLE `class_timetable`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `holidays`
--
ALTER TABLE `holidays`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `school_settings`
--
ALTER TABLE `school_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT for table `student_attendance`
--
ALTER TABLE `student_attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `student_attendance_requests`
--
ALTER TABLE `student_attendance_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `student_attendance_sessions`
--
ALTER TABLE `student_attendance_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=173;

--
-- AUTO_INCREMENT for table `teachers`
--
ALTER TABLE `teachers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `teacher_attendance`
--
ALTER TABLE `teacher_attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `teacher_attendance_tokens`
--
ALTER TABLE `teacher_attendance_tokens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `teacher_class_subjects`
--
ALTER TABLE `teacher_class_subjects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `fk_attendance_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `class_timetable`
--
ALTER TABLE `class_timetable`
  ADD CONSTRAINT `fk_timetable_assignment` FOREIGN KEY (`teacher_class_subject_id`) REFERENCES `teacher_class_subjects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `fk_student_class` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `student_attendance`
--
ALTER TABLE `student_attendance`
  ADD CONSTRAINT `fk_sa_assignment` FOREIGN KEY (`teacher_class_subject_id`) REFERENCES `teacher_class_subjects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_sa_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_sa_user` FOREIGN KEY (`marked_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_attendance_requests`
--
ALTER TABLE `student_attendance_requests`
  ADD CONSTRAINT `fk_att_req_approved_by` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_att_req_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_att_req_teacher_subject` FOREIGN KEY (`teacher_class_subject_id`) REFERENCES `teacher_class_subjects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_attendance_request_session` FOREIGN KEY (`session_id`) REFERENCES `student_attendance_sessions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `student_attendance_sessions`
--
ALTER TABLE `student_attendance_sessions`
  ADD CONSTRAINT `fk_sas_timetable` FOREIGN KEY (`timetable_id`) REFERENCES `class_timetable` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_session_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_session_teacher_subject` FOREIGN KEY (`teacher_class_subject_id`) REFERENCES `teacher_class_subjects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `subjects`
--
ALTER TABLE `subjects`
  ADD CONSTRAINT `fk_subject_class` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `teacher_attendance`
--
ALTER TABLE `teacher_attendance`
  ADD CONSTRAINT `fk_teacher_att` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `teacher_class_subjects`
--
ALTER TABLE `teacher_class_subjects`
  ADD CONSTRAINT `fk_tcs_class` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_tcs_subject` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_tcs_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_user_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_user_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
