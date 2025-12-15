-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 15 Des 2025 pada 13.05
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `e_taxcare`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admins`
--

CREATE TABLE `admins` (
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
-- Dumping data untuk tabel `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin E-TaxCare', 'admin@etaxcare.com', NULL, '$2y$12$prKGtHEFe7bGPMB/H0NSwujD.YAM0M5loxeYsscbaIy1n97NyODe2', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59');

-- --------------------------------------------------------

--
-- Struktur dari tabel `articles`
--

CREATE TABLE `articles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `admin_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('DRAFT','PUBLISH') NOT NULL DEFAULT 'DRAFT',
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `articles`
--

INSERT INTO `articles` (`id`, `admin_id`, `title`, `slug`, `body`, `image`, `status`, `published_at`, `created_at`, `updated_at`) VALUES
(2, 1, 'DJP Catat Kenaikan Crazy Rich RI, Wajib Pajak PPh 35 Persen Melesat!', 'djp-catat-kenaikan-crazy-rich-ri-wajib-pajak-pph-35-persen-melesat', 'Jakarta, E-TaxCare News – Direktorat Jenderal Pajak (DJP) Kementerian Keuangan mengungkapkan adanya tren positif dalam penerimaan pajak dari segmen Wajib Pajak (WP) Orang Pribadi dengan penghasilan tinggi.\n\nData terbaru menunjukkan lonjakan signifikan pada jumlah WP yang masuk dalam lapisan (bracket) tarif Pajak Penghasilan (PPh) tertinggi, yaitu 35 persen.\n\nLapisan tarif ini, yang diperkenalkan melalui Undang-Undang Harmonisasi Peraturan Perpajakan (UU HPP), menyasar individu dengan penghasilan kena pajak di atas Rp 5 miliar per tahun. Kelompok ini sering disebut sebagai \'crazy rich\' di Indonesia.\n\nDirektur Jenderal Pajak, Suryo Utomo, menyatakan bahwa peningkatan ini mencerminkan dua hal: meningkatnya kesadaran kepatuhan pajak di kalangan masyarakat berpenghasilan tinggi, serta keberhasilan DJP dalam melakukan pengawasan dan pemadanan data.\n\n\"Kami mencatat jumlah WP Orang Pribadi yang melaporkan penghasilan di atas Rp 5 miliar dalam SPT Tahunan mereka telah \'melesat\' dibandingkan dengan data pada tahun-tahun sebelumnya,\" ujar Suryo dalam konferensi pers APBN KiTa.\n\nMenurut data DJP, pertumbuhan jumlah WP di lapisan 35% ini bahkan melampaui target yang diharapkan. Peningkatan ini tidak hanya didorong oleh pertumbuhan ekonomi, tetapi juga oleh perluasan basis data perpajakan, termasuk data dari instansi, lembaga, asosiasi, dan pihak lain (ILAP).\n\nPemerintah memandang tren ini sebagai sinyal positif bahwa asas keadilan pajak (gotong royong) mulai berjalan efektif, di mana masyarakat yang lebih mampu memberikan kontribusi yang lebih besar bagi penerimaan negara.', 'articles/6RmfmAnA4JlrjZ1TcaPWfunQuWWkdhRgO8cp0pcI.png', 'PUBLISH', '2025-11-14 18:27:54', '2025-11-14 18:10:37', '2025-11-14 18:39:47'),
(3, 1, 'Bos Pajak Usut Dugaan Premanisme Oknum di KPP Tigaraksa', 'bos-pajak-usut-dugaan-premanisme-oknum-di-kpp-tigaraksa', 'Tangerang, E-TaxCare News – Direktur Jenderal Pajak (DJP), Suryo Utomo, angkat bicara mengenai dugaan praktik premanisme yang melibatkan oknum di Kantor Pelayanan Pajak (KPP) Pratama Tigaraksa, Tangerang. Kasus ini mencuat setelah adanya keluhan dari seorang Wajib Pajak yang viral di media sosial.\r\n\r\nMenanggapi hal tersebut, Suryo Utomo menegaskan bahwa pihaknya tidak akan mentolerir segala bentuk tindakan yang menyimpang dari prosedur standar pelayanan (SOP) dan berpotensi mengintimidasi Wajib Pajak. DJP telah membentuk tim internal untuk segera mengusut kebenaran laporan tersebut.\r\n\r\n\"Kami sedang melakukan investigasi internal. Integritas dan pelayanan prima adalah fondasi kami,\" tegas Suryo saat ditemui media. \"Jika terbukti ada oknum kami yang bertindak di luar kewenangan, apalagi menjurus ke premanisme, sanksi tegas akan diberlakukan sesuai aturan kepegawaian yang berlaku.\"\r\n\r\nDJP juga mengimbau masyarakat atau Wajib Pajak yang mengalami pengalaman tidak menyenangkan atau praktik mencurigakan di unit kerja pajak mana pun untuk tidak ragu melapor melalui saluran pengaduan resmi (Whistleblowing System) Kementerian Keuangan.', 'articles/wi0oCvqLA02hC5DQEpTn9RIf9R0WbFyTBtB5gy50.png', 'PUBLISH', '2025-11-14 18:52:47', '2025-11-14 18:52:47', '2025-11-14 18:52:47');

-- --------------------------------------------------------

--
-- Struktur dari tabel `broadcast_histories`
--

CREATE TABLE `broadcast_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `admin_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `recipient_type` varchar(255) NOT NULL,
  `recipient_count` int(11) NOT NULL,
  `status` enum('PENDING','SENT','FAILED') NOT NULL DEFAULT 'PENDING',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `broadcast_histories`
--

