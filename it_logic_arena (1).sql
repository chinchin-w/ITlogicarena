-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 13, 2026 at 06:58 AM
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
-- Database: `it_logic_arena`
--

-- --------------------------------------------------------

--
-- Table structure for table `cheat_logs`
--

CREATE TABLE `cheat_logs` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL,
  `infraction_type` varchar(100) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cheat_logs`
--

INSERT INTO `cheat_logs` (`id`, `username`, `category`, `infraction_type`, `timestamp`) VALUES
(1, 'sheenagwapa', 'Quiz Arena', 'Tab Shifted / Lost Window Focus', '2026-06-02 14:15:33'),
(2, 'sheenagwapa', 'Quiz Arena', 'Tab Shifted / Lost Window Focus', '2026-06-02 14:16:06'),
(3, 'sheenagwapa', 'Quiz Arena', 'Tab Shifted / Lost Window Focus', '2026-06-02 14:16:13'),
(4, 'sheenagwapa', 'Quiz Arena', 'Tab Shifted / Lost Window Focus', '2026-06-02 14:58:19');

-- --------------------------------------------------------

--
-- Table structure for table `game_status`
--

CREATE TABLE `game_status` (
  `id` int(11) NOT NULL DEFAULT 1,
  `pre_game_seconds` int(11) DEFAULT 0,
  `match_seconds` int(11) DEFAULT 0,
  `is_match_running` tinyint(1) DEFAULT 0,
  `is_paused` tinyint(1) DEFAULT 0,
  `is_locked` tinyint(1) DEFAULT 1,
  `current_status` varchar(50) DEFAULT 'No Session Set',
  `category` varchar(50) DEFAULT 'NONE',
  `resume_countdown` int(11) DEFAULT 0,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `total_players_set` int(11) NOT NULL DEFAULT 0,
  `total_players_finished` int(11) NOT NULL DEFAULT 0,
  `total_players` int(11) NOT NULL DEFAULT 0,
  `finished_players` int(11) NOT NULL DEFAULT 0,
  `session_token` varchar(100) DEFAULT 'default_room'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `game_status`
--

INSERT INTO `game_status` (`id`, `pre_game_seconds`, `match_seconds`, `is_match_running`, `is_paused`, `is_locked`, `current_status`, `category`, `resume_countdown`, `updated_at`, `total_players_set`, `total_players_finished`, `total_players`, `finished_players`, `session_token`) VALUES
(1, 0, 72, 1, 0, 0, 'Match In Progress', 'Multiple Choice', 0, '2026-06-13 04:57:22', 2, 0, 0, 0, 'room_1781266613927');

-- --------------------------------------------------------

--
-- Table structure for table `leaderboard`
--

CREATE TABLE `leaderboard` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `score` int(11) NOT NULL,
  `date_played` timestamp NOT NULL DEFAULT current_timestamp(),
  `category` varchar(100) NOT NULL DEFAULT 'Multiple Choice',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `session_token` varchar(255) NOT NULL DEFAULT 'default_room',
  `finished` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `leaderboard`
--

INSERT INTO `leaderboard` (`id`, `username`, `score`, `date_played`, `category`, `created_at`, `session_token`, `finished`) VALUES
(391, 'joredragon', 28, '2026-06-10 10:57:44', 'Multiple Choice', '2026-06-10 10:57:44', 'room_1781006873729', 0),
(393, 'sheenagwapa', 28, '2026-06-10 10:58:46', 'Multiple Choice', '2026-06-10 10:58:46', 'room_1781006873729', 0),
(412, 'admin', 3, '2026-06-10 14:21:32', 'Multiple Choice', '2026-06-10 14:21:32', 'room_1781006873729', 0),
(427, 'sheenagwapa', 10, '2026-06-12 11:04:33', 'Multiple Choice', '2026-06-12 11:04:33', 'default_room', 0);

-- --------------------------------------------------------

--
-- Table structure for table `questions`
--

CREATE TABLE `questions` (
  `id` int(11) NOT NULL,
  `text` text NOT NULL,
  `answer` text NOT NULL,
  `category` varchar(50) NOT NULL,
  `mode` varchar(50) NOT NULL,
  `difficulty` varchar(50) NOT NULL DEFAULT 'Easy',
  `points` int(11) NOT NULL DEFAULT 10,
  `duration` int(11) NOT NULL DEFAULT 30,
  `choices` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`choices`)),
  `isCode` tinyint(1) NOT NULL DEFAULT 0,
  `archived` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `questions`
--

INSERT INTO `questions` (`id`, `text`, `answer`, `category`, `mode`, `difficulty`, `points`, `duration`, `choices`, `isCode`, `archived`, `created_at`, `updated_at`) VALUES
(1, 'What does HTML stand for?', 'HyperText Markup Language', 'Quiz Bowl', 'Solo', 'Easy', 10, 30, '{\"A\": \"HyperText Markup Language\", \"B\": \"HighText Machine Language\", \"C\": \"HyperTabular Mail Language\", \"D\": \"None\"}', 0, 0, '2026-05-30 13:59:08', '2026-05-30 13:59:08'),
(2, '<?php\n$name = \'Sheena\';\n\n____ $name;\n?>', 'echo', 'Missing Code', 'Solo', 'N/A', 15, 30, NULL, 1, 0, '2026-05-30 13:59:08', '2026-05-30 13:59:08'),
(3, 'what is the example of server', 'xampp', 'Quiz Bowl', 'Solo', 'Easy', 10, 30, '{\"A\":\"html\",\"C\":\"xampp\",\"B\":\"css\",\"D\":\"python\"}', 0, 0, '2026-05-30 14:09:19', '2026-05-30 14:10:04'),
(4, 'who is beautiful', 'A', 'Multiple Choice', 'Solo', 'Easy', 10, 10, '{\"A\":\"sheena\",\"C\":\"lea\",\"B\":\"mariel\",\"D\":\"meslyn\"}', 0, 0, '2026-05-31 13:19:02', '2026-06-03 10:22:09'),
(5, 'what is the planet next to earth', 'C', 'Multiple Choice', 'Solo', '', 10, 10, '{\"A\":\"mercury\",\"C\":\"mars\",\"B\":\"venus\",\"D\":\"jupiter\"}', 0, 1, '2026-05-31 13:47:51', '2026-06-03 11:02:08'),
(6, 'what is the main ingredients of mango graham', 'C', 'Multiple Choice', 'Solo', '', 10, 10, '{\"A\":\"crushed graham\",\"C\":\"mango\",\"B\":\"graham\",\"D\":\"evap\"}', 0, 1, '2026-05-31 13:48:49', '2026-06-03 11:02:08'),
(7, 'what is the meaning of UI', 'B', 'Multiple Choice', 'Solo', 'Easy', 5, 10, '{\"A\":\"User Interaction\",\"C\":\"User Intell\",\"B\":\"User Interface\",\"D\":\"User Identification\"}', 0, 0, '2026-06-01 00:40:08', '2026-06-03 10:17:41'),
(8, 'who is the father of IT?', 'C', 'Multiple Choice', 'Solo', 'Easy', 5, 30, '{\"A\":\"Rowie Dela Cruz\",\"C\":\"Raffy Arevalo\",\"B\":\"Niel Alonsagay\",\"D\":\"John Rainer Daisog\"}', 0, 1, '2026-06-01 00:40:08', '2026-06-03 02:40:31'),
(9, '<?php\n_____ \"Hello World\";\n?>', 'echo', 'Fill in the Missing Code', 'Solo', 'N/A', 10, 30, NULL, 1, 0, '2026-06-01 02:51:42', '2026-06-01 02:51:42'),
(10, 'sytscfuygiu4664643{]', 'A', 'Multiple Choice', 'Solo', 'Difficult', 3, 10, '{\"A\":\"4313642w64w27-\",\"C\":\"kdo3yf094r5468\",\"B\":\"2-[e3d80hckebv;rv\\\\\\\\w=dwsw\",\"D\":\"r22354r43f7\\\\\\\\[\"}', 0, 0, '2026-06-01 06:52:00', '2026-06-06 08:11:25'),
(11, 'egadsrfhn', 'A', 'Clincher', 'Solo', 'Easy', 10, 30, '{\"A\":\"kfhmb \",\"C\":\"vjfgn\",\"B\":\"mc vm\",\"D\":\"fbbbb dd\"}', 0, 0, '2026-06-02 07:34:53', '2026-06-02 07:34:53'),
(12, '<?php\n\n_____ welcome($name) {\n    _____ \"Hello, \" . $name;\n}\n\n$user = \"Sheena\";\n\n_____($user);\n\n?>', 'function, echo, welcome', 'Fill in the Missing Code', 'Solo', 'N/A', 10, 50, NULL, 1, 0, '2026-06-02 10:23:42', '2026-06-03 10:18:34'),
(13, 'dbdhbdtgn', 'B', 'Clincher', 'Solo', 'Clincher', 10, 30, '{\"A\":\"fngnr\",\"C\":\"yktkuhgj\",\"B\":\"hyjtiuk\",\"D\":\"gjhjhkuk\"}', 0, 0, '2026-06-02 11:07:05', '2026-06-02 11:07:05'),
(14, 'aweferyy', 'B', 'Clincher', 'Solo', 'Clincher', 10, 30, '{\"A\":\"rhrh\",\"C\":\"grrrreg\",\"B\":\"hrer\",\"D\":\"egggggggggee\"}', 0, 0, '2026-06-02 11:08:49', '2026-06-02 11:08:49'),
(15, 'dwdw____grth____sfeg____', 'ddd|dddd|dddd, , ', 'Fill in the Missing Code', 'Solo', 'N/A', 10, 60, NULL, 1, 0, '2026-06-03 06:49:18', '2026-06-03 10:20:32'),
(16, 'qwewwd', 'A', 'Multiple Choice', 'Solo', 'Average', 10, 10, '{\"A\":\"dddww\",\"C\":\"dwdw\",\"B\":\"dwwdwq\",\"D\":\"dwdwwd\"}', 0, 0, '2026-06-06 08:11:19', '2026-06-06 08:11:19');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','player') NOT NULL DEFAULT 'player',
  `score` int(11) DEFAULT 0,
  `mode` varchar(20) DEFAULT 'Solo',
  `category` varchar(50) DEFAULT 'Multiple Choice',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `archived` tinyint(1) DEFAULT 0,
  `archived_at` datetime DEFAULT NULL,
  `mechanics` text DEFAULT NULL,
  `rules` text DEFAULT NULL,
  `game_sync_status` enum('lobby','playing','finished') NOT NULL DEFAULT 'lobby',
  `completion_time_ms` int(11) DEFAULT NULL,
  `is_logged_in` tinyint(1) NOT NULL DEFAULT 0,
  `last_ping` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `score`, `mode`, `category`, `created_at`, `archived`, `archived_at`, `mechanics`, `rules`, `game_sync_status`, `completion_time_ms`, `is_logged_in`, `last_ping`) VALUES
(1, 'admin', '123', 'admin', 0, 'Solo', 'Multiple Choice', '2026-05-29 13:43:16', 0, NULL, '1. GAME COMPETITIONS: The arena consists of two major competition tracks: a Multiple Choice Quiz Bowl to evaluate theoretical IT knowledge and a Fill-in-the-Missing-Code Challenge to test practical programming skills.\r\n2. COMPETITION MODES: Participants can compete under two distinct formats:\r\n   - Solo Mode: For individual students to test their critical thinking and logic skills.\r\n   - Group Mode: For teams to collaborate and solve challenges together.\r\n3. CENTRALIZED CONTROL: The administrator panel completely controls the flow of the game sessions, authorizing when questions are deployed and managing live participant monitoring.\r\n4. SYSTEM ARCHITECTURE: The game operates entirely in real-time over a web-hosted server environment, syncing client browser responses with a MySQL database using JSON data exchange.\r\n5. INPUT MECHANISM: Participants use standard hardware input (keyboards and mice) via a desktop/laptop web browser interface to interact with code boxes and selection buttons.', '1. ELIGIBILITY & ACCESS: The platform is strictly intended for IT Day activities at Pandan Bay Institute Inc. All users must log in via registered and authenticated accounts provided by the administrator.\r\n2. TIMED SESSIONS: Every game session is strictly bounded by a synchronized countdown timer feature. Answers submitted after the timer reaches zero will not be recorded by the system back-end.\r\n3. AUTOMATED SCORING: Result generation and score computations are entirely automated by the PHP back-end to eliminate manual delays or human scoring errors.\r\n4. LEADERBOARD RANKINGS: Real-time leaderboards are generated instantly. Rankings are dynamically updated based on accuracy and speed, and are viewable by all active participants simultaneously.\r\n5. TECHNICAL LIMITATIONS: The platform does not support offline operation or mobile application integration; a stable internet connection is strictly required. Any system performance interruptions during the event depend on local network infrastructure.', 'playing', NULL, 0, '2026-06-06 07:23:37'),
(2, 'johndoe_24', 'pass123', 'player', 1250, 'Group', 'Multiple Choice', '2026-05-29 13:43:16', 0, NULL, NULL, NULL, 'playing', NULL, 0, '2026-06-06 07:23:37'),
(4, 'sheenagwapa', '12345', 'player', 0, 'Solo', 'Multiple Choice', '2026-05-29 13:46:22', 0, NULL, NULL, NULL, 'playing', NULL, 1, '2026-06-06 07:23:37'),
(5, 'joredragon', '123', 'player', 0, 'Solo', 'Fill in the Missing Code', '2026-06-01 02:12:43', 0, NULL, NULL, NULL, 'playing', NULL, 1, '2026-06-06 07:23:37'),
(6, 'rowie', '12345', 'player', 0, 'Solo', 'Multiple Choice', '2026-06-08 00:56:16', 0, NULL, NULL, NULL, 'lobby', NULL, 0, '2026-06-08 00:56:16');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cheat_logs`
--
ALTER TABLE `cheat_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `game_status`
--
ALTER TABLE `game_status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `leaderboard`
--
ALTER TABLE `leaderboard`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_cat_session` (`username`,`category`,`session_token`);

--
-- Indexes for table `questions`
--
ALTER TABLE `questions`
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
-- AUTO_INCREMENT for table `cheat_logs`
--
ALTER TABLE `cheat_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `leaderboard`
--
ALTER TABLE `leaderboard`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=429;

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
