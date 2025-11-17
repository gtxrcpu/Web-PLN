-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 17, 2025 at 12:15 PM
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
-- Database: `pln_inventaris`
--

-- --------------------------------------------------------

--
-- Table structure for table `apabs`
--

CREATE TABLE `apabs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `serial_no` varchar(255) DEFAULT NULL,
  `barcode` varchar(255) DEFAULT NULL,
  `location_code` varchar(255) DEFAULT NULL,
  `isi_apab` varchar(255) DEFAULT NULL,
  `capacity` varchar(255) DEFAULT NULL,
  `masa_berlaku` date DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `qr_svg_path` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `apabs`
--

INSERT INTO `apabs` (`id`, `user_id`, `name`, `serial_no`, `barcode`, `location_code`, `isi_apab`, `capacity`, `masa_berlaku`, `status`, `qr_svg_path`, `notes`, `created_at`, `updated_at`) VALUES
(1, 1, 'APAB A3.001', 'A3.001', 'APAB A3.001', NULL, NULL, NULL, NULL, 'baik', 'storage/qr/apab-1.svg', NULL, '2025-11-16 08:51:53', '2025-11-16 08:51:53'),
(2, 1, 'APAB A3.002', 'A3.002', 'APAB A3.002', NULL, NULL, NULL, NULL, 'tidak_baik', 'storage/qr/apab-2.svg', NULL, '2025-11-16 21:42:52', '2025-11-16 21:42:52');

-- --------------------------------------------------------

--
-- Table structure for table `apars`
--

CREATE TABLE `apars` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `barcode` varchar(64) NOT NULL,
  `qr_svg_path` varchar(255) DEFAULT NULL,
  `serial_no` varchar(64) DEFAULT NULL,
  `type` varchar(32) DEFAULT NULL,
  `capacity` varchar(32) DEFAULT NULL,
  `agent` varchar(32) DEFAULT NULL,
  `location_code` varchar(80) DEFAULT NULL,
  `last_inspection_at` timestamp NULL DEFAULT NULL,
  `next_inspection_at` timestamp NULL DEFAULT NULL,
  `status` enum('baik','rusak','perbaikan','dipensiunkan') NOT NULL DEFAULT 'baik',
  `photo_path` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `apars`
--

INSERT INTO `apars` (`id`, `user_id`, `name`, `barcode`, `qr_svg_path`, `serial_no`, `type`, `capacity`, `agent`, `location_code`, `last_inspection_at`, `next_inspection_at`, `status`, `photo_path`, `notes`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'APAR A1.001', 'APAR A1.001', 'storage/qr/apar-1.svg', 'A1.001', 'UUV', '5 Liter', '500', 'BDG', NULL, NULL, 'baik', NULL, NULL, '2025-11-16 08:59:09', '2025-11-16 08:59:09', NULL),
(2, 1, 'APAR A1.002', 'APAR A1.002', 'storage/qr/apar-2.svg', 'A1.002', 'UUV', '5 Liter', '500', 'BDG', NULL, NULL, 'baik', NULL, NULL, '2025-11-16 18:31:28', '2025-11-16 18:31:29', NULL),
(3, 1, 'APAR A1.003', 'APAR A1.003', 'storage/qr/apar-3.svg', 'A1.003', 'UUV', '5 Liter', '500', 'BDG', NULL, NULL, 'rusak', NULL, NULL, '2025-11-16 18:31:38', '2025-11-16 20:04:17', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `apats`
--

CREATE TABLE `apats` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `barcode` varchar(255) NOT NULL,
  `serial_no` varchar(255) DEFAULT NULL,
  `lokasi` varchar(255) DEFAULT NULL,
  `jenis` varchar(255) DEFAULT NULL,
  `kapasitas` varchar(255) DEFAULT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'baik',
  `notes` text DEFAULT NULL,
  `qr_svg_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `apats`
--