INSERT INTO `broadcast_histories` (`id`, `admin_id`, `title`, `message`, `recipient_type`, `recipient_count`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'Info Pemutihan Denda Pajak Akhir Tahun', 'Info Pemutihan Denda Pajak Akhir Tahun', 'Semua Wajib Pajak', 8, 'FAILED', '2025-11-14 19:57:10', '2025-11-14 19:57:16'),
(2, 1, 'tes', 'tes', 'Wajib Pajak Terlambat', 6, 'FAILED', '2025-11-14 20:00:01', '2025-11-14 20:00:07'),
(6, 1, 'Test Broadcast', 'Test Broadcast', 'Wajib Pajak Terlambat', 6, 'SENT', '2025-11-14 21:21:15', '2025-11-14 21:23:02'),
(7, 1, 'Test Broud', 'Test Broud', 'Wajib Pajak Terlambat', 6, 'SENT', '2025-11-14 22:07:10', '2025-11-14 22:08:53'),
(8, 1, 'Info Pemutihan Denda Pajak Akhir Tahun', 'Dirjen Pajak Mememutuskan pemutihan Denda pajak bagi masyarakat yang terlamabat membayar pajak segera lakukan konfirmasi ke kantor pajak terdekat', 'Wajib Pajak Terlambat', 8, 'SENT', '2025-12-12 01:38:43', '2025-12-12 01:40:59');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-illuminate:queue:restart', 'i:1765516445;', 2080876445);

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

--
-- Dumping data untuk tabel `job_batches`
--

