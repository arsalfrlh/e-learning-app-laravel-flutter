-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 06 Nov 2025 pada 15.25
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_elearning`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `chat_room`
--

CREATE TABLE `chat_room` (
  `id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `chat_room`
--

INSERT INTO `chat_room` (`id`, `sender_id`, `receiver_id`, `created_at`, `updated_at`) VALUES
(1, 1, 6, '2025-11-03 12:46:10', '2025-11-03 12:46:10'),
(3, 1, 7, '2025-11-03 07:33:40', '2025-11-03 07:33:40'),
(4, 5, 1, '2025-11-05 04:47:55', '2025-11-05 04:47:55'),
(5, 5, 6, '2025-11-05 04:48:41', '2025-11-05 04:48:41'),
(6, 5, 7, '2025-11-05 05:38:49', '2025-11-05 05:38:49'),
(7, 5, 8, '2025-11-05 05:38:52', '2025-11-05 05:38:52');

-- --------------------------------------------------------

--
-- Struktur dari tabel `course`
--

CREATE TABLE `course` (
  `id` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `thumbnail` varchar(255) NOT NULL,
  `price` int(11) NOT NULL,
  `status` enum('draft','published','rejected') NOT NULL DEFAULT 'draft',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `course`
--

INSERT INTO `course` (`id`, `id_user`, `title`, `description`, `thumbnail`, `price`, `status`, `created_at`, `updated_at`) VALUES
(19, 6, 'Cara Cepat Belajar Flutter', 'Khursus Cara cepat menguasai Flutter dengan harga terjangkau dan cepat di pahami', '1761746732_flutter.png', 25000, 'published', '2025-10-29 07:05:32', '2025-11-05 06:52:33'),
(26, 7, 'Cara belajar Laravel Denga cepat', 'Kursus pembelajaran mengenai framework laravel dan cepat di pahami', '1762082364_1000198802.jpg', 15000, 'published', '2025-11-02 04:19:24', '2025-11-05 05:35:00');

-- --------------------------------------------------------

--
-- Struktur dari tabel `course_lesson`
--

CREATE TABLE `course_lesson` (
  `id` int(11) NOT NULL,
  `course_section_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content_type` enum('video','document') NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `course_lesson`
--

INSERT INTO `course_lesson` (`id`, `course_section_id`, `title`, `content_type`, `content`, `created_at`, `updated_at`) VALUES
(3, 53, 'Pertemuan 1', 'document', '17617467920_Laporan yayasan.docx', '2025-10-29 07:06:32', '2025-10-29 07:06:32'),
(4, 53, 'Pertemuan 2', 'document', '17617467921_pernyataan.docx', '2025-10-29 07:06:32', '2025-10-29 07:06:32'),
(5, 54, 'Latihan Soal', 'document', '17617467922_pernyataan.docx', '2025-10-29 07:06:32', '2025-11-02 04:16:10'),
(22, 74, 'Pertemuan 1', 'document', '17620824300_Kesimpulan.docx', '2025-11-02 04:20:30', '2025-11-02 04:20:30'),
(23, 75, 'Pertemuan 2', 'document', '17620824301_21-Arya-Wibawa-Atmanegara.pdf', '2025-11-02 04:20:30', '2025-11-02 04:20:30'),
(24, 54, 'Materi Terakhir ', 'video', '17620844390_riki.mp4', '2025-11-02 04:53:59', '2025-11-02 04:53:59');

-- --------------------------------------------------------

--
-- Struktur dari tabel `course_section`
--

CREATE TABLE `course_section` (
  `id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `course_section`
--

INSERT INTO `course_section` (`id`, `course_id`, `title`, `created_at`, `updated_at`) VALUES
(53, 19, 'Bagian 1', '2025-10-29 07:05:50', '2025-10-29 07:05:50'),
(54, 19, 'Bagian 2', '2025-10-29 07:05:50', '2025-11-02 04:16:10'),
(74, 26, 'Bagian 1', '2025-11-02 04:19:39', '2025-11-02 04:19:39'),
(75, 26, 'Bagian 2', '2025-11-02 04:19:39', '2025-11-02 04:19:39');

-- --------------------------------------------------------

--
-- Struktur dari tabel `enrollment`
--

CREATE TABLE `enrollment` (
  `id` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `transaction_id` int(11) NOT NULL,
  `status` enum('active','completed') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `enrollment`
--

INSERT INTO `enrollment` (`id`, `id_user`, `course_id`, `transaction_id`, `status`, `created_at`, `updated_at`) VALUES
(7, 1, 26, 18, 'active', '2025-11-02 05:10:51', '2025-11-02 05:10:51'),
(9, 1, 19, 24, 'active', '2025-11-05 06:51:31', '2025-11-05 06:51:31');

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `message`
--

CREATE TABLE `message` (
  `id` int(11) NOT NULL,
  `chat_id` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `message` text NOT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `status` enum('read','unread') NOT NULL DEFAULT 'unread',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `message`
--

INSERT INTO `message` (`id`, `chat_id`, `id_user`, `message`, `gambar`, `status`, `created_at`, `updated_at`) VALUES
(5, 1, 1, 'Test', NULL, 'read', '2025-11-03 07:49:47', '2025-11-04 03:52:45'),
(6, 1, 1, 'Lihat', '1762181396_flutter.png', 'read', '2025-11-03 07:49:56', '2025-11-04 03:52:45'),
(7, 1, 6, 'APa', NULL, 'read', '2025-11-04 03:52:51', '2025-11-04 06:11:14'),
(8, 4, 5, 'Test', NULL, 'read', '2025-11-05 04:48:01', '2025-11-05 04:57:20'),
(10, 1, 1, 'Test', NULL, 'read', '2025-11-05 06:51:01', '2025-11-05 06:52:59'),
(11, 4, 1, 'Hei', NULL, 'read', '2025-11-05 06:51:50', '2025-11-05 06:52:21'),
(12, 4, 1, 'Look', '1762350715_kingdoom.jpg', 'read', '2025-11-05 06:51:55', '2025-11-05 06:52:21');

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_10_25_113649_create_courses_table', 1),
(5, '2025_10_25_113747_create_course_sections_table', 1),
(6, '2025_10_25_113838_create_course_lessons_table', 1),
(7, '2025_10_25_120215_create_enrollments_table', 1),
(8, '2025_10_25_120859_create_transactions_table', 1),
(9, '2025_10_25_122640_create_personal_access_tokens_table', 2),
(10, '2025_11_03_123401_create_chat_rooms_table', 3),
(11, '2025_11_03_123430_create_messages_table', 3);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'auth-token', '142b7e739c3683a71fc24f2d9c6ed8540f6af8fcd2b3e45b76ec2c16870e860c', '[\"*\"]', '2025-11-04 04:49:17', NULL, '2025-10-25 06:14:50', '2025-11-04 04:49:17'),
(2, 'App\\Models\\User', 1, 'auth-token', '4fe4de4a8cfbfa8daced236c21deb12b023cc43854d2ead05b6f74f3977220b7', '[\"*\"]', NULL, NULL, '2025-10-25 07:26:04', '2025-10-25 07:26:04'),
(3, 'App\\Models\\User', 2, 'auth-token', '57248d57f1b9294cefda1336339f8211e7bc58ffd58ef40764c7238ba354b642', '[\"*\"]', NULL, NULL, '2025-10-25 07:30:45', '2025-10-25 07:30:45'),
(4, 'App\\Models\\User', 3, 'auth-token', '37f69a0a0b1152f0b2f0ee95ce04b0918fbe3793febe2c5ac982022a8b60076c', '[\"*\"]', NULL, NULL, '2025-10-25 07:32:39', '2025-10-25 07:32:39'),
(5, 'App\\Models\\User', 4, 'auth-token', 'ed69f5ac0469ca02a6ad17c3ca7ff8875c42c8f6af839b969e5d2f1e0da30ff5', '[\"*\"]', NULL, NULL, '2025-10-25 07:34:25', '2025-10-25 07:34:25'),
(6, 'App\\Models\\User', 6, 'auth-token', '02e9467557f95a8f5e34133f6c2b8ff5e4df5dfd4c4d779891f94f28d0dd7ea3', '[\"*\"]', '2025-11-05 06:40:22', NULL, '2025-10-26 05:16:59', '2025-11-05 06:40:22'),
(7, 'App\\Models\\User', 6, 'auth-token', 'bd29e930e98cbb5408d54bdff7d8b7d98ae11eb412c0829ee19d6fd9497a52d7', '[\"*\"]', NULL, NULL, '2025-10-26 06:07:51', '2025-10-26 06:07:51'),
(8, 'App\\Models\\User', 6, 'auth-token', '0cc91c4efdbfb53db75a63a4f32eb6243cfcb77a9c5e4f449e44444bbb6f5143', '[\"*\"]', '2025-10-26 06:08:47', NULL, '2025-10-26 06:08:44', '2025-10-26 06:08:47'),
(9, 'App\\Models\\User', 6, 'auth-token', 'a4adb8b3ec42f1e96677f5d7ce123101ce8981e5f0c0619e823ce9f923559291', '[\"*\"]', '2025-10-26 06:10:14', NULL, '2025-10-26 06:10:11', '2025-10-26 06:10:14'),
(10, 'App\\Models\\User', 6, 'auth-token', '7637d5b1b7d307bc6518e11486189c32b7ec838f86c9fe104c8e455d69a603f6', '[\"*\"]', '2025-10-26 06:30:57', NULL, '2025-10-26 06:30:17', '2025-10-26 06:30:57'),
(11, 'App\\Models\\User', 6, 'auth-token', 'b29729ee778ffae8015d09919bfa1e95ae52f311bf9874b30eedba7c4a95cefe', '[\"*\"]', '2025-10-26 06:34:03', NULL, '2025-10-26 06:33:42', '2025-10-26 06:34:03'),
(12, 'App\\Models\\User', 6, 'auth-token', '6fa127175cd930f2bb877affb3c9e121461b7602f4dfab9f31a3eef889d897bd', '[\"*\"]', '2025-10-26 06:41:44', NULL, '2025-10-26 06:40:28', '2025-10-26 06:41:44'),
(13, 'App\\Models\\User', 6, 'auth-token', 'c2c2ade5177045599c4a70ae1c3de238fd4781bae579638f54bb4017f0728ce0', '[\"*\"]', '2025-10-26 06:47:48', NULL, '2025-10-26 06:44:49', '2025-10-26 06:47:48'),
(14, 'App\\Models\\User', 6, 'auth-token', '6e0d22706708e6e886ee01ec3fc460484bea1333a939442bff2c3a2a76f73e0c', '[\"*\"]', '2025-10-27 05:53:02', NULL, '2025-10-27 05:41:44', '2025-10-27 05:53:02'),
(15, 'App\\Models\\User', 5, 'auth-token', '96d48502a8c9c55dad76dede52cce52b448ed0da9bae6f5914c90c32725af3eb', '[\"*\"]', '2025-11-05 06:03:44', NULL, '2025-10-27 05:44:35', '2025-11-05 06:03:44'),
(16, 'App\\Models\\User', 5, 'auth-token', '3c027ca395bae453304e7f576988f7613fd3d7103a309ee3567c15ed71059dfa', '[\"*\"]', '2025-10-27 06:07:56', NULL, '2025-10-27 06:06:58', '2025-10-27 06:07:56'),
(17, 'App\\Models\\User', 5, 'auth-token', '5c4a40d66f353f381df8331360022f927eba70be5881de46c5678688e4d1efc0', '[\"*\"]', '2025-10-27 06:09:32', NULL, '2025-10-27 06:09:24', '2025-10-27 06:09:32'),
(18, 'App\\Models\\User', 5, 'auth-token', '039fbdcb2c7d94e4fde023f7182a7e4cccc9783db2e5c7ae6f64e92cc51b7f8d', '[\"*\"]', '2025-10-27 06:19:25', NULL, '2025-10-27 06:10:42', '2025-10-27 06:19:25'),
(19, 'App\\Models\\User', 1, 'auth-token', '9df8de175175017d3f32831b486b785c78211c84a2d8d061fbf72a838a2279fa', '[\"*\"]', '2025-10-27 06:41:17', NULL, '2025-10-27 06:41:15', '2025-10-27 06:41:17'),
(20, 'App\\Models\\User', 1, 'auth-token', '85bf2c4c765931d81de53d355f364cfa02e049538f7690d237902d6652967cf3', '[\"*\"]', '2025-10-27 06:43:18', NULL, '2025-10-27 06:43:15', '2025-10-27 06:43:18'),
(21, 'App\\Models\\User', 1, 'auth-token', '08a52d558e042014f1208d481e2cec594e3f885bbdb4fc6642de4c62511c4565', '[\"*\"]', '2025-10-27 06:48:32', NULL, '2025-10-27 06:48:30', '2025-10-27 06:48:32'),
(22, 'App\\Models\\User', 6, 'auth-token', 'ded775fdb2b36ed2c0988cdbdfe82f60673e2506590f282c397f94c04f58ef67', '[\"*\"]', '2025-10-27 07:45:50', NULL, '2025-10-27 07:45:47', '2025-10-27 07:45:50'),
(23, 'App\\Models\\User', 6, 'auth-token', 'df1d572bf1718dcc52b198466e874cdb5c170d1341527e5cd784c943b602f846', '[\"*\"]', '2025-10-27 07:47:37', NULL, '2025-10-27 07:47:23', '2025-10-27 07:47:37'),
(24, 'App\\Models\\User', 6, 'auth-token', '03e8f65ea4e1e4a14ecd8f9c7d4c1616fa23c26a5420cc57df95a94f2be72cdc', '[\"*\"]', '2025-10-27 07:51:42', NULL, '2025-10-27 07:48:30', '2025-10-27 07:51:42'),
(25, 'App\\Models\\User', 6, 'auth-token', '231e830841edaa327b889ef3a5c79c902d81bd82640c2bc18259610627e5f8a8', '[\"*\"]', '2025-10-29 05:00:47', NULL, '2025-10-29 04:58:20', '2025-10-29 05:00:47'),
(26, 'App\\Models\\User', 6, 'auth-token', '8d52ddb9566eb9f28c13d36d5b3286900b181467a5f17d86a24bdf3fada14df5', '[\"*\"]', '2025-10-29 05:03:17', NULL, '2025-10-29 05:02:51', '2025-10-29 05:03:17'),
(27, 'App\\Models\\User', 6, 'auth-token', '5a08d21337964786e4eed34728130a45bcfd412ea64004bc57bd7447a8b047b4', '[\"*\"]', '2025-10-29 05:07:18', NULL, '2025-10-29 05:06:40', '2025-10-29 05:07:18'),
(28, 'App\\Models\\User', 6, 'auth-token', '3bc3c16d54546c81f573da69b7bf07982162d53ef491d570945577f704ec35a3', '[\"*\"]', '2025-10-29 05:13:01', NULL, '2025-10-29 05:12:24', '2025-10-29 05:13:01'),
(29, 'App\\Models\\User', 6, 'auth-token', '9d3ff90ec2f508371954876348f02b90988466b679614d6e4919a3345af5eab1', '[\"*\"]', '2025-10-29 05:31:52', NULL, '2025-10-29 05:18:26', '2025-10-29 05:31:52'),
(30, 'App\\Models\\User', 6, 'auth-token', '58ab401284b1640062a8b31e5106cbcdeda422bcfc73dc4bdf788403c9a67c97', '[\"*\"]', '2025-10-29 05:38:43', NULL, '2025-10-29 05:38:17', '2025-10-29 05:38:43'),
(31, 'App\\Models\\User', 6, 'auth-token', 'b4c7fdbe612a191ee67b465e7dff627317031cc72433e3a5ebe6e240f4f3c07b', '[\"*\"]', '2025-10-29 05:55:11', NULL, '2025-10-29 05:52:16', '2025-10-29 05:55:11'),
(32, 'App\\Models\\User', 6, 'auth-token', 'e1bd5c1373f487001682d67dee3addd94f95383dafdcaf35bec5db22bf316797', '[\"*\"]', '2025-10-29 06:12:06', NULL, '2025-10-29 06:02:04', '2025-10-29 06:12:06'),
(33, 'App\\Models\\User', 6, 'auth-token', 'c2d35d5c32517cf8d0e8e7c90c8ece9d220f1e5d12cbd3c4eb72ab398bc488c3', '[\"*\"]', '2025-10-29 06:16:09', NULL, '2025-10-29 06:15:20', '2025-10-29 06:16:09'),
(34, 'App\\Models\\User', 6, 'auth-token', 'a9720055c2531c61215569b39333f116c983d9aa1fd5de09ac01f0a816bddde3', '[\"*\"]', '2025-10-29 06:28:57', NULL, '2025-10-29 06:28:54', '2025-10-29 06:28:57'),
(35, 'App\\Models\\User', 6, 'auth-token', '5873f52a3c1f120d861ab951b458b82c200bc1ebfdb61df6a317c5e71c2e2cd2', '[\"*\"]', '2025-10-29 06:31:35', NULL, '2025-10-29 06:31:32', '2025-10-29 06:31:35'),
(36, 'App\\Models\\User', 1, 'auth-token', '3fc1702ed02aecdaa616f78b4ad471dc9c622493a4b709cdb5d6d0aef3355f88', '[\"*\"]', '2025-10-29 06:32:41', NULL, '2025-10-29 06:32:38', '2025-10-29 06:32:41'),
(37, 'App\\Models\\User', 5, 'auth-token', '2da36f2b18010cc0ef0907d620895e9fee61e01136d591d4e0c3fb2e2180f8da', '[\"*\"]', '2025-10-29 06:34:18', NULL, '2025-10-29 06:34:09', '2025-10-29 06:34:18'),
(38, 'App\\Models\\User', 1, 'auth-token', '27ed9771f7159abd88741b4e74566960d045e0e843ca4c99cdd12f603459bed7', '[\"*\"]', '2025-10-29 06:34:43', NULL, '2025-10-29 06:34:41', '2025-10-29 06:34:43'),
(39, 'App\\Models\\User', 1, 'auth-token', '8cfaa6fb3870c291f2d4d9de410d183085bcd3d7a132554b514248c0419d3649', '[\"*\"]', '2025-10-29 06:49:39', NULL, '2025-10-29 06:49:16', '2025-10-29 06:49:39'),
(40, 'App\\Models\\User', 6, 'auth-token', 'aca2847ecb5ec94a90745d4de86a204d463561000dcc11ff6017c3b0f55cbde9', '[\"*\"]', '2025-10-29 06:56:28', NULL, '2025-10-29 06:50:12', '2025-10-29 06:56:28'),
(41, 'App\\Models\\User', 1, 'auth-token', '15527143623047f1fb4ea7ebfdb9956079ce35604369ab59c675e5cdcfb985d3', '[\"*\"]', '2025-10-29 07:03:07', NULL, '2025-10-29 07:03:04', '2025-10-29 07:03:07'),
(42, 'App\\Models\\User', 6, 'auth-token', '28b7606c67c9a73c161fc64185acd773d2c87b4d4a67c79d8e30e18582e12d69', '[\"*\"]', '2025-10-29 07:17:38', NULL, '2025-10-29 07:03:59', '2025-10-29 07:17:38'),
(43, 'App\\Models\\User', 1, 'auth-token', '2fc2d02b03df707d2debdcb8379a60957f3c26c2b99ed667601fc16f8b032276', '[\"*\"]', '2025-10-29 07:17:59', NULL, '2025-10-29 07:17:55', '2025-10-29 07:17:59'),
(44, 'App\\Models\\User', 6, 'auth-token', '419aa1d64c62fd8ea9dbc7bf055dd5577c1926676ce5528ebb6f0ed32c2153b0', '[\"*\"]', '2025-10-29 07:18:18', NULL, '2025-10-29 07:18:14', '2025-10-29 07:18:18'),
(45, 'App\\Models\\User', 5, 'auth-token', '78deead85cc0822625dd2513648b32d2c23bde9ff2ddafbb96e3a6aa623486f3', '[\"*\"]', '2025-10-29 07:18:39', NULL, '2025-10-29 07:18:27', '2025-10-29 07:18:39'),
(46, 'App\\Models\\User', 1, 'auth-token', '28643848f4d9feee35d16c59bf6ed343fba2c513a8a65c314b6986c96fd65bcd', '[\"*\"]', '2025-10-29 07:19:28', NULL, '2025-10-29 07:18:49', '2025-10-29 07:19:28'),
(47, 'App\\Models\\User', 1, 'auth-token', '5c020270322b0ec1bae4e60d66ff59e6d973e0baaaab5380551c5e6a2c58ad9e', '[\"*\"]', '2025-10-29 07:20:27', NULL, '2025-10-29 07:20:16', '2025-10-29 07:20:27'),
(48, 'App\\Models\\User', 6, 'auth-token', '9e57102c1bd97e780ac41669fcf3d3e9aeaafeb8807c0214eae76a1a4f9e0f38', '[\"*\"]', '2025-10-29 07:21:47', NULL, '2025-10-29 07:20:36', '2025-10-29 07:21:47'),
(49, 'App\\Models\\User', 5, 'auth-token', 'f5980c8c660366ee5b2077eb6a62f9cc1721763681847cdea500894e147b0796', '[\"*\"]', '2025-10-29 07:22:05', NULL, '2025-10-29 07:21:56', '2025-10-29 07:22:05'),
(50, 'App\\Models\\User', 1, 'auth-token', '8d4feb50f71e1822eea61241fef12e9d256f3db8225333083a9bdfb7fe6fcbf6', '[\"*\"]', '2025-10-29 07:23:14', NULL, '2025-10-29 07:22:12', '2025-10-29 07:23:14'),
(51, 'App\\Models\\User', 6, 'auth-token', '3e3b33d0de14d08305420ea919ec43df6706464d0d3d034eb19f26d4336e8599', '[\"*\"]', '2025-10-29 07:23:50', NULL, '2025-10-29 07:23:24', '2025-10-29 07:23:50'),
(52, 'App\\Models\\User', 1, 'auth-token', 'a28f62fd2f4ddb3f754f2277f455ab7c3dce62947d0f2ad234496f3e67840da0', '[\"*\"]', '2025-10-29 07:24:49', NULL, '2025-10-29 07:24:41', '2025-10-29 07:24:49'),
(53, 'App\\Models\\User', 6, 'auth-token', 'e835b5a66d2873f21e6bbe4d8aebbea0d2a59e07b92a2accf6b33410c400ecb2', '[\"*\"]', '2025-10-29 07:25:39', NULL, '2025-10-29 07:24:55', '2025-10-29 07:25:39'),
(54, 'App\\Models\\User', 1, 'auth-token', '4b52c05acdfeea133cff7c9205ebbee94eaabf6e5d44e2736aab57feb518287e', '[\"*\"]', '2025-10-29 07:26:19', NULL, '2025-10-29 07:26:12', '2025-10-29 07:26:19'),
(55, 'App\\Models\\User', 6, 'auth-token', '203adcba1f9da6b70688a165cb1ca3c1ad360f25848d7230f2d2f3636d304aca', '[\"*\"]', '2025-10-29 07:27:28', NULL, '2025-10-29 07:26:25', '2025-10-29 07:27:28'),
(56, 'App\\Models\\User', 1, 'auth-token', '7ea588ba1ac29406aaa059b46c251d5142df2c5c860837b4fd6683985b3245a8', '[\"*\"]', '2025-10-29 07:27:56', NULL, '2025-10-29 07:27:48', '2025-10-29 07:27:56'),
(57, 'App\\Models\\User', 6, 'auth-token', 'acd62d94d60f404de1ca3d2884f84b9ccdef2d67798866ab98716b7cfd272d61', '[\"*\"]', '2025-10-29 07:29:03', NULL, '2025-10-29 07:28:02', '2025-10-29 07:29:03'),
(58, 'App\\Models\\User', 5, 'auth-token', 'b33bdb42fe809da89c28a250ddcc8194386379e25aadc3a3ea2b31002d1ba90a', '[\"*\"]', '2025-10-29 07:29:19', NULL, '2025-10-29 07:29:11', '2025-10-29 07:29:19'),
(59, 'App\\Models\\User', 1, 'auth-token', '2625a720bbb2636aff7a22455bcff8f8b8638b22a1a154e32af1f4d5fe7b958b', '[\"*\"]', '2025-10-31 05:50:02', NULL, '2025-10-29 07:29:28', '2025-10-31 05:50:02'),
(60, 'App\\Models\\User', 6, 'auth-token', '190a354c77cf591b689a8a8c5f5ee49b8824861687c32d6e81af39f269a9a269', '[\"*\"]', '2025-11-01 05:51:16', NULL, '2025-10-31 05:50:18', '2025-11-01 05:51:16'),
(61, 'App\\Models\\User', 1, 'auth-token', 'f1c50db4069bcb1cbf6ef6b93028c28f5366cccf001a3a018b6ad34ff54d6c89', '[\"*\"]', '2025-11-02 03:24:42', NULL, '2025-11-01 05:51:28', '2025-11-02 03:24:42'),
(62, 'App\\Models\\User', 6, 'auth-token', '3617ce960f91e86d5d3f724a14f74469f183f980d31d393c17da79bd5198cfca', '[\"*\"]', '2025-11-03 07:20:15', NULL, '2025-11-02 03:25:12', '2025-11-03 07:20:15'),
(63, 'App\\Models\\User', 1, 'auth-token', '5917195e10bdf55eabb51de03c1d2823b6124ba8df1a85daf2e8c39d39e6c066', '[\"*\"]', '2025-11-02 04:00:47', NULL, '2025-11-02 03:35:06', '2025-11-02 04:00:47'),
(64, 'App\\Models\\User', 6, 'auth-token', '19474afd60dbac42d2dbf63e81165c86d5c830c63eeedb1a9343ada35d496159', '[\"*\"]', '2025-11-02 04:16:10', NULL, '2025-11-02 04:01:03', '2025-11-02 04:16:10'),
(65, 'App\\Models\\User', 6, 'auth-token', '1838f7b6ace9153e3c173ce559b6feeefa16a8f7e326ff882dd547ad57c063d7', '[\"*\"]', '2025-11-02 04:17:58', NULL, '2025-11-02 04:16:44', '2025-11-02 04:17:58'),
(66, 'App\\Models\\User', 7, 'auth-token', '33aca76170fd3d42554d47a35c992bd323c4b26792e7172280aa423e9c6236bd', '[\"*\"]', '2025-11-02 04:22:01', NULL, '2025-11-02 04:18:25', '2025-11-02 04:22:01'),
(67, 'App\\Models\\User', 5, 'auth-token', 'e2e99359302776091ad6fa1ff2c10024769ff4d85fba6d1fb5928463691b0119', '[\"*\"]', '2025-11-02 04:22:51', NULL, '2025-11-02 04:22:30', '2025-11-02 04:22:51'),
(68, 'App\\Models\\User', 1, 'auth-token', 'c9b72b0ecd1eed02022806fa7652510c73cbb351830bf59bccf8c703aea900cf', '[\"*\"]', '2025-11-02 04:25:37', NULL, '2025-11-02 04:24:22', '2025-11-02 04:25:37'),
(69, 'App\\Models\\User', 1, 'auth-token', '502c8ec8659feb714ccb733b0885bbaf962c3aef5c9c0b695bca3c737ce4e67f', '[\"*\"]', '2025-11-02 04:44:38', NULL, '2025-11-02 04:31:33', '2025-11-02 04:44:38'),
(70, 'App\\Models\\User', 1, 'auth-token', '81055883257337f1b6c2cc12eae56e2a7e0a8677796a173abb5c1b8a4970d035', '[\"*\"]', '2025-11-02 04:52:07', NULL, '2025-11-02 04:48:51', '2025-11-02 04:52:07'),
(71, 'App\\Models\\User', 6, 'auth-token', 'c2b0f2011dd1acbd58a548e44daa51649723a8175fa21b8633053384d8e9e65f', '[\"*\"]', '2025-11-02 04:54:07', NULL, '2025-11-02 04:53:10', '2025-11-02 04:54:07'),
(72, 'App\\Models\\User', 1, 'auth-token', '9f4c845155456ff98bdc647ff6c0d94ef78dc684d83903faba77d8f0a96bf3a3', '[\"*\"]', '2025-11-02 05:02:03', NULL, '2025-11-02 04:54:20', '2025-11-02 05:02:03'),
(73, 'App\\Models\\User', 1, 'auth-token', 'd19d0f1c2b2304b6dc98fe3d6b261d39d3c114da34a8a1ca015ad8a29e95f0d7', '[\"*\"]', '2025-11-02 05:14:47', NULL, '2025-11-02 05:04:02', '2025-11-02 05:14:47'),
(74, 'App\\Models\\User', 1, 'auth-token', 'ffce8542010bac65896310898d667fb3ffd9a8774c2b723502a5b7eb6ecabf0f', '[\"*\"]', '2025-11-04 03:43:16', NULL, '2025-11-03 07:20:28', '2025-11-04 03:43:16'),
(75, 'App\\Models\\User', 5, 'auth-token', '8b4d64dfe0cae38ee713b9ae0b8185266dd726a929754c13559ea14423424327', '[\"*\"]', '2025-11-04 03:49:06', NULL, '2025-11-04 03:43:30', '2025-11-04 03:49:06'),
(76, 'App\\Models\\User', 1, 'auth-token', 'ec8920d127c0f8ea52ba9b7ea0b8d557a3d0000b58cb0df5f81e4fb4dd38fb1f', '[\"*\"]', '2025-11-04 03:51:50', NULL, '2025-11-04 03:49:17', '2025-11-04 03:51:50'),
(77, 'App\\Models\\User', 1, 'auth-token', '63456fb11815c29b2913c5265ce8c021e8f6c0dedd668a5476f6d365d639de83', '[\"*\"]', '2025-11-04 03:52:06', NULL, '2025-11-04 03:52:00', '2025-11-04 03:52:06'),
(78, 'App\\Models\\User', 6, 'auth-token', 'e086d424124c926c0cf91b2abdc7cf737e7b877daa17047ca2bae24a7cf75219', '[\"*\"]', '2025-11-04 06:10:47', NULL, '2025-11-04 03:52:16', '2025-11-04 06:10:47'),
(79, 'App\\Models\\User', 1, 'auth-token', 'cae4dc3c34aacbd681150a9af634aefa302d6420bd18a6d26e2029e3b32c7ece', '[\"*\"]', '2025-11-05 04:37:57', NULL, '2025-11-04 06:10:59', '2025-11-05 04:37:57'),
(80, 'App\\Models\\User', 5, 'auth-token', '465011018d866c4c721d618a36b757cadc43af155cdf94b87126ae896a65fa9c', '[\"*\"]', '2025-11-05 04:56:53', NULL, '2025-11-05 04:38:11', '2025-11-05 04:56:53'),
(81, 'App\\Models\\User', 1, 'auth-token', 'ac66e66cef594c3cdd9cb98d56eef61b6ecf1c5b5f8995ff354d6bb0d9131389', '[\"*\"]', '2025-11-05 04:59:01', NULL, '2025-11-05 04:57:15', '2025-11-05 04:59:01'),
(82, 'App\\Models\\User', 6, 'auth-token', '7967149444877d1c3cda7a61545a1fea63714eae7784ddc01ee975eb34362c10', '[\"*\"]', '2025-11-05 05:01:38', NULL, '2025-11-05 04:59:13', '2025-11-05 05:01:38'),
(83, 'App\\Models\\User', 5, 'auth-token', 'aaf256f0573d721842791541e63a8ed625c06cc2ada079675ed48a6088d016a1', '[\"*\"]', '2025-11-05 05:02:24', NULL, '2025-11-05 05:01:48', '2025-11-05 05:02:24'),
(84, 'App\\Models\\User', 6, 'auth-token', 'd9ab99dfb3e5223c48d4cfb8926c1a3a83d660fab48815fa52cf92786734ba73', '[\"*\"]', '2025-11-05 05:06:44', NULL, '2025-11-05 05:02:34', '2025-11-05 05:06:44'),
(85, 'App\\Models\\User', 5, 'auth-token', '7c7d84cb02c6f5e89cd61af774f430f80a8f34ef8a68c350db82eb7207146c47', '[\"*\"]', '2025-11-05 05:39:00', NULL, '2025-11-05 05:06:54', '2025-11-05 05:39:00'),
(86, 'App\\Models\\User', 1, 'auth-token', '54cc988cfcd938b74aad21770e880197c9e0be99f60d2b7f0ccba540d083d5ab', '[\"*\"]', '2025-11-05 05:46:18', NULL, '2025-11-05 05:39:12', '2025-11-05 05:46:18'),
(87, 'App\\Models\\User', 6, 'auth-token', '76b0508c0189dd1c80434fc716ee32306b550eb4d10fbe1df32ad6367832f902', '[\"*\"]', '2025-11-05 05:57:41', NULL, '2025-11-05 05:52:06', '2025-11-05 05:57:41'),
(88, 'App\\Models\\User', 5, 'auth-token', '75ca9ed0e8886e1dd9dca38046ed91fa6ef3fb62a793ad4ce44173896e9f05fa', '[\"*\"]', '2025-11-05 06:31:45', NULL, '2025-11-05 05:57:59', '2025-11-05 06:31:45'),
(89, 'App\\Models\\User', 6, 'auth-token', '27f046e559a153ea64a732d1d2ecc42aa668768bc577508f9725668b5d5d3e9d', '[\"*\"]', '2025-11-05 06:34:18', NULL, '2025-11-05 06:32:03', '2025-11-05 06:34:18'),
(90, 'App\\Models\\User', 1, 'auth-token', 'fdf39bc2f312343824aeb0d0c04e304582dc1fb7459a6414c96b3f587e466d58', '[\"*\"]', '2025-11-05 06:37:44', NULL, '2025-11-05 06:34:29', '2025-11-05 06:37:44'),
(91, 'App\\Models\\User', 6, 'auth-token', '062e22ad21f180eb6b3d175cff49f7121e2ab575a683c1eb15a3ff7f7302c939', '[\"*\"]', '2025-11-05 06:41:30', NULL, '2025-11-05 06:38:06', '2025-11-05 06:41:30'),
(92, 'App\\Models\\User', 5, 'auth-token', 'b30546c6324470e3cb062c1b06c801c91eb883d8aa119c07a49806badf722188', '[\"*\"]', '2025-11-05 06:41:59', NULL, '2025-11-05 06:41:38', '2025-11-05 06:41:59'),
(93, 'App\\Models\\User', 1, 'auth-token', 'ccdca63e7afdd692d88ed15ed87ba2c63270811f0c93481c1d823c2fdf1f47c4', '[\"*\"]', '2025-11-05 06:52:03', NULL, '2025-11-05 06:42:08', '2025-11-05 06:52:03'),
(94, 'App\\Models\\User', 5, 'auth-token', '54b7243a8e2eb3dd1fe8ca68a514fe17e313bb31c6551b402c9664b4b14c3fce', '[\"*\"]', '2025-11-05 06:52:40', NULL, '2025-11-05 06:52:12', '2025-11-05 06:52:40'),
(95, 'App\\Models\\User', 6, 'auth-token', '7f81b71c0d31d9401e04243bcdde4be66e53722c27e2861f02f7a748651eb131', '[\"*\"]', '2025-11-06 07:07:30', NULL, '2025-11-05 06:52:49', '2025-11-06 07:07:30'),
(96, 'App\\Models\\User', 1, 'auth-token', '28a3d088a25ce8cf4ddfe9654ea60f0c56f910695e93586f2914ff9db92b1794', '[\"*\"]', '2025-11-06 07:10:00', NULL, '2025-11-06 07:07:44', '2025-11-06 07:10:00'),
(97, 'App\\Models\\User', 6, 'auth-token', '299d28d9836837f5fff08733153153a7e2a1639b574f7ea7fe529c14f69f6ed6', '[\"*\"]', '2025-11-06 07:11:32', NULL, '2025-11-06 07:10:30', '2025-11-06 07:11:32'),
(98, 'App\\Models\\User', 5, 'auth-token', 'ae844b1c0f2feca23c0aaba29051aeb8e704ced7f6039b5037fd9a8444e32bfd', '[\"*\"]', '2025-11-06 07:12:34', NULL, '2025-11-06 07:11:51', '2025-11-06 07:12:34');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `transaction`
--

CREATE TABLE `transaction` (
  `id` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `order_id` varchar(255) NOT NULL,
  `total` int(11) NOT NULL,
  `payment_type` varchar(255) NOT NULL,
  `payment_chanel` varchar(255) NOT NULL,
  `payment_code` varchar(225) NOT NULL,
  `status` enum('pending','settlement','cancel','expire') NOT NULL DEFAULT 'pending',
  `expire` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `transaction`
--

INSERT INTO `transaction` (`id`, `id_user`, `course_id`, `order_id`, `total`, `payment_type`, `payment_chanel`, `payment_code`, `status`, `expire`, `created_at`, `updated_at`) VALUES
(18, 1, 26, 'Order-261762085405', 15000, 'gopay', 'gopay', 'https://merchants-app.sbx.midtrans.com/v4/qris/gopay/A120251102121011xgFwGpjepDID/qr-code', 'settlement', '2025-11-02 19:25:11', '2025-11-02 05:10:10', '2025-11-02 05:10:51'),
(24, 1, 19, 'Order-191762350669', 25000, 'bank_transfer', 'bca', '26701849326291246130116', 'settlement', '2025-11-06 20:51:09', '2025-11-05 06:51:13', '2025-11-05 06:51:31');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `role` enum('admin','instructor','student') NOT NULL DEFAULT 'student',
  `profile` varchar(255) DEFAULT NULL,
  `bio` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `role`, `profile`, `bio`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Kwanzaa', 'arsal@gmail.com', NULL, 'student', '1762349855_pro.png', 'Hello', '$2y$12$bUGilGx4XayTd8Py07g3UuOtqv.2TyHiE1EDl9WO88fSsVjBZw.r.', NULL, '2025-10-25 06:14:50', '2025-11-05 06:37:35'),
(5, 'Admin', 'admin@gmail.com', NULL, 'admin', '1762350115_test.jpg', NULL, '$2y$12$5R85MFKkxj1jsRxwckELx.P5TgFZDgwaxNYrQQ2//GLWs/mLiyH4C', NULL, '2025-10-26 05:08:53', '2025-11-05 06:41:55'),
(6, 'Instruktor', 'instruktor@gmail.com', NULL, 'instructor', '1762350085_profile.jpg', NULL, '$2y$12$C9V6lCJYcyzQlLNbmdLuN.NASnNkvzU884uw.inUuEyzH8m2aCk46', NULL, '2025-10-26 05:08:54', '2025-11-05 06:41:25'),
(7, 'Guru', 'guru@gmail.com', NULL, 'instructor', NULL, NULL, '$2y$12$8iy0OAnRCAuQRiDf7jJGie8jHZM7vbEdKSu7mN3MyuE4UJcXsDMWS', NULL, '2025-10-26 05:08:54', '2025-10-26 05:08:54'),
(8, 'Fahrulloh', 'fahrulloh@gmail.com', NULL, 'admin', NULL, NULL, '$2y$12$Rr5LHsSpBS.eGz.HD.8SCO8dXk0AJXdA4JbFo4yeOeWX1Z79g9enS', NULL, '2025-11-05 03:52:34', '2025-11-05 03:52:34');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `chat_room`
--
ALTER TABLE `chat_room`
  ADD PRIMARY KEY (`id`),
  ADD KEY `chat_room_sender_id_foreign` (`sender_id`),
  ADD KEY `chat_room_receiver_id_foreign` (`receiver_id`);

--
-- Indeks untuk tabel `course`
--
ALTER TABLE `course`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_id_user_foreign` (`id_user`);

--
-- Indeks untuk tabel `course_lesson`
--
ALTER TABLE `course_lesson`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_lesson_course_section_id_foreign` (`course_section_id`);

--
-- Indeks untuk tabel `course_section`
--
ALTER TABLE `course_section`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_section_course_id_foreign` (`course_id`);

--
-- Indeks untuk tabel `enrollment`
--
ALTER TABLE `enrollment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `enrollment_id_user_foreign` (`id_user`),
  ADD KEY `enrollment_course_id_foreign` (`course_id`),
  ADD KEY `enrollment_ibfk_1` (`transaction_id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `message`
--
ALTER TABLE `message`
  ADD PRIMARY KEY (`id`),
  ADD KEY `message_id_user_foreign` (`id_user`),
  ADD KEY `message_ibfk_1` (`chat_id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `transaction`
--
ALTER TABLE `transaction`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transaction_id_user_foreign` (`id_user`),
  ADD KEY `transaction_course_id_foreign` (`course_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `chat_room`
--
ALTER TABLE `chat_room`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `course`
--
ALTER TABLE `course`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT untuk tabel `course_lesson`
--
ALTER TABLE `course_lesson`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT untuk tabel `course_section`
--
ALTER TABLE `course_section`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT untuk tabel `enrollment`
--
ALTER TABLE `enrollment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `message`
--
ALTER TABLE `message`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- AUTO_INCREMENT untuk tabel `transaction`
--
ALTER TABLE `transaction`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `chat_room`
--
ALTER TABLE `chat_room`
  ADD CONSTRAINT `chat_room_receiver_id_foreign` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `chat_room_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `course`
--
ALTER TABLE `course`
  ADD CONSTRAINT `course_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `course_lesson`
--
ALTER TABLE `course_lesson`
  ADD CONSTRAINT `course_lesson_course_section_id_foreign` FOREIGN KEY (`course_section_id`) REFERENCES `course_section` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `course_section`
--
ALTER TABLE `course_section`
  ADD CONSTRAINT `course_section_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `course` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `enrollment`
--
ALTER TABLE `enrollment`
  ADD CONSTRAINT `enrollment_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `course` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `enrollment_ibfk_1` FOREIGN KEY (`transaction_id`) REFERENCES `transaction` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `enrollment_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `message`
--
ALTER TABLE `message`
  ADD CONSTRAINT `message_ibfk_1` FOREIGN KEY (`chat_id`) REFERENCES `chat_room` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `message_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `transaction`
--
ALTER TABLE `transaction`
  ADD CONSTRAINT `transaction_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `course` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transaction_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