INSERT INTO `apats` (`id`, `user_id`, `name`, `barcode`, `serial_no`, `lokasi`, `jenis`, `kapasitas`, `status`, `notes`, `qr_svg_path`, `created_at`, `updated_at`) VALUES
(1, 1, 'APAT A2.001', 'APAT A2.001', 'A2.001', NULL, NULL, NULL, 'baik', NULL, 'storage/qr/apat-1.svg', '2025-11-16 18:53:18', '2025-11-16 18:53:18'),
(2, 1, 'APAT A2.002', 'APAT A2.002', 'A2.002', NULL, NULL, NULL, 'RUSAK', NULL, 'storage/qr/apat-2.svg', '2025-11-16 18:55:02', '2025-11-16 20:11:57');

-- --------------------------------------------------------

--
-- Table structure for table `box_hydrants`
--

CREATE TABLE `box_hydrants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `barcode` varchar(255) NOT NULL,
  `serial_no` varchar(255) NOT NULL,
  `location_code` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `qr_svg_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `box_hydrants`
--

INSERT INTO `box_hydrants` (`id`, `user_id`, `name`, `barcode`, `serial_no`, `location_code`, `type`, `status`, `notes`, `qr_svg_path`, `created_at`, `updated_at`) VALUES
(1, 1, 'Box Hydrant H6.001', 'H6.001', 'H6.001', NULL, NULL, 'BAIK', NULL, 'storage/qr/box-hydrant-1.svg', '2025-11-16 09:31:10', '2025-11-16 09:31:10');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `color` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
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
-- Table structure for table `fire_alarms`
--

CREATE TABLE `fire_alarms` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `barcode` varchar(255) NOT NULL,
  `serial_no` varchar(255) NOT NULL,
  `location_code` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `zone` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `qr_svg_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fire_alarms`
--

INSERT INTO `fire_alarms` (`id`, `user_id`, `name`, `barcode`, `serial_no`, `location_code`, `type`, `zone`, `status`, `notes`, `qr_svg_path`, `created_at`, `updated_at`) VALUES
(1, 1, 'Fire Alarm F1.001', 'F1.001', 'F1.001', NULL, NULL, NULL, 'BAIK', NULL, 'storage/qr/fire-alarm-1.svg', '2025-11-16 19:35:53', '2025-11-16 19:35:53');

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(160) NOT NULL,
  `barcode` varchar(64) DEFAULT NULL,
  `location` varchar(120) DEFAULT NULL,
  `thumbnail_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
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
-- Table structure for table `job_batches`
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
-- Table structure for table `kartu_apabs`
--

CREATE TABLE `kartu_apabs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `apab_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `pressure_gauge` varchar(255) NOT NULL,
  `pin_segel` varchar(255) NOT NULL,
  `selang` varchar(255) NOT NULL,
  `klem_selang` varchar(255) NOT NULL,
  `handle` varchar(255) NOT NULL,
  `kondisi_fisik` varchar(255) NOT NULL,
  `kesimpulan` varchar(255) NOT NULL,
  `tgl_periksa` date NOT NULL,
  `petugas` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kartu_apabs`
--

INSERT INTO `kartu_apabs` (`id`, `apab_id`, `user_id`, `pressure_gauge`, `pin_segel`, `selang`, `klem_selang`, `handle`, `kondisi_fisik`, `kesimpulan`, `tgl_periksa`, `petugas`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'baik', 'baik', 'baik', 'baik', 'baik', 'baik', 'baik', '2025-11-16', 'BEN', '2025-11-16 09:09:21', '2025-11-16 09:09:21'),
(2, 1, 1, 'baik', 'baik', 'baik', 'baik', 'baik', 'baik', 'baik', '2025-11-16', 'BEN', '2025-11-16 09:14:46', '2025-11-16 09:14:46');

-- --------------------------------------------------------

--
-- Table structure for table `kartu_apars`
--

CREATE TABLE `kartu_apars` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `apar_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `pressure_gauge` varchar(255) NOT NULL,
  `pin_segel` varchar(255) NOT NULL,
  `selang` varchar(255) NOT NULL,
  `tabung` varchar(255) NOT NULL,
  `label` varchar(255) NOT NULL,
  `kondisi_fisik` varchar(255) NOT NULL,
  `kesimpulan` varchar(255) NOT NULL,
  `tgl_periksa` date NOT NULL,
  `petugas` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kartu_apars`