INSERT INTO `job_batches` (`id`, `name`, `total_jobs`, `pending_jobs`, `failed_jobs`, `failed_job_ids`, `options`, `cancelled_at`, `created_at`, `finished_at`) VALUES
('a05c540f-4d64-4b73-b624-bdf417053564', 'Broadcast: Test Broadcast', 6, 0, 0, '[]', 'a:3:{s:4:\"then\";a:1:{i:0;O:47:\"Laravel\\SerializableClosure\\SerializableClosure\":1:{s:12:\"serializable\";O:46:\"Laravel\\SerializableClosure\\Serializers\\Signed\":2:{s:12:\"serializable\";s:611:\"O:46:\"Laravel\\SerializableClosure\\Serializers\\Native\":5:{s:3:\"use\";a:1:{s:7:\"history\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:27:\"App\\Models\\BroadcastHistory\";s:2:\"id\";i:6;s:9:\"relations\";a:0:{}s:10:\"connection\";s:5:\"mysql\";s:15:\"collectionClass\";N;}}s:8:\"function\";s:185:\"function (\\Illuminate\\Bus\\Batch $batch) use ($history) {\n                // INI AKAN BERJALAN JIKA SEMUA JOB SUKSES\n                $history->update([\'status\' => \'SENT\']);\n            }\";s:5:\"scope\";s:36:\"App\\Http\\Controllers\\AdminController\";s:4:\"this\";N;s:4:\"self\";s:32:\"000000000000057e0000000000000000\";}\";s:4:\"hash\";s:44:\"PRi/EEo6lnH6DXtelGRcbT1MY2gaf3xjZGRkm31USBk=\";}}}s:5:\"catch\";a:1:{i:0;O:47:\"Laravel\\SerializableClosure\\SerializableClosure\":1:{s:12:\"serializable\";O:46:\"Laravel\\SerializableClosure\\Serializers\\Signed\":2:{s:12:\"serializable\";s:637:\"O:46:\"Laravel\\SerializableClosure\\Serializers\\Native\":5:{s:3:\"use\";a:1:{s:7:\"history\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:27:\"App\\Models\\BroadcastHistory\";s:2:\"id\";i:6;s:9:\"relations\";a:0:{}s:10:\"connection\";s:5:\"mysql\";s:15:\"collectionClass\";N;}}s:8:\"function\";s:211:\"function (\\Illuminate\\Bus\\Batch $batch, \\Throwable $e) use ($history) {\n                // Ini akan berjalan jika ada 1 job saja yang gagal\n                $history->update([\'status\' => \'FAILED\']);\n            }\";s:5:\"scope\";s:36:\"App\\Http\\Controllers\\AdminController\";s:4:\"this\";N;s:4:\"self\";s:32:\"000000000000057b0000000000000000\";}\";s:4:\"hash\";s:44:\"1ni7/ICcX8xJqT6VGbN+BHQf2NWlwQwqSpjnxnh18pU=\";}}}s:7:\"finally\";a:1:{i:0;O:47:\"Laravel\\SerializableClosure\\SerializableClosure\":1:{s:12:\"serializable\";O:46:\"Laravel\\SerializableClosure\\Serializers\\Signed\":2:{s:12:\"serializable\";s:407:\"O:46:\"Laravel\\SerializableClosure\\Serializers\\Native\":5:{s:3:\"use\";a:0:{}s:8:\"function\";s:189:\"function (\\Illuminate\\Bus\\Batch $batch) {\n                // Ini akan berjalan di akhir, baik sukses atau gagal\n                // (Kita tidak perlu melakukan apa-apa di sini)\n            }\";s:5:\"scope\";s:36:\"App\\Http\\Controllers\\AdminController\";s:4:\"this\";N;s:4:\"self\";s:32:\"00000000000005780000000000000000\";}\";s:4:\"hash\";s:44:\"o9AluuMe0YETXzLv9lqCTjoojso8W/VHsUI3iOjFwr0=\";}}}}', NULL, 1763184077, 1763184182),
('a05c6478-193a-46d3-9164-586714798c8b', 'Broadcast: Test Broud', 6, 0, 0, '[]', 'a:3:{s:4:\"then\";a:1:{i:0;O:47:\"Laravel\\SerializableClosure\\SerializableClosure\":1:{s:12:\"serializable\";O:46:\"Laravel\\SerializableClosure\\Serializers\\Signed\":2:{s:12:\"serializable\";s:611:\"O:46:\"Laravel\\SerializableClosure\\Serializers\\Native\":5:{s:3:\"use\";a:1:{s:7:\"history\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:27:\"App\\Models\\BroadcastHistory\";s:2:\"id\";i:7;s:9:\"relations\";a:0:{}s:10:\"connection\";s:5:\"mysql\";s:15:\"collectionClass\";N;}}s:8:\"function\";s:185:\"function (\\Illuminate\\Bus\\Batch $batch) use ($history) {\n                // INI AKAN BERJALAN JIKA SEMUA JOB SUKSES\n                $history->update([\'status\' => \'SENT\']);\n            }\";s:5:\"scope\";s:36:\"App\\Http\\Controllers\\AdminController\";s:4:\"this\";N;s:4:\"self\";s:32:\"000000000000057e0000000000000000\";}\";s:4:\"hash\";s:44:\"93NzaPe0d88TCXRRTaoh5dyA/AH8bQxs75iGUvWzjt4=\";}}}s:5:\"catch\";a:1:{i:0;O:47:\"Laravel\\SerializableClosure\\SerializableClosure\":1:{s:12:\"serializable\";O:46:\"Laravel\\SerializableClosure\\Serializers\\Signed\":2:{s:12:\"serializable\";s:637:\"O:46:\"Laravel\\SerializableClosure\\Serializers\\Native\":5:{s:3:\"use\";a:1:{s:7:\"history\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:27:\"App\\Models\\BroadcastHistory\";s:2:\"id\";i:7;s:9:\"relations\";a:0:{}s:10:\"connection\";s:5:\"mysql\";s:15:\"collectionClass\";N;}}s:8:\"function\";s:211:\"function (\\Illuminate\\Bus\\Batch $batch, \\Throwable $e) use ($history) {\n                // Ini akan berjalan jika ada 1 job saja yang gagal\n                $history->update([\'status\' => \'FAILED\']);\n            }\";s:5:\"scope\";s:36:\"App\\Http\\Controllers\\AdminController\";s:4:\"this\";N;s:4:\"self\";s:32:\"000000000000057b0000000000000000\";}\";s:4:\"hash\";s:44:\"rE7ElppTVhTZDHMkIOcIJp5uoSJ7jkKqrkl9s8Qxya0=\";}}}s:7:\"finally\";a:1:{i:0;O:47:\"Laravel\\SerializableClosure\\SerializableClosure\":1:{s:12:\"serializable\";O:46:\"Laravel\\SerializableClosure\\Serializers\\Signed\":2:{s:12:\"serializable\";s:407:\"O:46:\"Laravel\\SerializableClosure\\Serializers\\Native\":5:{s:3:\"use\";a:0:{}s:8:\"function\";s:189:\"function (\\Illuminate\\Bus\\Batch $batch) {\n                // Ini akan berjalan di akhir, baik sukses atau gagal\n                // (Kita tidak perlu melakukan apa-apa di sini)\n            }\";s:5:\"scope\";s:36:\"App\\Http\\Controllers\\AdminController\";s:4:\"this\";N;s:4:\"self\";s:32:\"00000000000005780000000000000000\";}\";s:4:\"hash\";s:44:\"o9AluuMe0YETXzLv9lqCTjoojso8W/VHsUI3iOjFwr0=\";}}}}', NULL, 1763186830, 1763186933),
('a09300b3-7fa9-4695-ac85-834b8e57ca88', 'Broadcast: Info Pemutihan Denda Pajak Akhir Tahun', 8, 0, 0, '[]', 'a:3:{s:4:\"then\";a:1:{i:0;O:47:\"Laravel\\SerializableClosure\\SerializableClosure\":1:{s:12:\"serializable\";O:46:\"Laravel\\SerializableClosure\\Serializers\\Signed\":2:{s:12:\"serializable\";s:611:\"O:46:\"Laravel\\SerializableClosure\\Serializers\\Native\":5:{s:3:\"use\";a:1:{s:7:\"history\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:27:\"App\\Models\\BroadcastHistory\";s:2:\"id\";i:8;s:9:\"relations\";a:0:{}s:10:\"connection\";s:5:\"mysql\";s:15:\"collectionClass\";N;}}s:8:\"function\";s:185:\"function (\\Illuminate\\Bus\\Batch $batch) use ($history) {\n                // INI AKAN BERJALAN JIKA SEMUA JOB SUKSES\n                $history->update([\'status\' => \'SENT\']);\n            }\";s:5:\"scope\";s:36:\"App\\Http\\Controllers\\AdminController\";s:4:\"this\";N;s:4:\"self\";s:32:\"00000000000005810000000000000000\";}\";s:4:\"hash\";s:44:\"jGFxNrRXqFWjpmtTN8xTtnf9pJZYt0CXmAnMTsz+Tt4=\";}}}s:5:\"catch\";a:1:{i:0;O:47:\"Laravel\\SerializableClosure\\SerializableClosure\":1:{s:12:\"serializable\";O:46:\"Laravel\\SerializableClosure\\Serializers\\Signed\":2:{s:12:\"serializable\";s:637:\"O:46:\"Laravel\\SerializableClosure\\Serializers\\Native\":5:{s:3:\"use\";a:1:{s:7:\"history\";O:45:\"Illuminate\\Contracts\\Database\\ModelIdentifier\":5:{s:5:\"class\";s:27:\"App\\Models\\BroadcastHistory\";s:2:\"id\";i:8;s:9:\"relations\";a:0:{}s:10:\"connection\";s:5:\"mysql\";s:15:\"collectionClass\";N;}}s:8:\"function\";s:211:\"function (\\Illuminate\\Bus\\Batch $batch, \\Throwable $e) use ($history) {\n                // Ini akan berjalan jika ada 1 job saja yang gagal\n                $history->update([\'status\' => \'FAILED\']);\n            }\";s:5:\"scope\";s:36:\"App\\Http\\Controllers\\AdminController\";s:4:\"this\";N;s:4:\"self\";s:32:\"000000000000057e0000000000000000\";}\";s:4:\"hash\";s:44:\"cHa+MtXC3w3XcKHgqkasrsQZ3jD9CoMnmMOomVXIEow=\";}}}s:7:\"finally\";a:1:{i:0;O:47:\"Laravel\\SerializableClosure\\SerializableClosure\":1:{s:12:\"serializable\";O:46:\"Laravel\\SerializableClosure\\Serializers\\Signed\":2:{s:12:\"serializable\";s:407:\"O:46:\"Laravel\\SerializableClosure\\Serializers\\Native\":5:{s:3:\"use\";a:0:{}s:8:\"function\";s:189:\"function (\\Illuminate\\Bus\\Batch $batch) {\n                // Ini akan berjalan di akhir, baik sukses atau gagal\n                // (Kita tidak perlu melakukan apa-apa di sini)\n            }\";s:5:\"scope\";s:36:\"App\\Http\\Controllers\\AdminController\";s:4:\"this\";N;s:4:\"self\";s:32:\"000000000000057b0000000000000000\";}\";s:4:\"hash\";s:44:\"JPUpGfOz7KMpfxTprU/UiroI9az0Un7tS0ib/5YnAJ4=\";}}}}', NULL, 1765532324, 1765532459);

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
(4, '2025_11_03_081734_create_admins_table', 1),
(5, '2025_11_03_081824_create_tax_objects_table', 1),
(6, '2025_11_03_081847_create_tax_bills_table', 1),
(7, '2025_11_03_081920_create_articles_table', 1),
(8, '2025_11_14_114232_create_notifications_table', 1),
(9, '2025_11_15_033654_create_broadcast_histories_table', 2),
(10, '2025_11_15_102802_create_tax_uploads_table', 3),
(11, '2025_11_15_112125_make_user_id_nullable_in_tax_objects_table', 4),
(12, '2025_11_15_121533_add_payment_method_to_tax_bills_table', 5);

