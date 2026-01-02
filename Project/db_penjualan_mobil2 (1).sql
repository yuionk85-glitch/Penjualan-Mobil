-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 30, 2025 at 06:46 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_penjualan_mobil2`
--

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `merk`
--

CREATE TABLE `merk` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_merk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `negara_asal` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `merk`
--

INSERT INTO `merk` (`id`, `nama_merk`, `negara_asal`, `created_at`, `updated_at`) VALUES
(1, 'Toyota', 'Jepang', '2025-12-29 02:10:32', '2025-12-29 02:10:32'),
(2, 'Porsche', 'Jerman', '2025-12-29 02:10:32', '2025-12-29 02:10:32'),
(3, 'Tesla', 'Amerika Serikat', '2025-12-29 02:10:32', '2025-12-29 02:10:32'),
(4, 'Honda', 'Jepang', '2025-12-29 02:10:32', '2025-12-29 02:10:32'),
(5, 'BMW', 'Jerman', '2025-12-29 02:10:32', '2025-12-29 02:10:32'),
(6, 'Mercedes-Benz', 'Jerman', '2025-12-29 02:10:32', '2025-12-29 02:10:32'),
(7, 'Mitsubishi', 'Jepang', '2025-12-29 02:10:32', '2025-12-29 02:10:32');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_11_22_161135_create_mobil_table', 1),
(6, '2025_11_23_131856_create_merk_table', 1),
(7, '2025_12_29_075831_create_transaksi_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `mobil`
--

CREATE TABLE `mobil` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_mobil` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `brand` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tahun` int NOT NULL,
  `stok` int NOT NULL,
  `warna` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `harga` int DEFAULT NULL,
  `kapasitas` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mobil`
--