--

INSERT INTO `kartu_apars` (`id`, `apar_id`, `user_id`, `pressure_gauge`, `pin_segel`, `selang`, `tabung`, `label`, `kondisi_fisik`, `kesimpulan`, `tgl_periksa`, `petugas`, `created_at`, `updated_at`) VALUES
(1, 3, 1, 'baik', 'baik', 'baik', 'tidak_baik', 'baik', 'baik', 'baik', '2025-11-13', 'BEN', '2025-11-16 20:08:53', '2025-11-16 20:08:53');

-- --------------------------------------------------------

--
-- Table structure for table `kartu_apats`
--

CREATE TABLE `kartu_apats` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `apat_id` bigint(20) UNSIGNED NOT NULL,
  `kondisi_fisik` varchar(255) NOT NULL,
  `drum` varchar(255) NOT NULL,
  `aduk_pasir` varchar(255) NOT NULL,
  `sekop` varchar(255) NOT NULL,
  `fire_blanket` varchar(255) NOT NULL,
  `ember` varchar(255) NOT NULL,
  `kesimpulan` varchar(255) NOT NULL,
  `tgl_periksa` date NOT NULL,
  `tgl_surat` date DEFAULT NULL,
  `petugas` varchar(255) DEFAULT NULL,
  `pengawas` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kartu_apats`
--

INSERT INTO `kartu_apats` (`id`, `apat_id`, `kondisi_fisik`, `drum`, `aduk_pasir`, `sekop`, `fire_blanket`, `ember`, `kesimpulan`, `tgl_periksa`, `tgl_surat`, `petugas`, `pengawas`, `created_at`, `updated_at`) VALUES
(1, 2, 'baik', 'baik', 'baik', 'baik', 'baik', 'baik', 'baik', '2025-11-17', NULL, 'BEN', 'BON', '2025-11-16 21:18:43', '2025-11-16 21:18:43'),
(2, 2, 'baik', 'baik', 'baik', 'baik', 'baik', 'baik', 'baik', '2025-11-17', NULL, 'BEN', 'BON', '2025-11-16 21:19:14', '2025-11-16 21:19:14');

-- --------------------------------------------------------

--
-- Table structure for table `kartu_box_hydrants`
--

CREATE TABLE `kartu_box_hydrants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `box_hydrant_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `pilar_hydrant` varchar(255) NOT NULL,
  `box_hydrant` varchar(255) NOT NULL,
  `nozzle` varchar(255) NOT NULL,
  `selang` varchar(255) NOT NULL,
  `uji_fungsi` varchar(255) NOT NULL,
  `kesimpulan` varchar(255) NOT NULL,
  `tgl_periksa` date NOT NULL,
  `petugas` varchar(255) NOT NULL,
  `pengawas` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kartu_fire_alarms`
--

CREATE TABLE `kartu_fire_alarms` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `fire_alarm_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `panel_kontrol` varchar(255) NOT NULL,
  `detector` varchar(255) NOT NULL,
  `manual_call_point` varchar(255) NOT NULL,
  `alarm_bell` varchar(255) NOT NULL,
  `battery_backup` varchar(255) NOT NULL,
  `uji_fungsi` varchar(255) NOT NULL,
  `kesimpulan` varchar(255) NOT NULL,
  `tgl_periksa` date NOT NULL,
  `petugas` varchar(255) NOT NULL,
  `pengawas` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kartu_kendalis`
--

CREATE TABLE `kartu_kendalis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `apar_id` bigint(20) UNSIGNED NOT NULL,
  `pg` varchar(255) DEFAULT NULL,
  `pin` varchar(255) DEFAULT NULL,
  `selang` varchar(255) DEFAULT NULL,
  `klem` varchar(255) DEFAULT NULL,
  `handle` varchar(255) DEFAULT NULL,
  `fisik` varchar(255) DEFAULT NULL,
  `kesimpulan` varchar(255) DEFAULT NULL,
  `tgl_periksa` date DEFAULT NULL,
  `tgl_surat` date DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kartu_rumah_pompas`