-- --------------------------------------------------------

--
-- Struktur dari tabel `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `type` enum('urgent','warning','success','information') NOT NULL,
  `message` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `type`, `message`, `read_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'urgent', 'Tagihan Pajak Anda akan segera jatuh tempo. Mohon segera lakukan pembayaran.', '2025-11-14 18:05:59', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(2, 1, 'urgent', 'Tagihan Pajak Anda akan segera jatuh tempo. Mohon segera lakukan pembayaran.', '2025-11-14 18:05:59', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(3, 1, 'urgent', 'Tagihan Pajak Anda akan segera jatuh tempo. Mohon segera lakukan pembayaran.', '2025-11-14 18:05:59', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(4, 1, 'urgent', 'Pajak rumah Cilandak <span class=\"font-semibold text-red-700\">(NOP 3174-001...)</span> akan jatuh tempo pada <span class=\"font-semibold text-red-700\">20 November 2025</span>.', '2025-11-18 02:05:26', '2025-11-14 18:05:59', '2025-11-18 02:05:26'),
(5, 1, 'warning', 'Sistem <span class=\"font-semibold text-orange-700\">gagal memuat data tagihan pajak tahun 2024</span>. Silakan coba lagi.', '2025-11-14 18:05:59', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(6, 1, 'warning', 'Sistem <span class=\"font-semibold text-orange-700\">gagal memuat data tagihan pajak tahun 2024</span>. Silakan coba lagi.', '2025-11-18 02:05:30', '2025-11-14 18:05:59', '2025-11-18 02:05:30'),
(7, 1, 'success', 'Pajak kendaraan B 1234 ABC telah <span class=\"font-semibold text-green-700\">berhasil dibayarkan</span>. Terima kasih.', '2025-11-14 18:05:59', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(8, 1, 'information', '<strong>Info Pemutihan Denda Pajak Akhir Tahun</strong><br><br>Info Pemutihan Denda Pajak Akhir Tahun', '2025-11-18 02:05:28', '2025-11-14 19:57:15', '2025-11-18 02:05:28'),
(9, 1, 'information', '<strong>tes</strong><br><br>tes', '2025-11-18 02:05:28', '2025-11-14 20:00:05', '2025-11-18 02:05:28'),
(10, 1, 'information', '<strong>Info Pemutihan Denda Pajak Akhir Tahun</strong><br><br>Pemerintah membuka program pemutihan pajak', '2025-11-18 02:05:28', '2025-11-14 20:06:23', '2025-11-18 02:05:28'),
(11, 1, 'information', '<strong>Anda Sudah Terlambat Bayar pajak</strong><br><br>Test Broadcash', '2025-11-18 02:05:28', '2025-11-14 20:11:52', '2025-11-18 02:05:28'),
(12, 6, 'information', '<strong>Anda Sudah Terlambat Bayar pajak</strong><br><br>Test Broadcash', NULL, '2025-11-14 20:12:02', '2025-11-14 20:12:02'),
(13, 1, 'information', '<strong>tes</strong><br><br>tes', '2025-11-18 02:05:28', '2025-11-14 20:13:00', '2025-11-18 02:05:28'),
(14, 2, 'information', '<strong>tes</strong><br><br>tes', NULL, '2025-11-14 20:13:16', '2025-11-14 20:13:16'),
(15, 3, 'information', '<strong>tes</strong><br><br>tes', NULL, '2025-11-14 20:13:33', '2025-11-14 20:13:33'),
(16, 4, 'information', '<strong>tes</strong><br><br>tes', NULL, '2025-11-14 20:13:49', '2025-11-14 20:13:49'),
(17, 5, 'information', '<strong>tes</strong><br><br>tes', NULL, '2025-11-14 20:14:05', '2025-11-14 20:14:05'),
(18, 6, 'information', '<strong>tes</strong><br><br>tes', NULL, '2025-11-14 20:14:22', '2025-11-14 20:14:22'),
(19, 7, 'information', '<strong>tes</strong><br><br>tes', NULL, '2025-11-14 20:14:38', '2025-11-14 20:14:38'),
(20, 8, 'information', '<strong>tes</strong><br><br>tes', '2025-11-15 03:29:14', '2025-11-14 20:14:54', '2025-11-15 03:29:14'),
(21, 1, 'information', '<strong>Test Broadcast</strong><br><br>Test Broadcast', '2025-11-18 02:05:28', '2025-11-14 21:21:25', '2025-11-18 02:05:28'),
(22, 2, 'information', '<strong>Test Broadcast</strong><br><br>Test Broadcast', NULL, '2025-11-14 21:21:42', '2025-11-14 21:21:42'),
(23, 3, 'information', '<strong>Test Broadcast</strong><br><br>Test Broadcast', NULL, '2025-11-14 21:21:58', '2025-11-14 21:21:58'),
(24, 4, 'information', '<strong>Test Broadcast</strong><br><br>Test Broadcast', NULL, '2025-11-14 21:22:14', '2025-11-14 21:22:14'),
(25, 5, 'information', '<strong>Test Broadcast</strong><br><br>Test Broadcast', NULL, '2025-11-14 21:22:31', '2025-11-14 21:22:31'),
(26, 6, 'information', '<strong>Test Broadcast</strong><br><br>Test Broadcast', NULL, '2025-11-14 21:22:47', '2025-11-14 21:22:47'),
(27, 1, 'information', '<strong>Test Broud</strong><br><br>Test Broud', '2025-11-18 02:05:28', '2025-11-14 22:07:16', '2025-11-18 02:05:28'),
(28, 2, 'information', '<strong>Test Broud</strong><br><br>Test Broud', NULL, '2025-11-14 22:07:32', '2025-11-14 22:07:32'),
(29, 3, 'information', '<strong>Test Broud</strong><br><br>Test Broud', NULL, '2025-11-14 22:07:49', '2025-11-14 22:07:49'),
(30, 4, 'information', '<strong>Test Broud</strong><br><br>Test Broud', NULL, '2025-11-14 22:08:05', '2025-11-14 22:08:05'),
(31, 5, 'information', '<strong>Test Broud</strong><br><br>Test Broud', NULL, '2025-11-14 22:08:21', '2025-11-14 22:08:21'),
(32, 6, 'information', '<strong>Test Broud</strong><br><br>Test Broud', NULL, '2025-11-14 22:08:38', '2025-11-14 22:08:38'),
(33, 1, 'urgent', 'Tagihan pajak untuk Mobil Lind, Grady and Ankunding (N 3461 ear) akan jatuh tempo pada <span class=\"font-semibold text-red-700\">22 November 2025</span> (6 hari lagi). Mohon segera lakukan pembayaran.', '2025-11-18 02:05:26', '2025-11-15 05:03:57', '2025-11-18 02:05:26'),
(34, 8, 'urgent', 'Tagihan pajak untuk Motor MXKing 780 (DC 1234 MA) akan jatuh tempo pada <span class=\"font-semibold text-red-700\">16 November 2025</span> (0 hari lagi). Mohon segera lakukan pembayaran.', '2025-11-15 05:39:29', '2025-11-15 05:04:14', '2025-11-15 05:39:29'),
(36, 1, 'information', '<strong>Info Pemutihan Denda Pajak Akhir Tahun</strong><br><br>Dirjen Pajak Mememutuskan pemutihan Denda pajak bagi masyarakat yang terlamabat membayar pajak segera lakukan konfirmasi ke kantor pajak terdekat', NULL, '2025-12-12 01:38:50', '2025-12-12 01:38:50'),
(37, 2, 'information', '<strong>Info Pemutihan Denda Pajak Akhir Tahun</strong><br><br>Dirjen Pajak Mememutuskan pemutihan Denda pajak bagi masyarakat yang terlamabat membayar pajak segera lakukan konfirmasi ke kantor pajak terdekat', NULL, '2025-12-12 01:39:06', '2025-12-12 01:39:06'),
(38, 3, 'information', '<strong>Info Pemutihan Denda Pajak Akhir Tahun</strong><br><br>Dirjen Pajak Mememutuskan pemutihan Denda pajak bagi masyarakat yang terlamabat membayar pajak segera lakukan konfirmasi ke kantor pajak terdekat', NULL, '2025-12-12 01:39:22', '2025-12-12 01:39:22'),
(39, 4, 'information', '<strong>Info Pemutihan Denda Pajak Akhir Tahun</strong><br><br>Dirjen Pajak Mememutuskan pemutihan Denda pajak bagi masyarakat yang terlamabat membayar pajak segera lakukan konfirmasi ke kantor pajak terdekat', NULL, '2025-12-12 01:39:39', '2025-12-12 01:39:39'),
(40, 5, 'information', '<strong>Info Pemutihan Denda Pajak Akhir Tahun</strong><br><br>Dirjen Pajak Mememutuskan pemutihan Denda pajak bagi masyarakat yang terlamabat membayar pajak segera lakukan konfirmasi ke kantor pajak terdekat', NULL, '2025-12-12 01:39:55', '2025-12-12 01:39:55'),
(41, 6, 'information', '<strong>Info Pemutihan Denda Pajak Akhir Tahun</strong><br><br>Dirjen Pajak Mememutuskan pemutihan Denda pajak bagi masyarakat yang terlamabat membayar pajak segera lakukan konfirmasi ke kantor pajak terdekat', NULL, '2025-12-12 01:40:12', '2025-12-12 01:40:12'),
(42, 8, 'information', '<strong>Info Pemutihan Denda Pajak Akhir Tahun</strong><br><br>Dirjen Pajak Mememutuskan pemutihan Denda pajak bagi masyarakat yang terlamabat membayar pajak segera lakukan konfirmasi ke kantor pajak terdekat', NULL, '2025-12-12 01:40:28', '2025-12-12 01:40:28');

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('andisyahkty20@gmail.com', '$2y$12$aXBdnYvat21PP4HrKUmIjeOyzLDZIUvzM0KPl6lVhSJszVQJvZxPi', '2025-11-15 03:26:54');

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

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('Rjy1Jd7KTilCTuKp95G3mxZ7SH9f7UPPmb32hY6R', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiM1JiekQ3QVZRZ013OGM3eEJLdWlYSFJOdVJyT0F4SUlpd1ZOUkVZSCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1765545762),
('srZQDZkKH5nOJKdwlmuZewr29AoYDLa5UfANkfkv', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiNEFQWU9sU1hFU1NRN1FnanFpZmt4Q1I4TERxMkVtcTU0cEVNSlV6SSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1765544808),
('WsbtuhCPMRR94WI87ubF8uVrZQ9I4qGr5fGzhtLL', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiT1Q1MDkwUE1CSzlXWExYTlRwa0RhSVVRMXJFRjBCYVJjeFRRQkkxVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9kYXNoYm9hcmQvdXNlciI7czo1OiJyb3V0ZSI7czoxNDoiZGFzaGJvYXJkX3VzZXIiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1765537818);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tax_bills`
--

CREATE TABLE `tax_bills` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tax_object_id` bigint(20) UNSIGNED NOT NULL,
  `year` int(11) NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `due_date` date NOT NULL,
  `status` enum('UNPAID','PAID') NOT NULL DEFAULT 'UNPAID',
  `payment_date` timestamp NULL DEFAULT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `tax_bills`
--

INSERT INTO `tax_bills` (`id`, `tax_object_id`, `year`, `amount`, `due_date`, `status`, `payment_date`, `payment_method`, `created_at`, `updated_at`) VALUES
(1, 1, 2023, 1763668.00, '2021-08-05', 'UNPAID', NULL, NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(2, 1, 2024, 1672269.00, '2025-07-24', 'UNPAID', NULL, NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(3, 1, 2025, 1260775.00, '2020-09-02', 'UNPAID', NULL, NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(4, 1, 2021, 244440.00, '2020-08-20', 'PAID', '2020-08-17 16:45:53', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(5, 1, 2022, 1798010.00, '2021-01-02', 'PAID', '2020-12-31 00:40:55', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(6, 2, 2023, 1836697.00, '2023-11-04', 'UNPAID', NULL, NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(7, 2, 2024, 1923236.00, '2020-05-01', 'UNPAID', NULL, NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(8, 2, 2025, 1066486.00, '2025-11-22', 'UNPAID', NULL, NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(9, 2, 2021, 573769.00, '2024-10-21', 'PAID', '2024-10-20 08:55:52', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(10, 2, 2022, 1831873.00, '2024-02-04', 'PAID', '2024-01-30 17:58:10', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(11, 3, 2023, 2316215.00, '2023-10-15', 'PAID', '2023-10-12 05:42:32', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(12, 3, 2025, 649770.00, '2025-05-01', 'PAID', '2025-04-26 13:54:00', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(13, 3, 2021, 1010007.00, '2021-07-22', 'PAID', '2021-07-21 09:23:15', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(14, 3, 2020, 1015891.00, '2020-06-18', 'PAID', '2020-06-15 05:47:29', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(15, 3, 2025, 1393111.00, '2021-09-11', 'UNPAID', NULL, NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(16, 4, 2025, 2061967.00, '2025-09-07', 'PAID', '2025-09-05 17:08:15', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(17, 4, 2020, 1464374.00, '2020-02-27', 'PAID', '2020-02-22 00:01:25', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(18, 4, 2020, 792475.00, '2020-08-07', 'PAID', '2020-08-04 22:03:54', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(19, 4, 2025, 576929.00, '2025-07-12', 'PAID', '2025-07-08 21:55:03', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(20, 4, 2025, 422636.00, '2022-08-14', 'UNPAID', NULL, NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(21, 5, 2024, 1638550.00, '2024-04-04', 'PAID', '2024-03-31 00:14:20', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(22, 5, 2020, 1843479.00, '2020-01-26', 'PAID', '2020-01-23 09:42:12', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(23, 5, 2022, 1767902.00, '2022-06-19', 'PAID', '2022-06-18 00:19:16', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(24, 5, 2025, 1888601.00, '2025-10-22', 'PAID', '2025-10-16 23:59:20', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(25, 5, 2025, 327469.00, '2021-02-05', 'UNPAID', NULL, NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(26, 6, 2022, 1855455.00, '2022-06-24', 'PAID', '2022-06-19 17:47:18', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(27, 6, 2023, 184841.00, '2023-06-01', 'PAID', '2023-05-29 22:09:21', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(28, 6, 2023, 2035725.00, '2023-04-07', 'PAID', '2023-04-03 13:03:48', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(29, 6, 2023, 154573.00, '2023-07-12', 'PAID', '2023-07-08 23:35:29', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(30, 6, 2025, 1835989.00, '2022-10-23', 'UNPAID', NULL, NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(31, 7, 2025, 1227943.00, '2025-12-18', 'PAID', '2025-12-16 14:27:39', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(32, 7, 2024, 1174999.00, '2024-10-20', 'PAID', '2024-10-19 17:35:06', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(33, 7, 2024, 391804.00, '2024-07-01', 'PAID', '2024-06-29 16:39:41', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(34, 7, 2023, 1215893.00, '2023-02-20', 'PAID', '2023-02-18 20:21:26', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(35, 7, 2025, 1385091.00, '2025-05-26', 'UNPAID', NULL, NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(36, 8, 2025, 702294.00, '2025-12-03', 'PAID', '2025-11-29 09:33:27', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(37, 8, 2025, 1325397.00, '2025-11-13', 'PAID', '2025-11-12 12:13:51', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(38, 8, 2021, 1171252.00, '2021-03-12', 'PAID', '2021-03-08 16:44:36', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(39, 8, 2025, 1703109.00, '2025-11-13', 'PAID', '2025-11-12 01:19:58', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(40, 8, 2025, 1096352.00, '2023-09-23', 'UNPAID', NULL, NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(41, 9, 2020, 1196678.00, '2020-01-16', 'PAID', '2020-01-14 17:06:59', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(42, 9, 2023, 1662454.00, '2023-12-21', 'PAID', '2023-12-15 23:47:44', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(43, 9, 2024, 1812808.00, '2024-03-04', 'PAID', '2024-02-28 03:28:20', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(44, 9, 2023, 2351880.00, '2023-04-05', 'PAID', '2023-03-31 08:44:03', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(45, 9, 2025, 890102.00, '2024-11-11', 'UNPAID', NULL, NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(46, 10, 2023, 1776683.00, '2023-10-23', 'PAID', '2023-10-22 10:07:18', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(47, 10, 2020, 250393.00, '2020-07-11', 'PAID', '2020-07-07 02:37:42', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(48, 10, 2020, 1049322.00, '2020-06-22', 'PAID', '2020-06-17 23:49:10', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(49, 10, 2021, 2408234.00, '2021-03-21', 'PAID', '2021-03-16 03:57:47', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(50, 10, 2025, 1930711.00, '2020-05-16', 'UNPAID', NULL, NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(51, 11, 2025, 1954407.00, '2025-12-01', 'PAID', '2025-11-26 21:38:51', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(52, 11, 2024, 1121626.00, '2024-12-27', 'PAID', '2024-12-25 18:23:14', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(53, 11, 2021, 304415.00, '2021-03-03', 'PAID', '2021-02-26 18:44:55', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(54, 11, 2022, 194652.00, '2022-11-19', 'PAID', '2022-11-14 22:47:41', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(55, 11, 2025, 1766792.00, '2023-01-25', 'UNPAID', NULL, NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(56, 12, 2021, 1894043.00, '2021-07-09', 'PAID', '2021-07-05 15:52:12', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(57, 12, 2022, 497033.00, '2022-07-15', 'PAID', '2022-07-13 07:47:34', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(58, 12, 2021, 903516.00, '2021-03-15', 'PAID', '2021-03-11 21:21:20', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(59, 12, 2021, 2088338.00, '2021-09-01', 'PAID', '2021-08-28 01:06:32', NULL, '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(67, 15, 2025, 2500000.00, '2025-11-16', 'UNPAID', NULL, '', '2025-11-15 04:30:39', '2025-11-15 04:30:39'),
(68, 15, 2024, 2400000.00, '2024-11-15', 'PAID', '2024-11-14 16:00:00', 'Gopay', '2025-11-15 04:30:39', '2025-11-15 04:30:39'),
(69, 16, 2025, 1500000.00, '2025-12-01', 'UNPAID', NULL, '', '2025-12-03 21:42:29', '2025-12-03 21:42:29'),
(70, 13, 2024, 1450000.00, '2024-12-01', 'PAID', '2024-11-14 16:00:00', 'Transfer Bank', '2025-12-03 21:42:29', '2025-12-11 20:17:54'),
(71, 17, 2025, 350000.00, '2025-09-30', 'UNPAID', NULL, '', '2025-12-03 21:42:29', '2025-12-11 20:17:54'),
(72, 17, 2024, 325000.00, '2024-09-30', 'PAID', '2024-08-19 16:00:00', 'QRIS (Gopay)', '2025-12-03 21:42:29', '2025-12-11 20:17:54'),
(73, 18, 2025, 4500000.00, '2025-11-15', 'UNPAID', NULL, '', '2025-12-03 21:42:30', '2025-12-11 20:17:54'),
(74, 19, 2025, 2100000.00, '2025-01-10', 'PAID', '2025-01-04 16:00:00', 'Virtual Account', '2025-12-03 21:42:30', '2025-12-11 20:17:54');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tax_objects`
--

CREATE TABLE `tax_objects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` enum('PBB','KENDARAAN') NOT NULL,
  `object_number` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `tax_objects`
--

INSERT INTO `tax_objects` (`id`, `user_id`, `type`, `object_number`, `name`, `created_at`, `updated_at`) VALUES
(1, 1, 'KENDARAAN', 'D 3285 pzn', 'Mobil Brekke-Kreiger', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(2, 1, 'KENDARAAN', 'N 3461 ear', 'Mobil Lind, Grady and Ankunding', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(3, 2, 'KENDARAAN', 'B 3995 goi', 'Mobil Miller PLC', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(4, 2, 'PBB', '32.08.050.009.629-9911.4', 'Rumah South Lavada', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(5, 3, 'PBB', '32.08.050.009.873-0091.5', 'Rumah Port Kaela', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(6, 3, 'PBB', '32.08.050.009.539-8871.0', 'Rumah Kubfurt', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(7, 4, 'KENDARAAN', 'D 7590 ltl', 'Mobil Pouros, Trantow and Lindgren', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(8, 4, 'PBB', '32.08.050.009.912-6415.7', 'Rumah Beattyview', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(9, 5, 'PBB', '32.08.050.009.177-0852.1', 'Rumah Kuhlmanhaven', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(10, 5, 'KENDARAAN', 'F 1778 nam', 'Mobil Brakus Ltd', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(11, 6, 'PBB', '32.08.050.009.082-7612.7', 'Rumah West Loraburgh', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(12, 6, 'PBB', '32.08.050.009.555-9288.7', 'Rumah South Duncanmouth', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(13, 1, 'KENDARAAN', 'DC 3436 SS', 'Motor Yamaha Sporty 125', '2025-11-15 03:15:52', '2025-11-15 03:15:52'),
(14, 8, 'KENDARAAN', 'DC 3333 MA', 'Motor MXKing 700', '2025-11-15 03:34:50', '2025-11-15 03:34:50'),
(15, 8, 'KENDARAAN', 'DC 1234 MA', 'Motor MXKing 780', '2025-11-15 03:57:30', '2025-11-15 04:00:33'),
(16, NULL, 'KENDARAAN', 'B 1234 XYZ', 'Placeholder (B 1234 XYZ)', '2025-12-03 21:42:29', '2025-12-03 21:42:29'),
(17, NULL, 'PBB', '32.73.120.005.001-0123', 'Placeholder (32.73.120.005.001-0123)', '2025-12-03 21:42:29', '2025-12-03 21:42:29'),
(18, NULL, 'KENDARAAN', 'D 5678 ABC', 'Placeholder (D 5678 ABC)', '2025-12-03 21:42:30', '2025-12-03 21:42:30'),
(19, NULL, 'KENDARAAN', 'F 9999 GH', 'Placeholder (F 9999 GH)', '2025-12-03 21:42:30', '2025-12-03 21:42:30');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tax_uploads`
--

CREATE TABLE `tax_uploads` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `admin_id` bigint(20) UNSIGNED DEFAULT NULL,
  `original_filename` varchar(255) NOT NULL,
  `storage_path` varchar(255) NOT NULL,
  `status` enum('PENDING','PROCESSING','COMPLETED','FAILED') NOT NULL DEFAULT 'PENDING',
  `total_rows` int(11) NOT NULL DEFAULT 0,
  `processed_rows` int(11) NOT NULL DEFAULT 0,
  `error_message` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `tax_uploads`
--

INSERT INTO `tax_uploads` (`id`, `admin_id`, `original_filename`, `storage_path`, `status`, `total_rows`, `processed_rows`, `error_message`, `created_at`, `updated_at`) VALUES
(2, 1, 'data_pajak.csv', 'tax-uploads/2aN7s18AE0WiLeVzUE6mjrqHlJ1xOdUQUXcDeSjw.csv', 'COMPLETED', 4, 0, NULL, '2025-11-15 02:40:03', '2025-11-15 02:40:05'),
(3, 1, 'data_pajak.csv', 'tax-uploads/xIEyQOnPoiGeeCaenzA65te54rWfKOahi2XRAC2m.csv', 'COMPLETED', 4, 4, NULL, '2025-11-15 03:16:37', '2025-11-15 03:16:37'),
(4, 1, 'data_pajak.csv', 'tax-uploads/QqE4ZyU6c6sUtvkhGiFbBQHRB2AubEfZ454kimQD.csv', 'COMPLETED', 4, 0, NULL, '2025-11-15 03:34:00', '2025-11-15 03:34:01'),
(5, 1, 'data_pajak.csv', 'tax-uploads/ayJNm4EYz6C2jzyPSSSSftQKni7M9AsnC8hrTQ3M.csv', 'COMPLETED', 4, 0, NULL, '2025-11-15 03:38:16', '2025-11-15 03:38:17'),
(7, 1, 'data_pajak.csv', 'tax-uploads/RYqQEGAjfTKz5yQPZ2TxhFroTZMELkQ4WfdSDl9y.csv', 'COMPLETED', 4, 4, NULL, '2025-11-15 04:27:13', '2025-11-15 04:27:14'),
(8, 1, 'data_pajak.csv', 'tax-uploads/Tyuy7oXMSUtLP2rORTMDLcWV4wzhVbfVlt5laI9B.csv', 'COMPLETED', 4, 4, NULL, '2025-11-15 04:30:39', '2025-11-15 04:30:39'),
(9, 1, 'data_pajak_template.csv', 'tax-uploads/fgx2dJzmxhH4rL9guSwwFBr7W6rhv5aFusneBG15.csv', 'COMPLETED', 6, 6, NULL, '2025-12-03 21:42:29', '2025-12-03 21:42:30'),
(10, 1, 'data_pajak_template.csv', 'tax-uploads/eq8pKNcRJLb7gyPQo4fziaLCvMMhWJ1uv0VyvQd8.csv', 'COMPLETED', 6, 6, NULL, '2025-12-11 20:17:51', '2025-12-11 20:17:54'),
(11, 1, 'data_pajak_template.csv', 'tax-uploads/imIz3hapqxb2jXCSSPtCevBrgysS6vYtdDlb4ejd.txt', 'COMPLETED', 1, 1, NULL, '2025-12-11 20:27:19', '2025-12-11 20:27:21'),
(12, 1, 'data_pajak_template.csv', 'tax-uploads/iDzAAQG7AQfvVpkbeFUBNwpGR0qsojQobZt0zPzl.csv', 'COMPLETED', 2, 2, NULL, '2025-12-12 01:33:01', '2025-12-12 01:33:02');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `nik` varchar(16) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'user',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `nik`, `phone`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Syahkty User', 'user@etaxcare.com', NULL, NULL, '2025-11-14 18:05:59', '$2y$12$Whpb/waA7MtZcu8c70ZPGORf0B/LCET4Z2jvOlKnd1C4fO0WzJ/oy', 'user', '8KaR4ZxiJw8BDi7MKVbqDj7YthZ7uKK7x0CY5BmyqciNwdHNrcbqWFUqOMW6', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(2, 'Mr. Hollis Wunsch', 'edna06@example.com', NULL, NULL, '2025-11-14 18:05:59', '$2y$12$rDcpzk61mbIyZTHqz/s2eO.SX1E7c3ecZQpJyWYJw3mDIFrP44Cnu', 'user', 'vKebexB43z', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(3, 'Agnes Haag', 'ariel.boyle@example.net', NULL, NULL, '2025-11-14 18:05:59', '$2y$12$rDcpzk61mbIyZTHqz/s2eO.SX1E7c3ecZQpJyWYJw3mDIFrP44Cnu', 'user', 'SGL9bbBLFD', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(4, 'Molly Feest', 'hintz.ruby@example.net', NULL, NULL, '2025-11-14 18:05:59', '$2y$12$rDcpzk61mbIyZTHqz/s2eO.SX1E7c3ecZQpJyWYJw3mDIFrP44Cnu', 'user', 'A9xVGSKeOX', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(5, 'Ms. Hildegard Kulas', 'cary.shanahan@example.com', NULL, NULL, '2025-11-14 18:05:59', '$2y$12$rDcpzk61mbIyZTHqz/s2eO.SX1E7c3ecZQpJyWYJw3mDIFrP44Cnu', 'user', 'zVyEN1Ollh', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(6, 'Dr. Rosario Bogan V', 'xreynolds@example.com', NULL, NULL, '2025-11-14 18:05:59', '$2y$12$rDcpzk61mbIyZTHqz/s2eO.SX1E7c3ecZQpJyWYJw3mDIFrP44Cnu', 'user', 'PXq67tCpHi', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(7, 'Test User', 'test@example.com', NULL, NULL, '2025-11-14 18:05:59', '$2y$12$rDcpzk61mbIyZTHqz/s2eO.SX1E7c3ecZQpJyWYJw3mDIFrP44Cnu', 'user', 'YZy6Yjzqzk', '2025-11-14 18:05:59', '2025-11-14 18:05:59'),
(8, NULL, 'andisyahkty20@gmail.com', '7601020122004003', '085283385757', NULL, '$2y$12$tp1No8bKOg.Ea1sWuArrOuUdX03PbQ6pSp//N2CmYPk.nHl5os5YW', 'user', 'inmaNsyKZKHuI9cACaIGODjsMMMgmjH82NMLhFaTrduIORy8hVSoDKsteWaw', '2025-11-14 19:18:19', '2025-11-14 19:24:40');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_email_unique` (`email`);

--
-- Indeks untuk tabel `articles`
--
ALTER TABLE `articles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `articles_slug_unique` (`slug`),
  ADD KEY `articles_admin_id_foreign` (`admin_id`);

--
-- Indeks untuk tabel `broadcast_histories`
--
ALTER TABLE `broadcast_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `broadcast_histories_admin_id_foreign` (`admin_id`);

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
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `tax_bills`
--
ALTER TABLE `tax_bills`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tax_bills_tax_object_id_foreign` (`tax_object_id`);

--
-- Indeks untuk tabel `tax_objects`
--
ALTER TABLE `tax_objects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tax_objects_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `tax_uploads`
--
ALTER TABLE `tax_uploads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tax_uploads_admin_id_foreign` (`admin_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_nik_unique` (`nik`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `articles`
--
ALTER TABLE `articles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `broadcast_histories`
--
ALTER TABLE `broadcast_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT untuk tabel `tax_bills`
--
ALTER TABLE `tax_bills`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=79;

--
-- AUTO_INCREMENT untuk tabel `tax_objects`
--
ALTER TABLE `tax_objects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT untuk tabel `tax_uploads`
--
ALTER TABLE `tax_uploads`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `articles`
--
ALTER TABLE `articles`
  ADD CONSTRAINT `articles_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `broadcast_histories`
--
ALTER TABLE `broadcast_histories`
  ADD CONSTRAINT `broadcast_histories_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tax_bills`
--
ALTER TABLE `tax_bills`
  ADD CONSTRAINT `tax_bills_tax_object_id_foreign` FOREIGN KEY (`tax_object_id`) REFERENCES `tax_objects` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tax_objects`
--
ALTER TABLE `tax_objects`
  ADD CONSTRAINT `tax_objects_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tax_uploads`
--
ALTER TABLE `tax_uploads`
  ADD CONSTRAINT `tax_uploads_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