INSERT INTO `mobil` (`id`, `nama_mobil`, `brand`, `tahun`, `stok`, `warna`, `harga`, `kapasitas`, `created_at`, `updated_at`) VALUES
(1, 'Toyota Supra MK5', 'Toyota', 2021, 3, 'Merah', 200000000, 2, '2025-12-29 02:10:32', '2025-12-29 02:10:32'),
(2, 'Tesla Model S Plaid', 'Tesla', 2024, 4, 'Putih', 350000000, 5, '2025-12-29 02:10:32', '2025-12-29 02:10:32'),
(3, 'Porsche 911 Turbo S', 'Porsche', 2022, 3, 'Hitam', 500000000, 2, '2025-12-29 02:10:32', '2025-12-29 02:10:32'),
(4, 'Honda Civic Type R', 'Honda', 2023, 5, 'Putih', 180000000, 4, '2025-12-29 02:10:32', '2025-12-29 02:10:32'),
(5, 'BMW M4 Competition', 'BMW', 2022, 2, 'Biru', 450000000, 4, '2025-12-29 02:10:32', '2025-12-29 02:10:32'),
(6, 'Mercedes AMG GT', 'Mercedes-Benz', 2021, 1, 'Abu-abu', 520000000, 2, '2025-12-29 02:10:32', '2025-12-29 02:10:32'),
(7, 'Toyota Fortuner GR', 'Toyota', 2023, 6, 'Hitam', 300000000, 7, '2025-12-29 02:10:32', '2025-12-29 02:10:32'),
(8, 'Tesla Model 3', 'Tesla', 2023, 5, 'Merah', 280000000, 5, '2025-12-29 02:10:32', '2025-12-29 02:10:32'),
(9, 'Porsche Cayman GT4', 'Porsche', 2022, 2, 'Kuning', 480000000, 2, '2025-12-29 02:10:32', '2025-12-29 02:10:32'),
(10, 'Mitsubishi Pajero Sport', 'Mitsubishi', 2021, 7, 'Putih', 260000000, 7, '2025-12-29 02:10:32', '2025-12-29 02:10:32');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `mobil_id` bigint UNSIGNED NOT NULL,
  `tanggal_transaksi` date NOT NULL,
  `jumlah` int NOT NULL,
  `total_harga` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('0','1','2') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '2',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_hp` varchar(13) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `nama`, `email`, `role`, `status`, `password`, `no_hp`, `alamat`, `created_at`, `updated_at`) VALUES
(1, 'Ambaminstrator', 'superadmin@gmail.com', '1', 1, '$2y$12$mek3rWlCdf9y9ql8IyvghO2MYnY9t39dX.h2qm/ELINxoWlJAo3QO', '0812345678901', 'Saranjana', '2025-12-29 02:10:28', '2025-12-29 02:10:28'),
(2, 'Andrea Minstaf', 'andrea@gmail.com', '0', 1, '$2y$12$Jq665xDjn5AvwBcU.eMhsev6B9Nt8HifSTalp7xKvJ/yq8x1Zb7Ou', '08557635131', 'Bandung', '2025-12-29 02:10:29', '2025-12-29 02:10:29'),
(3, 'Satria Stecu', 'satria@gmail.com', '2', 1, '$2y$12$Pi12j3OCS9eDBsoF2HdKvejpQqK3lSP4GPWlZ1b5Aq2DU0Bc3Mf/C', '081234111111', 'Surabaya', '2025-12-29 02:10:29', '2025-12-29 02:10:29'),
(4, 'juju', 'juju@gmail.com', '2', 1, '$2y$12$sGgFdzQ3R2OFkdoHq4RDCOZrXn8HQEAUyqCHOZ8U/vEtueOfjnZMa', '081111111111', 'Jakarta', '2025-12-29 02:10:30', '2025-12-29 02:10:30'),
(5, 'muhty', 'muhty@gmail.com', '2', 1, '$2y$12$96.Wl4IrUf0Co5P.bsm.Ken2wJu7C37GimCxPrhozt9qjwqXgGfGC', '082222222222', 'Bandung', '2025-12-29 02:10:30', '2025-12-29 02:10:30'),
(6, 'wak yusak', 'wak yusak@gmail.com', '2', 1, '$2y$12$SVnEN8zCKU481T5MUqfGNen3R8Ldn/YTurkf/WLF1h6Wj8ZEbos16', '083333333333', 'Surabaya', '2025-12-29 02:10:30', '2025-12-29 02:10:30'),
(7, 'aldo belok', 'aldo belok@gmail.com', '2', 1, '$2y$12$/F7.fucKzgq0WmQ2noD3k.wXRx/8L.P4q36KZ.S0y1zBRioSJooyO', '084444444444', 'Medan', '2025-12-29 02:10:31', '2025-12-29 02:10:31'),
(8, 'fadlah starboy', 'fadlah starboy@gmail.com', '2', 1, '$2y$12$wvUhxYCq1dPmI2oRy9sqjuusx/BMcUVKlvxlcOqK.L2l.JHqR2kbe', '085555555555', 'Yogyakarta', '2025-12-29 02:10:31', '2025-12-29 02:10:31'),
(9, 'akbar', 'akbar@gmail.com', '2', 1, '$2y$12$V8j42Mt3f6X1AJsm5dZ5LOsIV/r4r5Hqzdnvj7gknb6L9c7L5Tzwi', '086666666666', 'Semarang', '2025-12-29 02:10:31', '2025-12-29 02:10:31'),
(10, 'eko', 'eko@gmail.com', '2', 1, '$2y$12$XAy//yb0aAEClmLSQYh3CeE06YgGtgK5yGjSFJ.b2XvsXrdjk9F9C', '087777777777', 'Makassar', '2025-12-29 02:10:32', '2025-12-29 02:10:32'),
(11, 'ali gondrong', 'ali gondrong@gmail.com', '2', 1, '$2y$12$FTTSMo31cvQLe6nJAeRxFey8JKw9X6xQ8HflmGbcdKKpkRcj0Bxzi', '088888888888', 'Denpasar', '2025-12-29 02:10:32', '2025-12-29 02:10:32'),
(12, 'koko ridho', 'koko ridho@gmail.com', '2', 1, '$2y$12$knuwA.xDUj16RlWoKwtg6.MVbLXZsRtG5wtEdFmQa91OBtiKOZudi', '089999999999', 'Palembang', '2025-12-29 02:10:32', '2025-12-29 02:10:32');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `merk`
--
ALTER TABLE `merk`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mobil`
--
ALTER TABLE `mobil`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transaksi_user_id_foreign` (`user_id`),
  ADD KEY `transaksi_mobil_id_foreign` (`mobil_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `merk`
--
ALTER TABLE `merk`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `mobil`
--
ALTER TABLE `mobil`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_mobil_id_foreign` FOREIGN KEY (`mobil_id`) REFERENCES `mobil` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transaksi_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