--

CREATE TABLE `kartu_rumah_pompas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `rumah_pompa_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `pompa_utama` varchar(255) NOT NULL,
  `pompa_cadangan` varchar(255) NOT NULL,
  `jockey_pump` varchar(255) NOT NULL,
  `panel_kontrol` varchar(255) NOT NULL,
  `uji_fungsi` varchar(255) NOT NULL,
  `kesimpulan` varchar(255) NOT NULL,
  `tgl_periksa` date NOT NULL,
  `petugas` varchar(255) NOT NULL,
  `pengawas` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `locations`
--

CREATE TABLE `locations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `building` varchar(255) DEFAULT NULL,
  `floor` varchar(255) DEFAULT NULL,
  `zone` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_11_10_163240_create_permission_tables', 1),
(5, '2025_11_11_124150_create_items_table', 1),
(6, '2025_11_12_142303_create_apars_table', 1),
(7, '2025_11_12_160616_add_qr_svg_path_to_apars_table', 1),
(8, '2025_11_12_162805_fix_all_serial_no_and_add_unique_index', 1),
(9, '2025_11_15_084828_create_kartu_kendalis_table', 1),
(10, '2025_11_15_092327_create_apats_table', 1),
(11, '2025_11_15_094623_add_detail_columns_to_apats_table', 1),
(12, '2025_11_15_095420_create_kartu_apats_table', 1),
(13, '2025_11_15_171818_create_fire_alarms_table', 1),
(14, '2025_11_16_061958_create_box_hydrants_table', 1),
(15, '2025_11_16_072110_create_rumah_pompas_table', 1),
(16, '2025_11_16_125453_create_apabs_table', 2),
(17, '2025_11_16_160507_create_kartu_apabs_table', 3),
(18, '2025_11_16_161118_create_kartu_box_hydrants_table', 4),
(19, '2025_11_16_161118_create_kartu_fire_alarms_table', 4),
(20, '2025_11_16_161119_create_kartu_rumah_pompas_table', 4),
(21, '2025_11_16_173419_create_categories_table', 5),
(22, '2025_11_16_173449_create_locations_table', 5),
(23, '2025_11_16_173512_create_petugas_table', 5),
(24, '2025_11_17_025955_create_kartu_apars_table', 6),
(25, '2025_11_17_035711_make_tgl_surat_nullable_in_kartu_apats_table', 7);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `petugas`
--

CREATE TABLE `petugas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `nip` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `position` varchar(255) DEFAULT NULL,
  `department` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rumah_pompas`
--

CREATE TABLE `rumah_pompas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL DEFAULT 'Rumah Pompa 1',
  `serial_no` varchar(255) DEFAULT NULL,
  `barcode` varchar(255) DEFAULT NULL,
  `location_code` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `zone` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `qr_svg_path` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rumah_pompas`
--

INSERT INTO `rumah_pompas` (`id`, `user_id`, `name`, `serial_no`, `barcode`, `location_code`, `type`, `zone`, `status`, `qr_svg_path`, `notes`, `created_at`, `updated_at`) VALUES
(1, 1, 'Rumah Pompa RP.001', 'RP.001', 'RUMAH POMPA RP.001', 'BDG', NULL, NULL, 'rusak', NULL, NULL, '2025-11-16 05:42:52', '2025-11-16 21:43:46'),
(2, 1, 'Rumah Pompa RP.002', 'RP.002', 'RUMAH POMPA RP.002', NULL, NULL, NULL, NULL, 'storage/qr/rumah-pompa-2.svg', NULL, '2025-11-16 05:46:13', '2025-11-16 05:46:13');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('44L5GKYQUgDf2nfP6oOUAQpADL3cNV7Dv7ZPSdtA', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiQ0UyWml0c0hvZW4yZ1RiaDhDbmxFQ2JNZXJNN1U5eGY0YWJwYlpMZiI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjI2OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvdXNlciI7czo1OiJyb3V0ZSI7czoxNDoidXNlci5kYXNoYm9hcmQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1763354630),
('90SHfiCebeSJjTamIYXPTG2dpPH9SZE5RS0Z1JwW', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiNkI5ckllRmxaT0pZMU44eTRVcVBTTnU5TzVtVzVsS3JsTER1SWg0VCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c2VyIjtzOjU6InJvdXRlIjtzOjE0OiJ1c2VyLmRhc2hib2FyZCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6MzoidXJsIjthOjA6e31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1763377719);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'bentar', 'admin@gmail.com', NULL, '$2y$12$UfqcDt6Pb382r9xtte9Z3e2wWDx4BU9HezYWbjccn/Pl0GdA4SfjW', NULL, '2025-11-16 05:42:41', '2025-11-16 05:42:41');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `apabs`
--
ALTER TABLE `apabs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `apabs_serial_no_unique` (`serial_no`),
  ADD UNIQUE KEY `apabs_barcode_unique` (`barcode`),
  ADD KEY `apabs_user_id_foreign` (`user_id`);

--
-- Indexes for table `apars`
--
ALTER TABLE `apars`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `apars_barcode_unique` (`barcode`),
  ADD UNIQUE KEY `apars_serial_no_unique` (`serial_no`),
  ADD KEY `apars_user_id_status_index` (`user_id`,`status`),
  ADD KEY `apars_location_code_index` (`location_code`);

--
-- Indexes for table `apats`
--
ALTER TABLE `apats`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `apats_barcode_unique` (`barcode`),
  ADD KEY `apats_user_id_foreign` (`user_id`);

--
-- Indexes for table `box_hydrants`
--
ALTER TABLE `box_hydrants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `box_hydrants_barcode_unique` (`barcode`),
  ADD UNIQUE KEY `box_hydrants_serial_no_unique` (`serial_no`),
  ADD KEY `box_hydrants_user_id_foreign` (`user_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_code_unique` (`code`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `fire_alarms`
--
ALTER TABLE `fire_alarms`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `fire_alarms_barcode_unique` (`barcode`),
  ADD UNIQUE KEY `fire_alarms_serial_no_unique` (`serial_no`),
  ADD KEY `fire_alarms_user_id_foreign` (`user_id`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `items_user_id_foreign` (`user_id`),
  ADD KEY `items_name_location_index` (`name`,`location`),
  ADD KEY `items_barcode_index` (`barcode`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kartu_apabs`
--
ALTER TABLE `kartu_apabs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kartu_apabs_apab_id_foreign` (`apab_id`),
  ADD KEY `kartu_apabs_user_id_foreign` (`user_id`);

--
-- Indexes for table `kartu_apars`
--
ALTER TABLE `kartu_apars`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kartu_apars_apar_id_foreign` (`apar_id`),
  ADD KEY `kartu_apars_user_id_foreign` (`user_id`);

--
-- Indexes for table `kartu_apats`
--
ALTER TABLE `kartu_apats`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kartu_apats_apat_id_foreign` (`apat_id`);

--
-- Indexes for table `kartu_box_hydrants`
--
ALTER TABLE `kartu_box_hydrants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kartu_box_hydrants_box_hydrant_id_foreign` (`box_hydrant_id`),
  ADD KEY `kartu_box_hydrants_user_id_foreign` (`user_id`);

--
-- Indexes for table `kartu_fire_alarms`
--
ALTER TABLE `kartu_fire_alarms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kartu_fire_alarms_fire_alarm_id_foreign` (`fire_alarm_id`),
  ADD KEY `kartu_fire_alarms_user_id_foreign` (`user_id`);

--
-- Indexes for table `kartu_kendalis`
--
ALTER TABLE `kartu_kendalis`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kartu_kendalis_apar_id_foreign` (`apar_id`);

--
-- Indexes for table `kartu_rumah_pompas`
--
ALTER TABLE `kartu_rumah_pompas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kartu_rumah_pompas_rumah_pompa_id_foreign` (`rumah_pompa_id`),
  ADD KEY `kartu_rumah_pompas_user_id_foreign` (`user_id`);

--
-- Indexes for table `locations`
--
ALTER TABLE `locations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `locations_code_unique` (`code`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `petugas`
--
ALTER TABLE `petugas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `petugas_nip_unique` (`nip`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `rumah_pompas`
--
ALTER TABLE `rumah_pompas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `rumah_pompas_serial_no_unique` (`serial_no`),
  ADD UNIQUE KEY `rumah_pompas_barcode_unique` (`barcode`),
  ADD KEY `rumah_pompas_user_id_foreign` (`user_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `apabs`
--
ALTER TABLE `apabs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `apars`
--
ALTER TABLE `apars`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `apats`
--
ALTER TABLE `apats`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `box_hydrants`
--
ALTER TABLE `box_hydrants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fire_alarms`
--
ALTER TABLE `fire_alarms`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kartu_apabs`
--
ALTER TABLE `kartu_apabs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `kartu_apars`
--
ALTER TABLE `kartu_apars`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `kartu_apats`
--
ALTER TABLE `kartu_apats`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `kartu_box_hydrants`
--
ALTER TABLE `kartu_box_hydrants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kartu_fire_alarms`
--
ALTER TABLE `kartu_fire_alarms`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kartu_kendalis`
--
ALTER TABLE `kartu_kendalis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kartu_rumah_pompas`
--
ALTER TABLE `kartu_rumah_pompas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `locations`
--
ALTER TABLE `locations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `petugas`
--
ALTER TABLE `petugas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rumah_pompas`
--
ALTER TABLE `rumah_pompas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `apabs`
--
ALTER TABLE `apabs`
  ADD CONSTRAINT `apabs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `apars`
--
ALTER TABLE `apars`
  ADD CONSTRAINT `apars_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `apats`
--
ALTER TABLE `apats`
  ADD CONSTRAINT `apats_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `box_hydrants`
--
ALTER TABLE `box_hydrants`
  ADD CONSTRAINT `box_hydrants_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `fire_alarms`
--
ALTER TABLE `fire_alarms`
  ADD CONSTRAINT `fire_alarms_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `items`
--
ALTER TABLE `items`
  ADD CONSTRAINT `items_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `kartu_apabs`
--
ALTER TABLE `kartu_apabs`
  ADD CONSTRAINT `kartu_apabs_apab_id_foreign` FOREIGN KEY (`apab_id`) REFERENCES `apabs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `kartu_apabs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `kartu_apars`
--
ALTER TABLE `kartu_apars`
  ADD CONSTRAINT `kartu_apars_apar_id_foreign` FOREIGN KEY (`apar_id`) REFERENCES `apars` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `kartu_apars_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `kartu_apats`
--
ALTER TABLE `kartu_apats`
  ADD CONSTRAINT `kartu_apats_apat_id_foreign` FOREIGN KEY (`apat_id`) REFERENCES `apats` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `kartu_box_hydrants`
--
ALTER TABLE `kartu_box_hydrants`
  ADD CONSTRAINT `kartu_box_hydrants_box_hydrant_id_foreign` FOREIGN KEY (`box_hydrant_id`) REFERENCES `box_hydrants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `kartu_box_hydrants_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `kartu_fire_alarms`
--
ALTER TABLE `kartu_fire_alarms`
  ADD CONSTRAINT `kartu_fire_alarms_fire_alarm_id_foreign` FOREIGN KEY (`fire_alarm_id`) REFERENCES `fire_alarms` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `kartu_fire_alarms_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `kartu_kendalis`
--
ALTER TABLE `kartu_kendalis`
  ADD CONSTRAINT `kartu_kendalis_apar_id_foreign` FOREIGN KEY (`apar_id`) REFERENCES `apars` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `kartu_rumah_pompas`
--
ALTER TABLE `kartu_rumah_pompas`
  ADD CONSTRAINT `kartu_rumah_pompas_rumah_pompa_id_foreign` FOREIGN KEY (`rumah_pompa_id`) REFERENCES `rumah_pompas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `kartu_rumah_pompas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `rumah_pompas`
--
ALTER TABLE `rumah_pompas`
  ADD CONSTRAINT `rumah_pompas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
