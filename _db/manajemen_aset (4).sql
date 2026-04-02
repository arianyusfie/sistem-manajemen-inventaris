-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Mar 11, 2026 at 05:26 AM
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
-- Database: `manajemen_aset`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_aset`
--

CREATE TABLE `tbl_aset` (
  `id_aset` int NOT NULL,
  `kode` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `qr_code` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `id_kategori` int NOT NULL,
  `nama_aset` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `tanggal_pembelian` date NOT NULL,
  `nilai_aset` int NOT NULL,
  `id_lokasi` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `detail_aset` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `gambar` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `kondisi` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `aktif` enum('y','t') COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_aset`
--

INSERT INTO `tbl_aset` (`id_aset`, `kode`, `qr_code`, `id_kategori`, `nama_aset`, `tanggal_pembelian`, `nilai_aset`, `id_lokasi`, `detail_aset`, `gambar`, `kondisi`, `aktif`, `created_at`, `updated_at`) VALUES
(69, 'PC-S-PPLG1-01', 'PC-S-PPLG1-01', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG4', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Kurang Baik', 'y', '2025-11-05 14:38:00', '2026-03-06'),
(70, 'PC-S-PPLG1-02', 'PC-S-PPLG1-02', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(71, 'PC-S-PPLG1-03', 'PC-S-PPLG1-03', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(72, 'PC-S-PPLG1-04', 'PC-S-PPLG1-04', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(73, 'PC-S-PPLG1-05', 'PC-S-PPLG1-05', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(74, 'PC-S-PPLG1-06', 'PC-S-PPLG1-06', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(75, 'PC-S-PPLG1-07', 'PC-S-PPLG1-07', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(76, 'PC-S-PPLG1-08', 'PC-S-PPLG1-08', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(77, 'PC-S-PPLG1-09', 'PC-S-PPLG1-09', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(78, 'PC-S-PPLG1-10', 'PC-S-PPLG1-10', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(79, 'PC-S-PPLG1-11', 'PC-S-PPLG1-11', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(80, 'PC-S-PPLG1-12', 'PC-S-PPLG1-12', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(81, 'PC-S-PPLG1-13', 'PC-S-PPLG1-13', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(82, 'PC-S-PPLG1-14', 'PC-S-PPLG1-14', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(83, 'PC-S-PPLG1-15', 'PC-S-PPLG1-15', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(84, 'PC-S-PPLG1-16', 'PC-S-PPLG1-16', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(85, 'PC-S-PPLG1-17', 'PC-S-PPLG1-17', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(86, 'PC-S-PPLG1-18', 'PC-S-PPLG1-18', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(87, 'PC-S-PPLG1-19', 'PC-S-PPLG1-19', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(88, 'PC-S-PPLG1-20', 'PC-S-PPLG1-20', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(89, 'PC-S-PPLG1-21', 'PC-S-PPLG1-21', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(90, 'PC-S-PPLG1-22', 'PC-S-PPLG1-22', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(91, 'PC-S-PPLG1-23', 'PC-S-PPLG1-23', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(92, 'PC-S-PPLG1-24', 'PC-S-PPLG1-24', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(93, 'PC-S-PPLG1-25', 'PC-S-PPLG1-25', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(94, 'PC-S-PPLG1-26', 'PC-S-PPLG1-26', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(95, 'PC-S-PPLG1-27', 'PC-S-PPLG1-27', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(96, 'PC-S-PPLG1-28', 'PC-S-PPLG1-28', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(97, 'PC-S-PPLG1-29', 'PC-S-PPLG1-29', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(98, 'PC-S-PPLG1-30', 'PC-S-PPLG1-30', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(99, 'PC-S-PPLG1-31', 'PC-S-PPLG1-31', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(100, 'PC-S-PPLG1-32', 'PC-S-PPLG1-32', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(101, 'PC-S-PPLG1-33', 'PC-S-PPLG1-33', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(102, 'PC-S-PPLG1-34', 'PC-S-PPLG1-34', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(103, 'PC-S-PPLG1-35', 'PC-S-PPLG1-35', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(104, 'PC-S-PPLG1-36', 'PC-S-PPLG1-36', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(105, 'PC-S-PPLG1-37', 'PC-S-PPLG1-37', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(106, 'PC-S-PPLG1-38', 'PC-S-PPLG1-38', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(107, 'PC-S-PPLG1-39', 'PC-S-PPLG1-39', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(108, 'PC-S-PPLG1-40', 'PC-S-PPLG1-40', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(109, 'PC-S-PPLG1-41', 'PC-S-PPLG1-41', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(110, 'PC-S-PPLG1-42', 'PC-S-PPLG1-42', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Rusak', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(111, 'PC-S-PPLG1-43', 'PC-S-PPLG1-43', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Rusak', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(112, 'PC-S-PPLG1-44', 'PC-S-PPLG1-44', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Rusak', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(113, 'PC-S-PPLG1-45', 'PC-S-PPLG1-45', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Rusak', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(114, 'PC-S-PPLG1-46', 'PC-S-PPLG1-46', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Rusak', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(115, 'PC-S-PPLG1-47', 'PC-S-PPLG1-47', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Rusak', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(116, 'PC-S-PPLG1-48', 'PC-S-PPLG1-48', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Rusak', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(117, 'PC-S-PPLG1-49', 'PC-S-PPLG1-49', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Rusak', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(118, 'PC-S-PPLG1-50', 'PC-S-PPLG1-50', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG1', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Rusak', 'y', '2025-11-05 14:38:00', '2025-11-05'),
(159, 'Monitor-S-PPLG1-01', 'Monitor-S-PPLG1-01', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(160, 'Monitor-S-PPLG1-02', 'Monitor-S-PPLG1-02', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(161, 'Monitor-S-PPLG1-03', 'Monitor-S-PPLG1-03', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(162, 'Monitor-S-PPLG1-04', 'Monitor-S-PPLG1-04', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(163, 'Monitor-S-PPLG1-05', 'Monitor-S-PPLG1-05', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(164, 'Monitor-S-PPLG1-06', 'Monitor-S-PPLG1-06', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(165, 'Monitor-S-PPLG1-07', 'Monitor-S-PPLG1-07', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(166, 'Monitor-S-PPLG1-08', 'Monitor-S-PPLG1-08', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(167, 'Monitor-S-PPLG1-09', 'Monitor-S-PPLG1-09', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(168, 'Monitor-S-PPLG1-10', 'Monitor-S-PPLG1-10', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(169, 'Monitor-S-PPLG1-11', 'Monitor-S-PPLG1-11', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(170, 'Monitor-S-PPLG1-12', 'Monitor-S-PPLG1-12', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(171, 'Monitor-S-PPLG1-13', 'Monitor-S-PPLG1-13', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(172, 'Monitor-S-PPLG1-14', 'Monitor-S-PPLG1-14', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(173, 'Monitor-S-PPLG1-15', 'Monitor-S-PPLG1-15', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(174, 'Monitor-S-PPLG1-16', 'Monitor-S-PPLG1-16', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(175, 'Monitor-S-PPLG1-17', 'Monitor-S-PPLG1-17', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(176, 'Monitor-S-PPLG1-18', 'Monitor-S-PPLG1-18', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(177, 'Monitor-S-PPLG1-19', 'Monitor-S-PPLG1-19', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(178, 'Monitor-S-PPLG1-20', 'Monitor-S-PPLG1-20', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(179, 'Monitor-S-PPLG1-21', 'Monitor-S-PPLG1-21', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(180, 'Monitor-S-PPLG1-22', 'Monitor-S-PPLG1-22', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(181, 'Monitor-S-PPLG1-23', 'Monitor-S-PPLG1-23', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(182, 'Monitor-S-PPLG1-24', 'Monitor-S-PPLG1-24', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(183, 'Monitor-S-PPLG1-25', 'Monitor-S-PPLG1-25', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(184, 'Monitor-S-PPLG1-26', 'Monitor-S-PPLG1-26', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(185, 'Monitor-S-PPLG1-27', 'Monitor-S-PPLG1-27', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(186, 'Monitor-S-PPLG1-28', 'Monitor-S-PPLG1-28', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(187, 'Monitor-S-PPLG1-29', 'Monitor-S-PPLG1-29', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(188, 'Monitor-S-PPLG1-30', 'Monitor-S-PPLG1-30', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(189, 'Monitor-S-PPLG1-31', 'Monitor-S-PPLG1-31', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(190, 'Monitor-S-PPLG1-32', 'Monitor-S-PPLG1-32', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(191, 'Monitor-S-PPLG1-33', 'Monitor-S-PPLG1-33', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(192, 'Monitor-S-PPLG1-34', 'Monitor-S-PPLG1-34', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(193, 'Monitor-S-PPLG1-35', 'Monitor-S-PPLG1-35', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(194, 'Monitor-S-PPLG1-36', 'Monitor-S-PPLG1-36', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(195, 'Monitor-S-PPLG1-37', 'Monitor-S-PPLG1-37', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(196, 'Monitor-S-PPLG1-38', 'Monitor-S-PPLG1-38', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(197, 'Monitor-S-PPLG1-39', 'Monitor-S-PPLG1-39', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(198, 'Monitor-S-PPLG1-40', 'Monitor-S-PPLG1-40', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG1', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-05 14:52:26', '2025-11-05'),
(199, 'Keyboard-S-PPLG1-01', 'Keyboard-S-PPLG1-01', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(200, 'Keyboard-S-PPLG1-02', 'Keyboard-S-PPLG1-02', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(201, 'Keyboard-S-PPLG1-03', 'Keyboard-S-PPLG1-03', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(202, 'Keyboard-S-PPLG1-04', 'Keyboard-S-PPLG1-04', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(203, 'Keyboard-S-PPLG1-05', 'Keyboard-S-PPLG1-05', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(204, 'Keyboard-S-PPLG1-06', 'Keyboard-S-PPLG1-06', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(205, 'Keyboard-S-PPLG1-07', 'Keyboard-S-PPLG1-07', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(206, 'Keyboard-S-PPLG1-08', 'Keyboard-S-PPLG1-08', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(207, 'Keyboard-S-PPLG1-09', 'Keyboard-S-PPLG1-09', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(208, 'Keyboard-S-PPLG1-10', 'Keyboard-S-PPLG1-10', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(209, 'Keyboard-S-PPLG1-11', 'Keyboard-S-PPLG1-11', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(210, 'Keyboard-S-PPLG1-12', 'Keyboard-S-PPLG1-12', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(211, 'Keyboard-S-PPLG1-13', 'Keyboard-S-PPLG1-13', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(212, 'Keyboard-S-PPLG1-14', 'Keyboard-S-PPLG1-14', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(213, 'Keyboard-S-PPLG1-15', 'Keyboard-S-PPLG1-15', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(214, 'Keyboard-S-PPLG1-16', 'Keyboard-S-PPLG1-16', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(215, 'Keyboard-S-PPLG1-17', 'Keyboard-S-PPLG1-17', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(216, 'Keyboard-S-PPLG1-18', 'Keyboard-S-PPLG1-18', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(217, 'Keyboard-S-PPLG1-19', 'Keyboard-S-PPLG1-19', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(218, 'Keyboard-S-PPLG1-20', 'Keyboard-S-PPLG1-20', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(219, 'Keyboard-S-PPLG1-21', 'Keyboard-S-PPLG1-21', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(220, 'Keyboard-S-PPLG1-22', 'Keyboard-S-PPLG1-22', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(221, 'Keyboard-S-PPLG1-23', 'Keyboard-S-PPLG1-23', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(222, 'Keyboard-S-PPLG1-24', 'Keyboard-S-PPLG1-24', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(223, 'Keyboard-S-PPLG1-25', 'Keyboard-S-PPLG1-25', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(224, 'Keyboard-S-PPLG1-26', 'Keyboard-S-PPLG1-26', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(225, 'Keyboard-S-PPLG1-27', 'Keyboard-S-PPLG1-27', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(226, 'Keyboard-S-PPLG1-28', 'Keyboard-S-PPLG1-28', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(227, 'Keyboard-S-PPLG1-29', 'Keyboard-S-PPLG1-29', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(228, 'Keyboard-S-PPLG1-30', 'Keyboard-S-PPLG1-30', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(229, 'Keyboard-S-PPLG1-31', 'Keyboard-S-PPLG1-31', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(230, 'Keyboard-S-PPLG1-32', 'Keyboard-S-PPLG1-32', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(231, 'Keyboard-S-PPLG1-33', 'Keyboard-S-PPLG1-33', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(232, 'Keyboard-S-PPLG1-34', 'Keyboard-S-PPLG1-34', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(233, 'Keyboard-S-PPLG1-35', 'Keyboard-S-PPLG1-35', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(234, 'Keyboard-S-PPLG1-36', 'Keyboard-S-PPLG1-36', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(235, 'Keyboard-S-PPLG1-37', 'Keyboard-S-PPLG1-37', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(236, 'Keyboard-S-PPLG1-38', 'Keyboard-S-PPLG1-38', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(237, 'Keyboard-S-PPLG1-39', 'Keyboard-S-PPLG1-39', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(238, 'Keyboard-S-PPLG1-40', 'Keyboard-S-PPLG1-40', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(239, 'Keyboard-S-PPLG1-41', 'Keyboard-S-PPLG1-41', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG1', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-05 15:08:25', '2025-11-05'),
(262, 'Mouse-S-PPLG1-01', 'Mouse-S-PPLG1-01', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(263, 'Mouse-S-PPLG1-02', 'Mouse-S-PPLG1-02', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(264, 'Mouse-S-PPLG1-03', 'Mouse-S-PPLG1-03', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(265, 'Mouse-S-PPLG1-04', 'Mouse-S-PPLG1-04', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(266, 'Mouse-S-PPLG1-05', 'Mouse-S-PPLG1-05', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(267, 'Mouse-S-PPLG1-06', 'Mouse-S-PPLG1-06', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(268, 'Mouse-S-PPLG1-07', 'Mouse-S-PPLG1-07', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(269, 'Mouse-S-PPLG1-08', 'Mouse-S-PPLG1-08', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(270, 'Mouse-S-PPLG1-09', 'Mouse-S-PPLG1-09', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(271, 'Mouse-S-PPLG1-10', 'Mouse-S-PPLG1-10', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(272, 'Mouse-S-PPLG1-11', 'Mouse-S-PPLG1-11', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(273, 'Mouse-S-PPLG1-12', 'Mouse-S-PPLG1-12', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(274, 'Mouse-S-PPLG1-13', 'Mouse-S-PPLG1-13', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(275, 'Mouse-S-PPLG1-14', 'Mouse-S-PPLG1-14', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(276, 'Mouse-S-PPLG1-15', 'Mouse-S-PPLG1-15', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(277, 'Mouse-S-PPLG1-16', 'Mouse-S-PPLG1-16', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(278, 'Mouse-S-PPLG1-17', 'Mouse-S-PPLG1-17', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(279, 'Mouse-S-PPLG1-18', 'Mouse-S-PPLG1-18', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(280, 'Mouse-S-PPLG1-19', 'Mouse-S-PPLG1-19', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(281, 'Mouse-S-PPLG1-20', 'Mouse-S-PPLG1-20', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(282, 'Mouse-S-PPLG1-21', 'Mouse-S-PPLG1-21', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(283, 'Mouse-S-PPLG1-22', 'Mouse-S-PPLG1-22', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(284, 'Mouse-S-PPLG1-23', 'Mouse-S-PPLG1-23', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(285, 'Mouse-S-PPLG1-24', 'Mouse-S-PPLG1-24', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(286, 'Mouse-S-PPLG1-25', 'Mouse-S-PPLG1-25', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(287, 'Mouse-S-PPLG1-26', 'Mouse-S-PPLG1-26', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(288, 'Mouse-S-PPLG1-27', 'Mouse-S-PPLG1-27', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(289, 'Mouse-S-PPLG1-28', 'Mouse-S-PPLG1-28', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(290, 'Mouse-S-PPLG1-29', 'Mouse-S-PPLG1-29', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(291, 'Mouse-S-PPLG1-30', 'Mouse-S-PPLG1-30', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(292, 'Mouse-S-PPLG1-31', 'Mouse-S-PPLG1-31', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(293, 'Mouse-S-PPLG1-32', 'Mouse-S-PPLG1-32', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(294, 'Mouse-S-PPLG1-33', 'Mouse-S-PPLG1-33', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(295, 'Mouse-S-PPLG1-34', 'Mouse-S-PPLG1-34', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(296, 'Mouse-S-PPLG1-35', 'Mouse-S-PPLG1-35', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(297, 'Mouse-S-PPLG1-36', 'Mouse-S-PPLG1-36', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(298, 'Mouse-S-PPLG1-37', 'Mouse-S-PPLG1-37', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(299, 'Mouse-S-PPLG1-38', 'Mouse-S-PPLG1-38', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(300, 'Mouse-S-PPLG1-39', 'Mouse-S-PPLG1-39', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(301, 'Mouse-S-PPLG1-40', 'Mouse-S-PPLG1-40', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(302, 'Mouse-S-PPLG1-41', 'Mouse-S-PPLG1-41', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(303, 'Mouse-S-PPLG1-42', 'Mouse-S-PPLG1-42', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(304, 'Mouse-S-PPLG1-43', 'Mouse-S-PPLG1-43', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Rusak', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(305, 'Mouse-S-PPLG1-44', 'Mouse-S-PPLG1-44', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Rusak', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(306, 'Mouse-S-PPLG1-45', 'Mouse-S-PPLG1-45', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG1', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Rusak', 'y', '2025-11-05 15:20:28', '2025-11-05'),
(325, 'Headphone-X-PPLG1-01', 'Headphone-X-PPLG1-01', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(326, 'Headphone-X-PPLG1-02', 'Headphone-X-PPLG1-02', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(327, 'Headphone-X-PPLG1-03', 'Headphone-X-PPLG1-03', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(328, 'Headphone-X-PPLG1-04', 'Headphone-X-PPLG1-04', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(329, 'Headphone-X-PPLG1-05', 'Headphone-X-PPLG1-05', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(330, 'Headphone-X-PPLG1-06', 'Headphone-X-PPLG1-06', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(331, 'Headphone-X-PPLG1-07', 'Headphone-X-PPLG1-07', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(332, 'Headphone-X-PPLG1-08', 'Headphone-X-PPLG1-08', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(333, 'Headphone-X-PPLG1-09', 'Headphone-X-PPLG1-09', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(334, 'Headphone-X-PPLG1-10', 'Headphone-X-PPLG1-10', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(335, 'Headphone-X-PPLG1-11', 'Headphone-X-PPLG1-11', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(336, 'Headphone-X-PPLG1-12', 'Headphone-X-PPLG1-12', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(337, 'Headphone-X-PPLG1-13', 'Headphone-X-PPLG1-13', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(338, 'Headphone-X-PPLG1-14', 'Headphone-X-PPLG1-14', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(339, 'Headphone-X-PPLG1-15', 'Headphone-X-PPLG1-15', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(340, 'Headphone-X-PPLG1-16', 'Headphone-X-PPLG1-16', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(341, 'Headphone-X-PPLG1-17', 'Headphone-X-PPLG1-17', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(342, 'Headphone-X-PPLG1-18', 'Headphone-X-PPLG1-18', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(343, 'Headphone-X-PPLG1-19', 'Headphone-X-PPLG1-19', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(344, 'Headphone-X-PPLG1-20', 'Headphone-X-PPLG1-20', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(345, 'Headphone-X-PPLG1-21', 'Headphone-X-PPLG1-21', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(346, 'Headphone-X-PPLG1-22', 'Headphone-X-PPLG1-22', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(347, 'Headphone-X-PPLG1-23', 'Headphone-X-PPLG1-23', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(348, 'Headphone-X-PPLG1-24', 'Headphone-X-PPLG1-24', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(349, 'Headphone-X-PPLG1-25', 'Headphone-X-PPLG1-25', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(350, 'Headphone-X-PPLG1-26', 'Headphone-X-PPLG1-26', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(351, 'Headphone-X-PPLG1-27', 'Headphone-X-PPLG1-27', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(352, 'Headphone-X-PPLG1-28', 'Headphone-X-PPLG1-28', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(353, 'Headphone-X-PPLG1-29', 'Headphone-X-PPLG1-29', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(354, 'Headphone-X-PPLG1-30', 'Headphone-X-PPLG1-30', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(355, 'Headphone-X-PPLG1-31', 'Headphone-X-PPLG1-31', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(356, 'Headphone-X-PPLG1-32', 'Headphone-X-PPLG1-32', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(357, 'Headphone-X-PPLG1-33', 'Headphone-X-PPLG1-33', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(358, 'Headphone-X-PPLG1-34', 'Headphone-X-PPLG1-34', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(359, 'Headphone-X-PPLG1-35', 'Headphone-X-PPLG1-35', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(360, 'Headphone-X-PPLG1-36', 'Headphone-X-PPLG1-36', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(361, 'Headphone-X-PPLG1-37', 'Headphone-X-PPLG1-37', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(362, 'Headphone-X-PPLG1-38', 'Headphone-X-PPLG1-38', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(363, 'Headphone-X-PPLG1-39', 'Headphone-X-PPLG1-39', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(364, 'Headphone-X-PPLG1-40', 'Headphone-X-PPLG1-40', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-05 15:27:40', '2025-11-05'),
(388, 'Headphone-X-PPLG1-41', 'Headphone-X-PPLG1-41', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(389, 'Headphone-X-PPLG1-42', 'Headphone-X-PPLG1-42', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(390, 'Headphone-X-PPLG1-43', 'Headphone-X-PPLG1-43', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(391, 'Headphone-X-PPLG1-44', 'Headphone-X-PPLG1-44', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(392, 'Headphone-X-PPLG1-45', 'Headphone-X-PPLG1-45', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(393, 'Headphone-X-PPLG1-46', 'Headphone-X-PPLG1-46', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(394, 'Headphone-X-PPLG1-47', 'Headphone-X-PPLG1-47', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(395, 'Headphone-X-PPLG1-48', 'Headphone-X-PPLG1-48', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(396, 'Headphone-X-PPLG1-49', 'Headphone-X-PPLG1-49', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(397, 'Headphone-X-PPLG1-50', 'Headphone-X-PPLG1-50', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(398, 'Headphone-X-PPLG1-51', 'Headphone-X-PPLG1-51', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(399, 'Headphone-X-PPLG1-52', 'Headphone-X-PPLG1-52', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(400, 'Headphone-X-PPLG1-53', 'Headphone-X-PPLG1-53', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05');
INSERT INTO `tbl_aset` (`id_aset`, `kode`, `qr_code`, `id_kategori`, `nama_aset`, `tanggal_pembelian`, `nilai_aset`, `id_lokasi`, `detail_aset`, `gambar`, `kondisi`, `aktif`, `created_at`, `updated_at`) VALUES
(401, 'Headphone-X-PPLG1-54', 'Headphone-X-PPLG1-54', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(402, 'Headphone-X-PPLG1-55', 'Headphone-X-PPLG1-55', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(403, 'Headphone-X-PPLG1-56', 'Headphone-X-PPLG1-56', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(404, 'Headphone-X-PPLG1-57', 'Headphone-X-PPLG1-57', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(405, 'Headphone-X-PPLG1-58', 'Headphone-X-PPLG1-58', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(406, 'Headphone-X-PPLG1-59', 'Headphone-X-PPLG1-59', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(407, 'Headphone-X-PPLG1-60', 'Headphone-X-PPLG1-60', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(408, 'Headphone-X-PPLG1-61', 'Headphone-X-PPLG1-61', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(409, 'Headphone-X-PPLG1-62', 'Headphone-X-PPLG1-62', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(410, 'Headphone-X-PPLG1-63', 'Headphone-X-PPLG1-63', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(411, 'Headphone-X-PPLG1-64', 'Headphone-X-PPLG1-64', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(412, 'Headphone-X-PPLG1-65', 'Headphone-X-PPLG1-65', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(413, 'Headphone-X-PPLG1-66', 'Headphone-X-PPLG1-66', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(414, 'Headphone-X-PPLG1-67', 'Headphone-X-PPLG1-67', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(415, 'Headphone-X-PPLG1-68', 'Headphone-X-PPLG1-68', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(416, 'Headphone-X-PPLG1-69', 'Headphone-X-PPLG1-69', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(417, 'Headphone-X-PPLG1-70', 'Headphone-X-PPLG1-70', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(418, 'Headphone-X-PPLG1-71', 'Headphone-X-PPLG1-71', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(419, 'Headphone-X-PPLG1-72', 'Headphone-X-PPLG1-72', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(420, 'Headphone-X-PPLG1-73', 'Headphone-X-PPLG1-73', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(421, 'Headphone-X-PPLG1-74', 'Headphone-X-PPLG1-74', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(422, 'Headphone-X-PPLG1-75', 'Headphone-X-PPLG1-75', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(423, 'Headphone-X-PPLG1-76', 'Headphone-X-PPLG1-76', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(424, 'Headphone-X-PPLG1-77', 'Headphone-X-PPLG1-77', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(425, 'Headphone-X-PPLG1-78', 'Headphone-X-PPLG1-78', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(426, 'Headphone-X-PPLG1-79', 'Headphone-X-PPLG1-79', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(427, 'Headphone-X-PPLG1-80', 'Headphone-X-PPLG1-80', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(428, 'Headphone-X-PPLG1-81', 'Headphone-X-PPLG1-81', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(429, 'Headphone-X-PPLG1-82', 'Headphone-X-PPLG1-82', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(430, 'Headphone-X-PPLG1-83', 'Headphone-X-PPLG1-83', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(431, 'Headphone-X-PPLG1-84', 'Headphone-X-PPLG1-84', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(432, 'Headphone-X-PPLG1-85', 'Headphone-X-PPLG1-85', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(433, 'Headphone-X-PPLG1-86', 'Headphone-X-PPLG1-86', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(434, 'Headphone-X-PPLG1-87', 'Headphone-X-PPLG1-87', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(435, 'Headphone-X-PPLG1-88', 'Headphone-X-PPLG1-88', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(436, 'Headphone-X-PPLG1-89', 'Headphone-X-PPLG1-89', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(437, 'Headphone-X-PPLG1-90', 'Headphone-X-PPLG1-90', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(438, 'Headphone-X-PPLG1-91', 'Headphone-X-PPLG1-91', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(439, 'Headphone-X-PPLG1-92', 'Headphone-X-PPLG1-92', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(440, 'Headphone-X-PPLG1-93', 'Headphone-X-PPLG1-93', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(441, 'Headphone-X-PPLG1-94', 'Headphone-X-PPLG1-94', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(442, 'Headphone-X-PPLG1-95', 'Headphone-X-PPLG1-95', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(443, 'Headphone-X-PPLG1-96', 'Headphone-X-PPLG1-96', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(444, 'Headphone-X-PPLG1-97', 'Headphone-X-PPLG1-97', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(445, 'Headphone-X-PPLG1-98', 'Headphone-X-PPLG1-98', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(446, 'Headphone-X-PPLG1-99', 'Headphone-X-PPLG1-99', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(447, 'Headphone-X-PPLG1-100', 'Headphone-X-PPLG1-100', 12, 'Headphone', '2019-11-05', 60000, 'PPLG1', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-05 15:33:47', '2025-11-05'),
(451, 'PC-S-PPLG2-01', 'PC-S-PPLG2-01', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(452, 'PC-S-PPLG2-02', 'PC-S-PPLG2-02', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(453, 'PC-S-PPLG2-03', 'PC-S-PPLG2-03', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(454, 'PC-S-PPLG2-04', 'PC-S-PPLG2-04', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(455, 'PC-S-PPLG2-05', 'PC-S-PPLG2-05', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(456, 'PC-S-PPLG2-06', 'PC-S-PPLG2-06', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(457, 'PC-S-PPLG2-07', 'PC-S-PPLG2-07', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(458, 'PC-S-PPLG2-08', 'PC-S-PPLG2-08', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(459, 'PC-S-PPLG2-09', 'PC-S-PPLG2-09', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(460, 'PC-S-PPLG2-10', 'PC-S-PPLG2-10', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(461, 'PC-S-PPLG2-11', 'PC-S-PPLG2-11', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(462, 'PC-S-PPLG2-12', 'PC-S-PPLG2-12', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(463, 'PC-S-PPLG2-13', 'PC-S-PPLG2-13', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(464, 'PC-S-PPLG2-14', 'PC-S-PPLG2-14', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(465, 'PC-S-PPLG2-15', 'PC-S-PPLG2-15', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(466, 'PC-S-PPLG2-16', 'PC-S-PPLG2-16', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(467, 'PC-S-PPLG2-17', 'PC-S-PPLG2-17', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(468, 'PC-S-PPLG2-18', 'PC-S-PPLG2-18', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(469, 'PC-S-PPLG2-19', 'PC-S-PPLG2-19', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(470, 'PC-S-PPLG2-20', 'PC-S-PPLG2-20', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(471, 'PC-S-PPLG2-21', 'PC-S-PPLG2-21', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(472, 'PC-S-PPLG2-22', 'PC-S-PPLG2-22', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(473, 'PC-S-PPLG2-23', 'PC-S-PPLG2-23', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(474, 'PC-S-PPLG2-24', 'PC-S-PPLG2-24', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(475, 'PC-S-PPLG2-25', 'PC-S-PPLG2-25', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(476, 'PC-S-PPLG2-26', 'PC-S-PPLG2-26', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(477, 'PC-S-PPLG2-27', 'PC-S-PPLG2-27', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(478, 'PC-S-PPLG2-28', 'PC-S-PPLG2-28', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(479, 'PC-S-PPLG2-29', 'PC-S-PPLG2-29', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(480, 'PC-S-PPLG2-30', 'PC-S-PPLG2-30', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-12'),
(481, 'PC-S-PPLG2-31', 'PC-S-PPLG2-31', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(482, 'PC-S-PPLG2-32', 'PC-S-PPLG2-32', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(483, 'PC-S-PPLG2-33', 'PC-S-PPLG2-33', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(484, 'PC-S-PPLG2-34', 'PC-S-PPLG2-34', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(485, 'PC-S-PPLG2-35', 'PC-S-PPLG2-35', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(486, 'PC-S-PPLG2-36', 'PC-S-PPLG2-36', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 13:45:11', '2025-11-06'),
(514, 'Monitor-S-PPLG2-01', 'Monitor-S-PPLG2-01', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(515, 'Monitor-S-PPLG2-02', 'Monitor-S-PPLG2-02', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(516, 'Monitor-S-PPLG2-03', 'Monitor-S-PPLG2-03', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(517, 'Monitor-S-PPLG2-04', 'Monitor-S-PPLG2-04', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(518, 'Monitor-S-PPLG2-05', 'Monitor-S-PPLG2-05', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(519, 'Monitor-S-PPLG2-06', 'Monitor-S-PPLG2-06', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(520, 'Monitor-S-PPLG2-07', 'Monitor-S-PPLG2-07', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(521, 'Monitor-S-PPLG2-08', 'Monitor-S-PPLG2-08', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(522, 'Monitor-S-PPLG2-09', 'Monitor-S-PPLG2-09', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(523, 'Monitor-S-PPLG2-10', 'Monitor-S-PPLG2-10', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(524, 'Monitor-S-PPLG2-11', 'Monitor-S-PPLG2-11', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(525, 'Monitor-S-PPLG2-12', 'Monitor-S-PPLG2-12', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(526, 'Monitor-S-PPLG2-13', 'Monitor-S-PPLG2-13', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(527, 'Monitor-S-PPLG2-14', 'Monitor-S-PPLG2-14', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(528, 'Monitor-S-PPLG2-15', 'Monitor-S-PPLG2-15', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(529, 'Monitor-S-PPLG2-16', 'Monitor-S-PPLG2-16', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(530, 'Monitor-S-PPLG2-17', 'Monitor-S-PPLG2-17', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(531, 'Monitor-S-PPLG2-18', 'Monitor-S-PPLG2-18', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(532, 'Monitor-S-PPLG2-19', 'Monitor-S-PPLG2-19', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(533, 'Monitor-S-PPLG2-20', 'Monitor-S-PPLG2-20', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(534, 'Monitor-S-PPLG2-21', 'Monitor-S-PPLG2-21', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(535, 'Monitor-S-PPLG2-22', 'Monitor-S-PPLG2-22', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(536, 'Monitor-S-PPLG2-23', 'Monitor-S-PPLG2-23', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(537, 'Monitor-S-PPLG2-24', 'Monitor-S-PPLG2-24', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(538, 'Monitor-S-PPLG2-25', 'Monitor-S-PPLG2-25', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(539, 'Monitor-S-PPLG2-26', 'Monitor-S-PPLG2-26', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(540, 'Monitor-S-PPLG2-27', 'Monitor-S-PPLG2-27', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(541, 'Monitor-S-PPLG2-28', 'Monitor-S-PPLG2-28', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(542, 'Monitor-S-PPLG2-29', 'Monitor-S-PPLG2-29', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(543, 'Monitor-S-PPLG2-30', 'Monitor-S-PPLG2-30', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(544, 'Monitor-S-PPLG2-31', 'Monitor-S-PPLG2-31', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(545, 'Monitor-S-PPLG2-32', 'Monitor-S-PPLG2-32', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(546, 'Monitor-S-PPLG2-33', 'Monitor-S-PPLG2-33', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(547, 'Monitor-S-PPLG2-34', 'Monitor-S-PPLG2-34', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(548, 'Monitor-S-PPLG2-35', 'Monitor-S-PPLG2-35', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(549, 'Monitor-S-PPLG2-36', 'Monitor-S-PPLG2-36', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG2', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 13:51:29', '2025-11-06'),
(577, 'Keyboard-S-PPLG2-01', 'Keyboard-S-PPLG2-01', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(578, 'Keyboard-S-PPLG2-02', 'Keyboard-S-PPLG2-02', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(579, 'Keyboard-S-PPLG2-03', 'Keyboard-S-PPLG2-03', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(580, 'Keyboard-S-PPLG2-04', 'Keyboard-S-PPLG2-04', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(581, 'Keyboard-S-PPLG2-05', 'Keyboard-S-PPLG2-05', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(582, 'Keyboard-S-PPLG2-06', 'Keyboard-S-PPLG2-06', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(583, 'Keyboard-S-PPLG2-07', 'Keyboard-S-PPLG2-07', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(584, 'Keyboard-S-PPLG2-08', 'Keyboard-S-PPLG2-08', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(585, 'Keyboard-S-PPLG2-09', 'Keyboard-S-PPLG2-09', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(586, 'Keyboard-S-PPLG2-10', 'Keyboard-S-PPLG2-10', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(587, 'Keyboard-S-PPLG2-11', 'Keyboard-S-PPLG2-11', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(588, 'Keyboard-S-PPLG2-12', 'Keyboard-S-PPLG2-12', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(589, 'Keyboard-S-PPLG2-13', 'Keyboard-S-PPLG2-13', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(590, 'Keyboard-S-PPLG2-14', 'Keyboard-S-PPLG2-14', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(591, 'Keyboard-S-PPLG2-15', 'Keyboard-S-PPLG2-15', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(592, 'Keyboard-S-PPLG2-16', 'Keyboard-S-PPLG2-16', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(593, 'Keyboard-S-PPLG2-17', 'Keyboard-S-PPLG2-17', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(594, 'Keyboard-S-PPLG2-18', 'Keyboard-S-PPLG2-18', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(595, 'Keyboard-S-PPLG2-19', 'Keyboard-S-PPLG2-19', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(596, 'Keyboard-S-PPLG2-20', 'Keyboard-S-PPLG2-20', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(597, 'Keyboard-S-PPLG2-21', 'Keyboard-S-PPLG2-21', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(598, 'Keyboard-S-PPLG2-22', 'Keyboard-S-PPLG2-22', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(599, 'Keyboard-S-PPLG2-23', 'Keyboard-S-PPLG2-23', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(600, 'Keyboard-S-PPLG2-24', 'Keyboard-S-PPLG2-24', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(601, 'Keyboard-S-PPLG2-25', 'Keyboard-S-PPLG2-25', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(602, 'Keyboard-S-PPLG2-26', 'Keyboard-S-PPLG2-26', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(603, 'Keyboard-S-PPLG2-27', 'Keyboard-S-PPLG2-27', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(604, 'Keyboard-S-PPLG2-28', 'Keyboard-S-PPLG2-28', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(605, 'Keyboard-S-PPLG2-29', 'Keyboard-S-PPLG2-29', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(606, 'Keyboard-S-PPLG2-30', 'Keyboard-S-PPLG2-30', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(607, 'Keyboard-S-PPLG2-31', 'Keyboard-S-PPLG2-31', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(608, 'Keyboard-S-PPLG2-32', 'Keyboard-S-PPLG2-32', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(609, 'Keyboard-S-PPLG2-33', 'Keyboard-S-PPLG2-33', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(610, 'Keyboard-S-PPLG2-34', 'Keyboard-S-PPLG2-34', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(611, 'Keyboard-S-PPLG2-35', 'Keyboard-S-PPLG2-35', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(612, 'Keyboard-S-PPLG2-36', 'Keyboard-S-PPLG2-36', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG2', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 13:54:06', '2025-11-06'),
(640, 'Mouse-S-PPLG2-01', 'Mouse-S-PPLG2-01', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(641, 'Mouse-S-PPLG2-02', 'Mouse-S-PPLG2-02', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(642, 'Mouse-S-PPLG2-03', 'Mouse-S-PPLG2-03', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(643, 'Mouse-S-PPLG2-04', 'Mouse-S-PPLG2-04', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(644, 'Mouse-S-PPLG2-05', 'Mouse-S-PPLG2-05', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(645, 'Mouse-S-PPLG2-06', 'Mouse-S-PPLG2-06', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(646, 'Mouse-S-PPLG2-07', 'Mouse-S-PPLG2-07', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(647, 'Mouse-S-PPLG2-08', 'Mouse-S-PPLG2-08', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(648, 'Mouse-S-PPLG2-09', 'Mouse-S-PPLG2-09', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(649, 'Mouse-S-PPLG2-10', 'Mouse-S-PPLG2-10', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(650, 'Mouse-S-PPLG2-11', 'Mouse-S-PPLG2-11', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(651, 'Mouse-S-PPLG2-12', 'Mouse-S-PPLG2-12', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(652, 'Mouse-S-PPLG2-13', 'Mouse-S-PPLG2-13', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(653, 'Mouse-S-PPLG2-14', 'Mouse-S-PPLG2-14', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(654, 'Mouse-S-PPLG2-15', 'Mouse-S-PPLG2-15', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(655, 'Mouse-S-PPLG2-16', 'Mouse-S-PPLG2-16', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(656, 'Mouse-S-PPLG2-17', 'Mouse-S-PPLG2-17', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(657, 'Mouse-S-PPLG2-18', 'Mouse-S-PPLG2-18', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(658, 'Mouse-S-PPLG2-19', 'Mouse-S-PPLG2-19', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(659, 'Mouse-S-PPLG2-20', 'Mouse-S-PPLG2-20', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(660, 'Mouse-S-PPLG2-21', 'Mouse-S-PPLG2-21', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(661, 'Mouse-S-PPLG2-22', 'Mouse-S-PPLG2-22', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(662, 'Mouse-S-PPLG2-23', 'Mouse-S-PPLG2-23', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(663, 'Mouse-S-PPLG2-24', 'Mouse-S-PPLG2-24', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(664, 'Mouse-S-PPLG2-25', 'Mouse-S-PPLG2-25', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(665, 'Mouse-S-PPLG2-26', 'Mouse-S-PPLG2-26', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(666, 'Mouse-S-PPLG2-27', 'Mouse-S-PPLG2-27', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(667, 'Mouse-S-PPLG2-28', 'Mouse-S-PPLG2-28', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(668, 'Mouse-S-PPLG2-29', 'Mouse-S-PPLG2-29', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(669, 'Mouse-S-PPLG2-30', 'Mouse-S-PPLG2-30', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(670, 'Mouse-S-PPLG2-31', 'Mouse-S-PPLG2-31', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(671, 'Mouse-S-PPLG2-32', 'Mouse-S-PPLG2-32', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(672, 'Mouse-S-PPLG2-33', 'Mouse-S-PPLG2-33', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(673, 'Mouse-S-PPLG2-34', 'Mouse-S-PPLG2-34', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(674, 'Mouse-S-PPLG2-35', 'Mouse-S-PPLG2-35', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(675, 'Mouse-S-PPLG2-36', 'Mouse-S-PPLG2-36', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 13:56:38', '2025-11-06'),
(703, 'Headphone-X-PPLG2-01', 'Headphone-X-PPLG2-01', 12, 'Headphone', '2019-11-05', 60000, 'PPLG2', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 14:01:04', '2025-11-06'),
(704, 'Headphone-X-PPLG2-02', 'Headphone-X-PPLG2-02', 12, 'Headphone', '2019-11-05', 60000, 'PPLG2', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 14:01:04', '2025-11-06'),
(705, 'Headphone-X-PPLG2-03', 'Headphone-X-PPLG2-03', 12, 'Headphone', '2019-11-05', 60000, 'PPLG2', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 14:01:04', '2025-11-06'),
(706, 'Headphone-X-PPLG2-04', 'Headphone-X-PPLG2-04', 12, 'Headphone', '2019-11-05', 60000, 'PPLG2', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 14:01:04', '2025-11-06'),
(707, 'Headphone-X-PPLG2-05', 'Headphone-X-PPLG2-05', 12, 'Headphone', '2019-11-05', 60000, 'PPLG2', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 14:01:04', '2025-11-06'),
(708, 'Headphone-X-PPLG2-06', 'Headphone-X-PPLG2-06', 12, 'Headphone', '2019-11-05', 60000, 'PPLG2', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 14:01:04', '2025-11-06'),
(709, 'Headphone-X-PPLG2-07', 'Headphone-X-PPLG2-07', 12, 'Headphone', '2019-11-05', 60000, 'PPLG2', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 14:01:04', '2025-11-06'),
(710, 'Headphone-X-PPLG2-08', 'Headphone-X-PPLG2-08', 12, 'Headphone', '2019-11-05', 60000, 'PPLG2', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 14:01:04', '2025-11-06'),
(711, 'Headphone-X-PPLG2-09', 'Headphone-X-PPLG2-09', 12, 'Headphone', '2019-11-05', 60000, 'PPLG2', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 14:01:04', '2025-11-06'),
(712, 'Headphone-X-PPLG2-10', 'Headphone-X-PPLG2-10', 12, 'Headphone', '2019-11-05', 60000, 'PPLG2', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 14:01:04', '2025-11-06'),
(713, 'Headphone-X-PPLG2-11', 'Headphone-X-PPLG2-11', 12, 'Headphone', '2019-11-05', 60000, 'PPLG2', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 14:01:04', '2025-11-06'),
(714, 'Headphone-X-PPLG2-12', 'Headphone-X-PPLG2-12', 12, 'Headphone', '2019-11-05', 60000, 'PPLG2', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 14:01:04', '2025-11-06'),
(715, 'Headphone-X-PPLG2-13', 'Headphone-X-PPLG2-13', 12, 'Headphone', '2019-11-05', 60000, 'PPLG2', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 14:01:04', '2025-11-06'),
(718, 'PC-S-PPLG3-01', 'PC-S-PPLG3-01', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(719, 'PC-S-PPLG3-02', 'PC-S-PPLG3-02', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(720, 'PC-S-PPLG3-03', 'PC-S-PPLG3-03', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(721, 'PC-S-PPLG3-04', 'PC-S-PPLG3-04', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(722, 'PC-S-PPLG3-05', 'PC-S-PPLG3-05', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(723, 'PC-S-PPLG3-06', 'PC-S-PPLG3-06', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(724, 'PC-S-PPLG3-07', 'PC-S-PPLG3-07', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(725, 'PC-S-PPLG3-08', 'PC-S-PPLG3-08', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(726, 'PC-S-PPLG3-09', 'PC-S-PPLG3-09', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(727, 'PC-S-PPLG3-10', 'PC-S-PPLG3-10', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(728, 'PC-S-PPLG3-11', 'PC-S-PPLG3-11', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(729, 'PC-S-PPLG3-12', 'PC-S-PPLG3-12', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(730, 'PC-S-PPLG3-13', 'PC-S-PPLG3-13', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(731, 'PC-S-PPLG3-14', 'PC-S-PPLG3-14', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(732, 'PC-S-PPLG3-15', 'PC-S-PPLG3-15', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(733, 'PC-S-PPLG3-16', 'PC-S-PPLG3-16', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(734, 'PC-S-PPLG3-17', 'PC-S-PPLG3-17', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(735, 'PC-S-PPLG3-18', 'PC-S-PPLG3-18', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(736, 'PC-S-PPLG3-19', 'PC-S-PPLG3-19', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(737, 'PC-S-PPLG3-20', 'PC-S-PPLG3-20', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(738, 'PC-S-PPLG3-21', 'PC-S-PPLG3-21', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(739, 'PC-S-PPLG3-22', 'PC-S-PPLG3-22', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(740, 'PC-S-PPLG3-23', 'PC-S-PPLG3-23', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06');
INSERT INTO `tbl_aset` (`id_aset`, `kode`, `qr_code`, `id_kategori`, `nama_aset`, `tanggal_pembelian`, `nilai_aset`, `id_lokasi`, `detail_aset`, `gambar`, `kondisi`, `aktif`, `created_at`, `updated_at`) VALUES
(741, 'PC-S-PPLG3-24', 'PC-S-PPLG3-24', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(742, 'PC-S-PPLG3-25', 'PC-S-PPLG3-25', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(743, 'PC-S-PPLG3-26', 'PC-S-PPLG3-26', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(744, 'PC-S-PPLG3-27', 'PC-S-PPLG3-27', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(745, 'PC-S-PPLG3-28', 'PC-S-PPLG3-28', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(746, 'PC-S-PPLG3-29', 'PC-S-PPLG3-29', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(747, 'PC-S-PPLG3-30', 'PC-S-PPLG3-30', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(748, 'PC-S-PPLG3-31', 'PC-S-PPLG3-31', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(749, 'PC-S-PPLG3-32', 'PC-S-PPLG3-32', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(750, 'PC-S-PPLG3-33', 'PC-S-PPLG3-33', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(751, 'PC-S-PPLG3-34', 'PC-S-PPLG3-34', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(752, 'PC-S-PPLG3-35', 'PC-S-PPLG3-35', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(753, 'PC-S-PPLG3-36', 'PC-S-PPLG3-36', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(754, 'PC-S-PPLG3-37', 'PC-S-PPLG3-37', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(755, 'PC-S-PPLG3-38', 'PC-S-PPLG3-38', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(756, 'PC-S-PPLG3-39', 'PC-S-PPLG3-39', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(757, 'PC-S-PPLG3-40', 'PC-S-PPLG3-40', 12, 'PC Siswa', '2019-11-05', 3500000, 'PPLG3', 'Ram 8, Prosesor Intel® Pentium® cpu G3260 @ 3.30GHz 3.30GHz, OS Windows 10 Pro', 'gambar_aset/cpu_siswa.jpg', 'Baik', 'y', '2025-11-06 14:53:33', '2025-11-06'),
(781, 'Monitor-S-PPLG3-01', 'Monitor-S-PPLG3-01', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(782, 'Monitor-S-PPLG3-02', 'Monitor-S-PPLG3-02', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(783, 'Monitor-S-PPLG3-03', 'Monitor-S-PPLG3-03', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(784, 'Monitor-S-PPLG3-04', 'Monitor-S-PPLG3-04', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(785, 'Monitor-S-PPLG3-05', 'Monitor-S-PPLG3-05', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(786, 'Monitor-S-PPLG3-06', 'Monitor-S-PPLG3-06', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(787, 'Monitor-S-PPLG3-07', 'Monitor-S-PPLG3-07', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(788, 'Monitor-S-PPLG3-08', 'Monitor-S-PPLG3-08', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(789, 'Monitor-S-PPLG3-09', 'Monitor-S-PPLG3-09', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(790, 'Monitor-S-PPLG3-10', 'Monitor-S-PPLG3-10', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(791, 'Monitor-S-PPLG3-11', 'Monitor-S-PPLG3-11', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(792, 'Monitor-S-PPLG3-12', 'Monitor-S-PPLG3-12', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(793, 'Monitor-S-PPLG3-13', 'Monitor-S-PPLG3-13', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(794, 'Monitor-S-PPLG3-14', 'Monitor-S-PPLG3-14', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(795, 'Monitor-S-PPLG3-15', 'Monitor-S-PPLG3-15', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(796, 'Monitor-S-PPLG3-16', 'Monitor-S-PPLG3-16', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(797, 'Monitor-S-PPLG3-17', 'Monitor-S-PPLG3-17', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(798, 'Monitor-S-PPLG3-18', 'Monitor-S-PPLG3-18', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(799, 'Monitor-S-PPLG3-19', 'Monitor-S-PPLG3-19', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(800, 'Monitor-S-PPLG3-20', 'Monitor-S-PPLG3-20', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(801, 'Monitor-S-PPLG3-21', 'Monitor-S-PPLG3-21', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(802, 'Monitor-S-PPLG3-22', 'Monitor-S-PPLG3-22', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(803, 'Monitor-S-PPLG3-23', 'Monitor-S-PPLG3-23', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(804, 'Monitor-S-PPLG3-24', 'Monitor-S-PPLG3-24', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(805, 'Monitor-S-PPLG3-25', 'Monitor-S-PPLG3-25', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(806, 'Monitor-S-PPLG3-26', 'Monitor-S-PPLG3-26', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(807, 'Monitor-S-PPLG3-27', 'Monitor-S-PPLG3-27', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(808, 'Monitor-S-PPLG3-28', 'Monitor-S-PPLG3-28', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(809, 'Monitor-S-PPLG3-29', 'Monitor-S-PPLG3-29', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(810, 'Monitor-S-PPLG3-30', 'Monitor-S-PPLG3-30', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(811, 'Monitor-S-PPLG3-31', 'Monitor-S-PPLG3-31', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(812, 'Monitor-S-PPLG3-32', 'Monitor-S-PPLG3-32', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(813, 'Monitor-S-PPLG3-33', 'Monitor-S-PPLG3-33', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(814, 'Monitor-S-PPLG3-34', 'Monitor-S-PPLG3-34', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(815, 'Monitor-S-PPLG3-35', 'Monitor-S-PPLG3-35', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(816, 'Monitor-S-PPLG3-36', 'Monitor-S-PPLG3-36', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(817, 'Monitor-S-PPLG3-37', 'Monitor-S-PPLG3-37', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(818, 'Monitor-S-PPLG3-38', 'Monitor-S-PPLG3-38', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(819, 'Monitor-S-PPLG3-39', 'Monitor-S-PPLG3-39', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(820, 'Monitor-S-PPLG3-40', 'Monitor-S-PPLG3-40', 12, 'Monitor Siswa', '2019-11-05', 1200000, 'PPLG3', 'LED MONITOR LIVA ECS LM-185HD 19\" 19inch VGA HDMI 1440 x 900', 'gambar_aset/monitor_siswa.jpg', 'Baik', 'y', '2025-11-06 15:02:59', '2025-11-06'),
(844, 'Keyboard-S-PPLG3-01', 'Keyboard-S-PPLG3-01', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(845, 'Keyboard-S-PPLG3-02', 'Keyboard-S-PPLG3-02', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(846, 'Keyboard-S-PPLG3-03', 'Keyboard-S-PPLG3-03', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(847, 'Keyboard-S-PPLG3-04', 'Keyboard-S-PPLG3-04', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(848, 'Keyboard-S-PPLG3-05', 'Keyboard-S-PPLG3-05', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(849, 'Keyboard-S-PPLG3-06', 'Keyboard-S-PPLG3-06', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(850, 'Keyboard-S-PPLG3-07', 'Keyboard-S-PPLG3-07', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(851, 'Keyboard-S-PPLG3-08', 'Keyboard-S-PPLG3-08', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(852, 'Keyboard-S-PPLG3-09', 'Keyboard-S-PPLG3-09', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(853, 'Keyboard-S-PPLG3-10', 'Keyboard-S-PPLG3-10', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(854, 'Keyboard-S-PPLG3-11', 'Keyboard-S-PPLG3-11', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(855, 'Keyboard-S-PPLG3-12', 'Keyboard-S-PPLG3-12', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(856, 'Keyboard-S-PPLG3-13', 'Keyboard-S-PPLG3-13', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(857, 'Keyboard-S-PPLG3-14', 'Keyboard-S-PPLG3-14', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(858, 'Keyboard-S-PPLG3-15', 'Keyboard-S-PPLG3-15', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(859, 'Keyboard-S-PPLG3-16', 'Keyboard-S-PPLG3-16', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(860, 'Keyboard-S-PPLG3-17', 'Keyboard-S-PPLG3-17', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(861, 'Keyboard-S-PPLG3-18', 'Keyboard-S-PPLG3-18', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(862, 'Keyboard-S-PPLG3-19', 'Keyboard-S-PPLG3-19', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(863, 'Keyboard-S-PPLG3-20', 'Keyboard-S-PPLG3-20', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(864, 'Keyboard-S-PPLG3-21', 'Keyboard-S-PPLG3-21', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(865, 'Keyboard-S-PPLG3-22', 'Keyboard-S-PPLG3-22', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(866, 'Keyboard-S-PPLG3-23', 'Keyboard-S-PPLG3-23', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(867, 'Keyboard-S-PPLG3-24', 'Keyboard-S-PPLG3-24', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(868, 'Keyboard-S-PPLG3-25', 'Keyboard-S-PPLG3-25', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(869, 'Keyboard-S-PPLG3-26', 'Keyboard-S-PPLG3-26', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(870, 'Keyboard-S-PPLG3-27', 'Keyboard-S-PPLG3-27', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(871, 'Keyboard-S-PPLG3-28', 'Keyboard-S-PPLG3-28', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(872, 'Keyboard-S-PPLG3-29', 'Keyboard-S-PPLG3-29', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(873, 'Keyboard-S-PPLG3-30', 'Keyboard-S-PPLG3-30', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(874, 'Keyboard-S-PPLG3-31', 'Keyboard-S-PPLG3-31', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(875, 'Keyboard-S-PPLG3-32', 'Keyboard-S-PPLG3-32', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(876, 'Keyboard-S-PPLG3-33', 'Keyboard-S-PPLG3-33', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(877, 'Keyboard-S-PPLG3-34', 'Keyboard-S-PPLG3-34', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(878, 'Keyboard-S-PPLG3-35', 'Keyboard-S-PPLG3-35', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(879, 'Keyboard-S-PPLG3-36', 'Keyboard-S-PPLG3-36', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(880, 'Keyboard-S-PPLG3-37', 'Keyboard-S-PPLG3-37', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(881, 'Keyboard-S-PPLG3-38', 'Keyboard-S-PPLG3-38', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(882, 'Keyboard-S-PPLG3-39', 'Keyboard-S-PPLG3-39', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(883, 'Keyboard-S-PPLG3-40', 'Keyboard-S-PPLG3-40', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(884, 'Keyboard-S-PPLG3-41', 'Keyboard-S-PPLG3-41', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(885, 'Keyboard-S-PPLG3-42', 'Keyboard-S-PPLG3-42', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(886, 'Keyboard-S-PPLG3-43', 'Keyboard-S-PPLG3-43', 12, 'Keyboard Siswa', '2019-11-05', 130000, 'PPLG3', 'Keyboard Liva Ecs', 'gambar_aset/keyboard_siswa.jpg', 'Baik', 'y', '2025-11-06 15:10:43', '2025-11-06'),
(907, 'Mouse-S-PPLG3-01', 'Mouse-S-PPLG3-01', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(908, 'Mouse-S-PPLG3-02', 'Mouse-S-PPLG3-02', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(909, 'Mouse-S-PPLG3-03', 'Mouse-S-PPLG3-03', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(910, 'Mouse-S-PPLG3-04', 'Mouse-S-PPLG3-04', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(911, 'Mouse-S-PPLG3-05', 'Mouse-S-PPLG3-05', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(912, 'Mouse-S-PPLG3-06', 'Mouse-S-PPLG3-06', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(913, 'Mouse-S-PPLG3-07', 'Mouse-S-PPLG3-07', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(914, 'Mouse-S-PPLG3-08', 'Mouse-S-PPLG3-08', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(915, 'Mouse-S-PPLG3-09', 'Mouse-S-PPLG3-09', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(916, 'Mouse-S-PPLG3-10', 'Mouse-S-PPLG3-10', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(917, 'Mouse-S-PPLG3-11', 'Mouse-S-PPLG3-11', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(918, 'Mouse-S-PPLG3-12', 'Mouse-S-PPLG3-12', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(919, 'Mouse-S-PPLG3-13', 'Mouse-S-PPLG3-13', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(920, 'Mouse-S-PPLG3-14', 'Mouse-S-PPLG3-14', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(921, 'Mouse-S-PPLG3-15', 'Mouse-S-PPLG3-15', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(922, 'Mouse-S-PPLG3-16', 'Mouse-S-PPLG3-16', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(923, 'Mouse-S-PPLG3-17', 'Mouse-S-PPLG3-17', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(924, 'Mouse-S-PPLG3-18', 'Mouse-S-PPLG3-18', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(925, 'Mouse-S-PPLG3-19', 'Mouse-S-PPLG3-19', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(926, 'Mouse-S-PPLG3-20', 'Mouse-S-PPLG3-20', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(927, 'Mouse-S-PPLG3-21', 'Mouse-S-PPLG3-21', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(928, 'Mouse-S-PPLG3-22', 'Mouse-S-PPLG3-22', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(929, 'Mouse-S-PPLG3-23', 'Mouse-S-PPLG3-23', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(930, 'Mouse-S-PPLG3-24', 'Mouse-S-PPLG3-24', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(931, 'Mouse-S-PPLG3-25', 'Mouse-S-PPLG3-25', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(932, 'Mouse-S-PPLG3-26', 'Mouse-S-PPLG3-26', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(933, 'Mouse-S-PPLG3-27', 'Mouse-S-PPLG3-27', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(934, 'Mouse-S-PPLG3-28', 'Mouse-S-PPLG3-28', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(935, 'Mouse-S-PPLG3-29', 'Mouse-S-PPLG3-29', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(936, 'Mouse-S-PPLG3-30', 'Mouse-S-PPLG3-30', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(937, 'Mouse-S-PPLG3-31', 'Mouse-S-PPLG3-31', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(938, 'Mouse-S-PPLG3-32', 'Mouse-S-PPLG3-32', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(939, 'Mouse-S-PPLG3-33', 'Mouse-S-PPLG3-33', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(940, 'Mouse-S-PPLG3-34', 'Mouse-S-PPLG3-34', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(941, 'Mouse-S-PPLG3-35', 'Mouse-S-PPLG3-35', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(942, 'Mouse-S-PPLG3-36', 'Mouse-S-PPLG3-36', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(943, 'Mouse-S-PPLG3-37', 'Mouse-S-PPLG3-37', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(944, 'Mouse-S-PPLG3-38', 'Mouse-S-PPLG3-38', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(945, 'Mouse-S-PPLG3-39', 'Mouse-S-PPLG3-39', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(946, 'Mouse-S-PPLG3-40', 'Mouse-S-PPLG3-40', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(947, 'Mouse-S-PPLG3-41', 'Mouse-S-PPLG3-41', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(948, 'Mouse-S-PPLG3-42', 'Mouse-S-PPLG3-42', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(949, 'Mouse-S-PPLG3-43', 'Mouse-S-PPLG3-43', 12, 'Mouse Siswa', '2019-11-05', 90000, 'PPLG3', 'Mouse Logitech', 'gambar_aset/mouse_siswa.jpg', 'Baik', 'y', '2025-11-06 17:00:13', '2025-11-06'),
(970, 'Laptop-S-PPLG4-01', 'Laptop-S-PPLG4-01', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(971, 'Laptop-S-PPLG4-02', 'Laptop-S-PPLG4-02', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(972, 'Laptop-S-PPLG4-03', 'Laptop-S-PPLG4-03', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(973, 'Laptop-S-PPLG4-04', 'Laptop-S-PPLG4-04', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(974, 'Laptop-S-PPLG4-05', 'Laptop-S-PPLG4-05', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(975, 'Laptop-S-PPLG4-06', 'Laptop-S-PPLG4-06', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(976, 'Laptop-S-PPLG4-07', 'Laptop-S-PPLG4-07', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(977, 'Laptop-S-PPLG4-08', 'Laptop-S-PPLG4-08', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(978, 'Laptop-S-PPLG4-09', 'Laptop-S-PPLG4-09', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(979, 'Laptop-S-PPLG4-10', 'Laptop-S-PPLG4-10', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(980, 'Laptop-S-PPLG4-11', 'Laptop-S-PPLG4-11', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(981, 'Laptop-S-PPLG4-12', 'Laptop-S-PPLG4-12', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(982, 'Laptop-S-PPLG4-13', 'Laptop-S-PPLG4-13', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(983, 'Laptop-S-PPLG4-14', 'Laptop-S-PPLG4-14', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(984, 'Laptop-S-PPLG4-15', 'Laptop-S-PPLG4-15', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(985, 'Laptop-S-PPLG4-16', 'Laptop-S-PPLG4-16', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(986, 'Laptop-S-PPLG4-17', 'Laptop-S-PPLG4-17', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(987, 'Laptop-S-PPLG4-18', 'Laptop-S-PPLG4-18', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(988, 'Laptop-S-PPLG4-19', 'Laptop-S-PPLG4-19', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(989, 'Laptop-S-PPLG4-20', 'Laptop-S-PPLG4-20', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(990, 'Laptop-S-PPLG4-21', 'Laptop-S-PPLG4-21', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(991, 'Laptop-S-PPLG4-22', 'Laptop-S-PPLG4-22', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(992, 'Laptop-S-PPLG4-23', 'Laptop-S-PPLG4-23', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(993, 'Laptop-S-PPLG4-24', 'Laptop-S-PPLG4-24', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(994, 'Laptop-S-PPLG4-25', 'Laptop-S-PPLG4-25', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(995, 'Laptop-S-PPLG4-26', 'Laptop-S-PPLG4-26', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(996, 'Laptop-S-PPLG4-27', 'Laptop-S-PPLG4-27', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(997, 'Laptop-S-PPLG4-28', 'Laptop-S-PPLG4-28', 12, 'Laptop Siswa', '2019-11-05', 6000000, 'PPLG4', 'Lenovo Ideapad Ram 4, Prosesor Intel® core™ i3-6006U @ 2.00GHz 1.99GHz, OS Windows 10', 'gambar_aset/laptop.jpg', 'Baik', 'y', '2025-11-06 17:25:46', '2025-11-06'),
(1001, 'Headphone-X-PPLG4-01', 'Headphone-X-PPLG4-01', 12, 'Headphone', '2019-11-05', 60000, 'PPLG4', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-06 17:32:45', '2025-11-06'),
(1002, 'Headphone-X-PPLG4-02', 'Headphone-X-PPLG4-02', 12, 'Headphone', '2019-11-05', 60000, 'PPLG4', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-06 17:32:45', '2025-11-06'),
(1003, 'Headphone-X-PPLG4-03', 'Headphone-X-PPLG4-03', 12, 'Headphone', '2019-11-05', 60000, 'PPLG4', 'Headphone', 'gambar_aset/headset.jpg', 'Kurang Baik', 'y', '2025-11-06 17:32:45', '2025-11-13'),
(1004, 'Headphone-X-PPLG4-04', 'Headphone-X-PPLG4-04', 12, 'Headphone', '2019-11-05', 60000, 'PPLG4', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-06 17:32:45', '2025-11-06'),
(1005, 'Headphone-X-PPLG4-05', 'Headphone-X-PPLG4-05', 12, 'Headphone', '2019-11-05', 60000, 'PPLG4', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-06 17:32:45', '2025-11-06'),
(1006, 'Headphone-X-PPLG4-06', 'Headphone-X-PPLG4-06', 12, 'Headphone', '2019-11-05', 60000, 'PPLG4', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-06 17:32:45', '2025-11-06'),
(1007, 'Headphone-X-PPLG4-07', 'Headphone-X-PPLG4-07', 12, 'Headphone', '2019-11-05', 60000, 'PPLG4', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-06 17:32:45', '2025-11-06'),
(1008, 'Headphone-X-PPLG4-08', 'Headphone-X-PPLG4-08', 12, 'Headphone', '2019-11-05', 60000, 'PPLG4', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-06 17:32:45', '2025-11-06'),
(1009, 'Headphone-X-PPLG4-09', 'Headphone-X-PPLG4-09', 12, 'Headphone', '2019-11-05', 60000, 'PPLG4', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-06 17:32:45', '2025-11-06'),
(1010, 'Headphone-X-PPLG4-10', 'Headphone-X-PPLG4-10', 12, 'Headphone', '2019-11-05', 60000, 'PPLG4', 'Headphone', 'gambar_aset/headset.jpg', 'Baik', 'y', '2025-11-06 17:32:45', '2025-11-06'),
(1016, 'Headphone-X-PPLG4-11', 'Headphone-X-PPLG4-11', 12, 'Headphone', '2019-11-05', 60000, 'PPLG4', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 17:34:35', '2025-11-06'),
(1017, 'Headphone-X-PPLG4-12', 'Headphone-X-PPLG4-12', 12, 'Headphone', '2019-11-05', 60000, 'PPLG4', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 17:34:35', '2025-11-06'),
(1018, 'Headphone-X-PPLG4-13', 'Headphone-X-PPLG4-13', 12, 'Headphone', '2019-11-05', 60000, 'PPLG4', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 17:34:35', '2025-11-06'),
(1019, 'Headphone-X-PPLG4-14', 'Headphone-X-PPLG4-14', 12, 'Headphone', '2019-11-05', 60000, 'PPLG4', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 17:34:35', '2025-11-06'),
(1020, 'Headphone-X-PPLG4-15', 'Headphone-X-PPLG4-15', 12, 'Headphone', '2019-11-05', 60000, 'PPLG4', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 17:34:35', '2025-11-06'),
(1021, 'Headphone-X-PPLG4-16', 'Headphone-X-PPLG4-16', 12, 'Headphone', '2019-11-05', 60000, 'PPLG4', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 17:34:35', '2025-11-06'),
(1022, 'Headphone-X-PPLG4-17', 'Headphone-X-PPLG4-17', 12, 'Headphone', '2019-11-05', 60000, 'PPLG4', 'Headphone', 'gambar_aset/headset.jpg', 'Rusak', 'y', '2025-11-06 17:34:35', '2025-11-06'),
(1054, 'Kursi-S-PPLG2-01', 'Kursi-S-PPLG2-01', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1055, 'Kursi-S-PPLG2-02', 'Kursi-S-PPLG2-02', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1056, 'Kursi-S-PPLG2-03', 'Kursi-S-PPLG2-03', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1057, 'Kursi-S-PPLG2-04', 'Kursi-S-PPLG2-04', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1058, 'Kursi-S-PPLG2-05', 'Kursi-S-PPLG2-05', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1059, 'Kursi-S-PPLG2-06', 'Kursi-S-PPLG2-06', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1060, 'Kursi-S-PPLG2-07', 'Kursi-S-PPLG2-07', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1061, 'Kursi-S-PPLG2-08', 'Kursi-S-PPLG2-08', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1062, 'Kursi-S-PPLG2-09', 'Kursi-S-PPLG2-09', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1063, 'Kursi-S-PPLG2-10', 'Kursi-S-PPLG2-10', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1064, 'Kursi-S-PPLG2-11', 'Kursi-S-PPLG2-11', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1065, 'Kursi-S-PPLG2-12', 'Kursi-S-PPLG2-12', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1066, 'Kursi-S-PPLG2-13', 'Kursi-S-PPLG2-13', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1067, 'Kursi-S-PPLG2-14', 'Kursi-S-PPLG2-14', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1068, 'Kursi-S-PPLG2-15', 'Kursi-S-PPLG2-15', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1069, 'Kursi-S-PPLG2-16', 'Kursi-S-PPLG2-16', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1070, 'Kursi-S-PPLG2-17', 'Kursi-S-PPLG2-17', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1071, 'Kursi-S-PPLG2-18', 'Kursi-S-PPLG2-18', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1072, 'Kursi-S-PPLG2-19', 'Kursi-S-PPLG2-19', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1073, 'Kursi-S-PPLG2-20', 'Kursi-S-PPLG2-20', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1074, 'Kursi-S-PPLG2-21', 'Kursi-S-PPLG2-21', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1075, 'Kursi-S-PPLG2-22', 'Kursi-S-PPLG2-22', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1076, 'Kursi-S-PPLG2-23', 'Kursi-S-PPLG2-23', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1077, 'Kursi-S-PPLG2-24', 'Kursi-S-PPLG2-24', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1078, 'Kursi-S-PPLG2-25', 'Kursi-S-PPLG2-25', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1079, 'Kursi-S-PPLG2-26', 'Kursi-S-PPLG2-26', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1080, 'Kursi-S-PPLG2-27', 'Kursi-S-PPLG2-27', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1081, 'Kursi-S-PPLG2-28', 'Kursi-S-PPLG2-28', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Baik', 'y', '2025-11-06 17:43:45', '2025-11-06'),
(1085, 'Kursi-S-PPLG2-29', 'Kursi-S-PPLG2-29', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Rusak', 'y', '2025-11-06 17:44:25', '2025-11-06'),
(1086, 'Kursi-S-PPLG2-30', 'Kursi-S-PPLG2-30', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Rusak', 'y', '2025-11-06 17:44:25', '2025-11-06'),
(1087, 'Kursi-S-PPLG2-31', 'Kursi-S-PPLG2-31', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Rusak', 'y', '2025-11-06 17:44:25', '2025-11-06'),
(1088, 'Kursi-S-PPLG2-32', 'Kursi-S-PPLG2-32', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Rusak', 'y', '2025-11-06 17:44:25', '2025-11-06'),
(1089, 'Kursi-S-PPLG2-33', 'Kursi-S-PPLG2-33', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Rusak', 'y', '2025-11-06 17:44:25', '2025-11-06'),
(1090, 'Kursi-S-PPLG2-34', 'Kursi-S-PPLG2-34', 13, 'Kursi Siswa', '2019-11-05', 150000, 'PPLG2', 'Kursi Stainless Busa', 'gambar_aset/kursi_siswa.jpg', 'Rusak', 'y', '2025-11-06 17:44:25', '2025-11-06'),
(1170, 'PC-G-PPLG2-01', 'PC-G-PPLG2-01', 12, 'PC Guru', '2020-08-10', 6000000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-9600K CPU @ 3.70GHz 3.70GHz, OS Windows 10 Pro', 'gambar_aset/cpu_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1171, 'PC-G-PPLG2-02', 'PC-G-PPLG2-02', 12, 'PC Guru', '2020-08-10', 6000000, 'PPLG2', 'Ram 16 GB, Prosesor Intel® core i5-9600K CPU @ 3.70GHz 3.70GHz, OS Windows 10 Pro', 'gambar_aset/cpu_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1172, 'Monitor-G-PPLG2-01', 'Monitor-G-PPLG2-01', 12, 'Monitor Guru', '2020-06-20', 2000000, 'PPLG2', 'Monitor 24 inch Full HD LED', 'gambar_aset/monitor_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07');
INSERT INTO `tbl_aset` (`id_aset`, `kode`, `qr_code`, `id_kategori`, `nama_aset`, `tanggal_pembelian`, `nilai_aset`, `id_lokasi`, `detail_aset`, `gambar`, `kondisi`, `aktif`, `created_at`, `updated_at`) VALUES
(1173, 'Monitor-G-PPLG2-02', 'Monitor-G-PPLG2-02', 12, 'Monitor Guru', '2020-06-20', 2000000, 'PPLG2', 'Monitor 24 inch Full HD LED', 'gambar_aset/monitor_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1174, 'Mouse-G-PPLG2-01', 'Mouse-G-PPLG2-01', 12, 'Mouse Guru', '2021-02-15', 100000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1175, 'Mouse-G-PPLG2-02', 'Mouse-G-PPLG2-02', 12, 'Mouse Guru', '2021-02-15', 100000, 'PPLG2', 'Mouse Logitech', 'gambar_aset/mouse_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1176, 'Keyboard-G-PPLG2-01', 'Keyboard-G-PPLG2-01', 12, 'Keyboard Guru', '2021-02-15', 150000, 'PPLG2', 'Keyboard Logitech', 'gambar_aset/keyboard_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1177, 'Keyboard-G-PPLG2-02', 'Keyboard-G-PPLG2-02', 12, 'Keyboard Guru', '2021-02-15', 150000, 'PPLG2', 'Keyboard Logitech', 'gambar_aset/keyboard_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1178, 'LEDTV+Bracket-X-PPLG2-01', 'LEDTV+Bracket-X-PPLG2-01', 12, 'LEDTV+Bracket', '2021-03-15', 4500000, 'PPLG2', 'LED TV 43 inch lengkap bracket', 'gambar_aset/monitor_breket.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1179, 'Projector-X-PPLG2-01', 'Projector-X-PPLG2-01', 12, 'Projector', '2021-04-01', 5000000, 'PPLG2', 'Projector Epson 3500 Lumens', 'gambar_aset/proyektor_lab.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1180, 'MicWireless-X-PPLG2-01', 'MicWireless-X-PPLG2-01', 12, 'MicWireless', '2022-07-22', 350000, 'PPLG2', 'Microphone Wireless Dual Channel', 'gambar_aset/mic_wireless.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1181, 'Speaker-A-PPLG2-01', 'Speaker-A-PPLG2-01', 12, 'Speaker Active', '2021-08-19', 1200000, 'PPLG2', 'Speaker Aktif Polytron 2.1', 'gambar_aset/speaker_active.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1182, 'AC-L-PPLG2-01', 'AC-L-PPLG2-01', 12, 'AC Laboratorium', '2020-09-12', 4000000, 'PPLG2', 'AC Daikin 1 PK Inverter', 'gambar_aset/ac_lab.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1183, 'Switch16-P-PPLG2-01', 'Switch16-P-PPLG2-01', 12, 'Switch16 Port', '2022-01-05', 1000000, 'PPLG2', 'Switch Hub TP-Link 16 Port Gigabit', 'gambar_aset/switch.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1184, 'MejaKomputer-P-PPLG2-01', 'MejaKomputer-P-PPLG2-01', 13, 'MejaKomputer Panjang', '2020-10-10', 2000000, 'PPLG2', 'Meja panjang untuk 5 PC', 'gambar_aset/meja_siswa.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1185, 'MejaKomputer-P-PPLG2-02', 'MejaKomputer-P-PPLG2-02', 13, 'MejaKomputer Panjang', '2020-10-10', 2000000, 'PPLG2', 'Meja panjang untuk 5 PC', 'gambar_aset/meja_siswa.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1186, 'MejaKomputer-P-PPLG2-03', 'MejaKomputer-P-PPLG2-03', 13, 'MejaKomputer Panjang', '2020-10-10', 2000000, 'PPLG2', 'Meja panjang untuk 5 PC', 'gambar_aset/meja_siswa.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1187, 'MejaKomputer-P-PPLG2-04', 'MejaKomputer-P-PPLG2-04', 13, 'MejaKomputer Panjang', '2020-10-10', 2000000, 'PPLG2', 'Meja panjang untuk 5 PC', 'gambar_aset/meja_siswa.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1188, 'MejaKomputer-P-PPLG2-05', 'MejaKomputer-P-PPLG2-05', 13, 'MejaKomputer Panjang', '2020-10-10', 2000000, 'PPLG2', 'Meja panjang untuk 5 PC', 'gambar_aset/meja_siswa.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1189, 'MejaKomputer-P-PPLG2-06', 'MejaKomputer-P-PPLG2-06', 13, 'MejaKomputer Panjang', '2020-10-10', 2000000, 'PPLG2', 'Meja panjang untuk 5 PC', 'gambar_aset/meja_siswa.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1190, 'MejaKomputer-K-PPLG2-01', 'MejaKomputer-K-PPLG2-01', 13, 'MejaKomputer Kecil', '2021-09-18', 1000000, 'PPLG2', 'Meja komputer satu unit', 'gambar_aset/meja_kecil.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1191, 'MejaKomputer-K-PPLG2-02', 'MejaKomputer-K-PPLG2-02', 13, 'MejaKomputer Kecil', '2021-09-18', 1000000, 'PPLG2', 'Meja komputer satu unit', 'gambar_aset/meja_kecil.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1192, 'MejaKomputer-K-PPLG2-03', 'MejaKomputer-K-PPLG2-03', 13, 'MejaKomputer Kecil', '2021-09-18', 1000000, 'PPLG2', 'Meja komputer satu unit', 'gambar_aset/meja_kecil.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1193, 'Meja-G-PPLG2-01', 'Meja-G-PPLG2-01', 13, 'Meja Guru', '2020-11-11', 1000000, 'PPLG2', 'Meja kayu ukuran sedang', 'gambar_aset/meja_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1194, 'Meja-G-PPLG2-02', 'Meja-G-PPLG2-02', 13, 'Meja Guru', '2020-11-11', 1000000, 'PPLG2', 'Meja kayu ukuran sedang', 'gambar_aset/meja_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1195, 'Meja-G-PPLG2-03', 'Meja-G-PPLG2-03', 13, 'Meja Guru', '2020-11-11', 1000000, 'PPLG2', 'Meja kayu ukuran sedang', 'gambar_aset/meja_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1196, 'Meja-G-PPLG2-04', 'Meja-G-PPLG2-04', 13, 'Meja Guru', '2020-11-11', 1000000, 'PPLG2', 'Meja kayu ukuran sedang', 'gambar_aset/meja_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1197, 'MejaMeeting-X-PPLG2-01', 'MejaMeeting-X-PPLG2-01', 13, 'MejaMeeting', '2022-04-02', 2500000, 'PPLG2', 'Meja besar untuk rapat tim', 'gambar_aset/meja_meating.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1198, 'MejaDispenser-X-PPLG2-01', 'MejaDispenser-X-PPLG2-01', 15, 'MejaDispenser', '2022-01-12', 1000000, 'PPLG2', 'Meja kecil untuk dispenser', 'gambar_aset/meja_dispenser.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1199, 'Kursi-M-PPLG2-01', 'Kursi-M-PPLG2-01', 13, 'Kursi Meeting', '2021-09-08', 200000, 'PPLG2', 'Kursi kantor sandaran sedang', 'gambar_aset/kursi_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1200, 'Kursi-M-PPLG2-02', 'Kursi-M-PPLG2-02', 13, 'Kursi Meeting', '2021-09-08', 200000, 'PPLG2', 'Kursi kantor sandaran sedang', 'gambar_aset/kursi_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1201, 'Kursi-M-PPLG2-03', 'Kursi-M-PPLG2-03', 13, 'Kursi Meeting', '2021-09-08', 200000, 'PPLG2', 'Kursi kantor sandaran sedang', 'gambar_aset/kursi_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1202, 'Kursi-M-PPLG2-04', 'Kursi-M-PPLG2-04', 13, 'Kursi Meeting', '2021-09-08', 200000, 'PPLG2', 'Kursi kantor sandaran sedang', 'gambar_aset/kursi_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1203, 'Kursi-M-PPLG2-05', 'Kursi-M-PPLG2-05', 13, 'Kursi Meeting', '2021-09-08', 200000, 'PPLG2', 'Kursi kantor sandaran sedang', 'gambar_aset/kursi_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1204, 'Kursi-M-PPLG2-06', 'Kursi-M-PPLG2-06', 13, 'Kursi Meeting', '2021-09-08', 200000, 'PPLG2', 'Kursi kantor sandaran sedang', 'gambar_aset/kursi_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1205, 'Kursi-M-PPLG2-07', 'Kursi-M-PPLG2-07', 13, 'Kursi Meeting', '2021-09-08', 200000, 'PPLG2', 'Kursi kantor sandaran sedang', 'gambar_aset/kursi_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1206, 'Kursi-M-PPLG2-08', 'Kursi-M-PPLG2-08', 13, 'Kursi Meeting', '2021-09-08', 200000, 'PPLG2', 'Kursi kantor sandaran sedang', 'gambar_aset/kursi_guru.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1207, 'Lemari-X-PPLG2-01', 'Lemari-X-PPLG2-01', 13, 'Lemari', '2020-07-07', 2800000, 'PPLG2', 'Lemari arsip dua pintu kayu', 'gambar_aset/lemari.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1208, 'Lemari-X-PPLG2-02', 'Lemari-X-PPLG2-02', 13, 'Lemari', '2020-07-07', 2800000, 'PPLG2', 'Lemari arsip dua pintu kayu', 'gambar_aset/lemari.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1209, 'Lemari-X-PPLG2-03', 'Lemari-X-PPLG2-03', 13, 'Lemari', '2020-07-07', 2800000, 'PPLG2', 'Lemari arsip dua pintu kayu', 'gambar_aset/lemari.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1210, 'RakTas-S-PPLG2-01', 'RakTas-S-PPLG2-01', 13, 'RakTas Siswa', '2020-12-14', 1000000, 'PPLG2', 'Rak tas besi 3 susun', 'gambar_aset/rak_tas.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1211, 'RakTas-S-PPLG2-02', 'RakTas-S-PPLG2-02', 13, 'RakTas Siswa', '2020-12-14', 1000000, 'PPLG2', 'Rak tas besi 3 susun', 'gambar_aset/rak_tas.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1212, 'RakSepatu-S-PPLG2-01', 'RakSepatu-S-PPLG2-01', 15, 'RakSepatu Siswa', '2020-12-14', 1500000, 'PPLG2', 'Rak sepatu besi', 'gambar_aset/rak_sepatu.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1213, 'Papan-T-PPLG2-01', 'Papan-T-PPLG2-01', 13, 'Papan Tulis', '2020-09-01', 1600000, 'PPLG2', 'Papan tulis whiteboard 120x240 cm', 'gambar_aset/papan_tulis.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1214, 'Dispenser-X-PPLG2-01', 'Dispenser-X-PPLG2-01', 14, 'Dispenser', '2021-05-25', 500000, 'PPLG2', 'Dispenser air panas dingin', 'gambar_aset/dispenser.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1215, 'GalonAir-X-PPLG2-01', 'GalonAir-X-PPLG2-01', 14, 'GalonAir', '2021-05-25', 150000, 'PPLG2', 'Galon air mineral isi ulang', 'gambar_aset/galon.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1216, 'GalonAir-X-PPLG2-02', 'GalonAir-X-PPLG2-02', 14, 'GalonAir', '2021-05-25', 150000, 'PPLG2', 'Galon air mineral isi ulang', 'gambar_aset/galon.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1217, 'GalonAir-X-PPLG2-03', 'GalonAir-X-PPLG2-03', 14, 'GalonAir', '2021-05-25', 150000, 'PPLG2', 'Galon air mineral isi ulang', 'gambar_aset/galon.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1218, 'GalonAir-X-PPLG2-04', 'GalonAir-X-PPLG2-04', 14, 'GalonAir', '2021-05-25', 150000, 'PPLG2', 'Galon air mineral isi ulang', 'gambar_aset/galon.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1219, 'Tabung-A-PPLG2-01', 'Tabung-A-PPLG2-01', 14, 'Tabung APAR', '2022-02-14', 800000, 'PPLG2', 'Tabung APAR Powder 3 kg', 'gambar_aset/apar.jpg', 'Baik', 'y', '2025-11-07 13:54:30', '2025-11-07'),
(1220, 'Speaker-A-PPLG2-02', 'Speaker-A-PPLG2-02', 12, 'Speaker Active', '2021-08-19', 1200000, 'PPLG2', 'Speaker Aktif Polytron 2.1', 'gambar_aset/speaker_active.jpg', 'Baik', 'y', '2025-11-07 13:59:29', '2025-11-07'),
(1221, 'AC-L-PPLG2-02', 'AC-L-PPLG2-02', 12, 'AC Laboratorium', '2020-09-12', 4000000, 'PPLG2', 'AC Daikin 1 PK Inverter', 'gambar_aset/ac_lab.jpg', 'Baik', 'y', '2025-11-07 13:59:29', '2025-11-07'),
(1222, 'Switch16-P-PPLG2-02', 'Switch16-P-PPLG2-02', 12, 'Switch16 Port', '2022-01-05', 1000000, 'PPLG2', 'Switch Hub TP-Link 16 Port Gigabit', 'gambar_aset/switch.jpg', 'Baik', 'y', '2025-11-07 13:59:29', '2025-11-07'),
(1223, 'Switch16-P-PPLG2-03', 'Switch16-P-PPLG2-03', 12, 'Switch16 Port', '2022-01-05', 1000000, 'PPLG2', 'Switch Hub TP-Link 16 Port Gigabit', 'gambar_aset/switch.jpg', 'Baik', 'y', '2025-11-07 13:59:29', '2025-11-07'),
(1231, 'Kursi-G-PPLG2-01', 'Kursi-G-PPLG2-01', 13, 'Kursi Guru', '2019-11-05', 250000, 'PPLG2', 'Kursi Office Premium', 'gambar_aset/kursi_guru.jpg', 'Baik', 'y', '2025-11-07 14:19:44', '2025-11-07'),
(1232, 'Kursi-G-PPLG2-02', 'Kursi-G-PPLG2-02', 13, 'Kursi Guru', '2019-11-05', 250000, 'PPLG2', 'Kursi Office Premium', 'gambar_aset/kursi_guru.jpg', 'Baik', 'y', '2025-11-07 14:19:44', '2025-11-07'),
(1233, 'Kursi-G-PPLG2-03', 'Kursi-G-PPLG2-03', 13, 'Kursi Guru', '2019-11-05', 250000, 'PPLG2', 'Kursi Office Premium', 'gambar_aset/kursi_guru.jpg', 'Baik', 'y', '2025-11-07 14:19:44', '2025-11-07'),
(1234, 'Kursi-G-PPLG2-04', 'Kursi-G-PPLG2-04', 13, 'Kursi Guru', '2019-11-05', 250000, 'PPLG2', 'Kursi Office Premium', 'gambar_aset/kursi_guru.jpg', 'Baik', 'y', '2025-11-07 14:19:44', '2025-11-07'),
(1235, 'Kursi-G-PPLG2-05', 'Kursi-G-PPLG2-05', 13, 'Kursi Guru', '2019-11-05', 250000, 'PPLG2', 'Kursi Office Premium', 'gambar_aset/kursi_guru.jpg', 'Baik', 'y', '2025-11-07 14:19:44', '2025-11-07'),
(1236, 'Kursi-G-PPLG2-06', 'Kursi-G-PPLG2-06', 13, 'Kursi Guru', '2019-11-05', 250000, 'PPLG2', 'Kursi Office Premium', 'gambar_aset/kursi_guru.jpg', 'Baik', 'y', '2025-11-07 14:19:44', '2025-11-07');

--
-- Triggers `tbl_aset`
--
DELIMITER $$
CREATE TRIGGER `before_insert_tbl_aset` BEFORE INSERT ON `tbl_aset` FOR EACH ROW BEGIN
    DECLARE prefix VARCHAR(100);
    DECLARE kodeBaru VARCHAR(150);
    DECLARE count_aset INT DEFAULT 0;
    DECLARE first_word VARCHAR(15);
    DECLARE second_letter VARCHAR(1);

    -- Ambil kata pertama dari nama_aset
    SET first_word = SUBSTRING_INDEX(NEW.nama_aset, ' ', 1);

    -- Ambil huruf pertama dari kata kedua (jika ada)
    IF LOCATE(' ', NEW.nama_aset) > 0 THEN
        SET second_letter = SUBSTRING(SUBSTRING_INDEX(NEW.nama_aset, ' ', -1), 1, 1);
    ELSE
        SET second_letter = 'X'; -- default kalau tidak ada kata kedua
    END IF;

    -- Bentuk prefix: contoh CPU-S-PPLG5
    SET prefix = CONCAT(first_word, '-', second_letter, '-', NEW.id_lokasi);

    -- Hitung berapa aset yang sudah ada dengan prefix ini
    SELECT COUNT(*) INTO count_aset
    FROM tbl_aset
    WHERE kode COLLATE utf8mb4_general_ci LIKE CONCAT(prefix, '%');

    -- Buat kode baru dengan format CPU-S-PPLG5-01 dst
    SET kodeBaru = CONCAT(prefix, '-', LPAD(count_aset + 1, 2, '0'));

    -- Set nilai ke field yang akan diinsert
    SET NEW.kode = kodeBaru;
    SET NEW.qr_code = kodeBaru;

    -- Pastikan created_at dan updated_at tidak null
    IF NEW.created_at IS NULL THEN
        SET NEW.created_at = NOW();
    END IF;

    IF NEW.updated_at IS NULL THEN
        SET NEW.updated_at = NOW();
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_kategori_aset`
--

CREATE TABLE `tbl_kategori_aset` (
  `id_kategori` int NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `aktif` enum('y','t') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'y',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_kategori_aset`
--

INSERT INTO `tbl_kategori_aset` (`id_kategori`, `nama`, `aktif`, `created_at`, `updated_at`) VALUES
(12, 'Elektronik', 'y', '2025-03-16 15:47:08', '2025-03-16 15:47:08'),
(13, 'Furniture', 'y', '2025-03-16 15:48:04', '2025-03-16 15:48:04'),
(14, 'Peralatan', 'y', '2025-03-16 16:41:07', '2025-03-16 16:41:07'),
(15, 'Perlengkapan', 'y', '2025-03-16 16:41:21', '2025-03-16 16:41:21');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_lokasi_aset`
--

CREATE TABLE `tbl_lokasi_aset` (
  `id_lokasi` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `alamat` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `aktif` enum('y','t') COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_lokasi_aset`
--

INSERT INTO `tbl_lokasi_aset` (`id_lokasi`, `nama`, `alamat`, `aktif`, `created_at`, `updated_at`) VALUES
('PPLG1', 'Lab PPLG1', 'Jl. Pelita I No.322, Jenggot, Kec. Pekalongan Selatan, Kota Pekalongan, Jawa Tengah 51133', 'y', '2025-11-05 12:40:50', '2025-11-05 12:41:47'),
('PPLG2', 'Lab PPLG2', 'Jl. Pelita I No.322, Jenggot, Kec. Pekalongan Selatan, Kota Pekalongan, Jawa Tengah 51133', 'y', '2025-11-05 12:41:34', '2025-11-05 12:41:34'),
('PPLG3', 'Lab PPLG3', 'Jl. Pelita I No.322, Jenggot, Kec. Pekalongan Selatan, Kota Pekalongan, Jawa Tengah 51133', 'y', '2025-11-05 12:42:08', '2025-11-05 12:42:08'),
('PPLG4', 'Lab PPLG4', 'Jl. Pelita I No.322, Jenggot, Kec. Pekalongan Selatan, Kota Pekalongan, Jawa Tengah 51133', 'y', '2025-11-05 12:43:26', '2025-11-05 12:43:26');

--
-- Triggers `tbl_lokasi_aset`
--
DELIMITER $$
CREATE TRIGGER `before_insert_tbl_lokasi_aset` BEFORE INSERT ON `tbl_lokasi_aset` FOR EACH ROW BEGIN
  SET NEW.id_lokasi = RIGHT(NEW.nama, 5);
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_pegawai`
--

CREATE TABLE `tbl_pegawai` (
  `nip_pegawai` int NOT NULL,
  `nama_pegawai` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `jenis_kelamin` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `no_telepon` bigint NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'ADMIN;USER;',
  `username` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `aktif` enum('y','t') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'y',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_pegawai`
--

INSERT INTO `tbl_pegawai` (`nip_pegawai`, `nama_pegawai`, `jenis_kelamin`, `no_telepon`, `status`, `username`, `password`, `aktif`, `created_at`, `updated_at`) VALUES
(111, 'Admin', 'Laki-laki', 8511111111, 'ADMIN', 'admin', '$2y$10$bM8b27G.Kmn1ixzkz4r4feyESj30FhxCKz19j/lDE0nw2GdD0ah96', 'y', '2025-07-21 18:30:50', '2025-08-16 06:33:22'),
(123, 'yusfie', 'Laki-laki', 9879, 'ADMIN', 'yusfie', '$2y$10$vuPdYwiC.6vK6UmIQGwgiujDgkAG6./YHa6eUKIFlZN9N.raTkxCK', 'y', '2025-11-02 16:28:04', '2026-03-06 00:29:53'),
(666, 'yusfi', 'Laki-laki', 2222222, 'USER', 'yusfi', '$2y$10$8MpLbE4.gDPFYtpOYirAUuReEopD8WMLKoRdR4oKI2Dl3YsYby54a', 'y', '2025-11-02 19:00:22', '2025-11-02 19:00:22');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_peminjaman`
--

CREATE TABLE `tbl_peminjaman` (
  `id` int NOT NULL,
  `id_pegawai` int NOT NULL,
  `id_aset` int NOT NULL,
  `qr_code` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `jam_peminjaman` time NOT NULL,
  `jam_pengembalian` time NOT NULL,
  `tanggal_peminjaman` date NOT NULL,
  `deadline_pengembalian` date NOT NULL,
  `tanggal_pengembalian` date DEFAULT NULL,
  `keperluan` text COLLATE utf8mb4_general_ci NOT NULL,
  `status` enum('PROSES','DITERIMA','DITOLAK','SELESAI') COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_peminjaman`
--

INSERT INTO `tbl_peminjaman` (`id`, `id_pegawai`, `id_aset`, `qr_code`, `jam_peminjaman`, `jam_pengembalian`, `tanggal_peminjaman`, `deadline_pengembalian`, `tanggal_pengembalian`, `keperluan`, `status`, `created_at`, `updated_at`) VALUES
(35, 111, 480, 'jI5pznlGWjNBerZbEYme', '19:05:00', '21:06:00', '2025-11-09', '2025-11-10', '2025-11-09', 'magang', 'SELESAI', '2025-11-09 19:11:15', '2025-11-09 19:07:12'),
(36, 111, 1003, 'nR6OoXzeHJxnTCAqcbq9', '11:49:00', '12:50:00', '2025-11-13', '2025-11-13', '2025-11-13', 'magang', 'SELESAI', '2025-11-13 11:11:49', '2025-11-13 11:51:02'),
(37, 666, 1179, 'DKbyiX8ceNAfRBTgQN1G', '12:52:00', '14:57:00', '2025-11-26', '2025-11-27', '2025-11-26', 'Edukasi Magang', 'SELESAI', '2025-11-26 13:11:01', '2025-11-26 13:18:43'),
(38, 111, 1178, 'g7bsgYz7pC2xIAaWmSsd', '13:11:00', '15:14:00', '2025-11-26', '2025-11-26', '2025-11-26', 'Kebutuhan Pembelajaran', 'DITERIMA', '2025-11-26 13:11:03', '2026-03-05 22:37:55'),
(39, 111, 69, '7Mc3eIdRJv9rMnSmtH16', '22:11:00', '23:14:00', '2026-03-05', '2026-03-06', '2026-03-06', 'magang', 'PROSES', '2026-03-05 22:14:16', '2026-03-05 22:14:16');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_riwayat_aset`
--

CREATE TABLE `tbl_riwayat_aset` (
  `id` bigint UNSIGNED NOT NULL,
  `id_aset` bigint UNSIGNED NOT NULL,
  `kode_aset` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `nama_aset` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `field_diubah` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `nilai_lama` text COLLATE utf8mb4_general_ci,
  `nilai_baru` text COLLATE utf8mb4_general_ci,
  `diubah_oleh` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_riwayat_aset`
--

INSERT INTO `tbl_riwayat_aset` (`id`, `id_aset`, `kode_aset`, `nama_aset`, `field_diubah`, `nilai_lama`, `nilai_baru`, `diubah_oleh`, `created_at`, `updated_at`) VALUES
(1, 69, 'PC-S-PPLG1-01', 'PC Siswa', 'Kondisi', 'Kurang Baik', 'Rusak', 'Admin', '2026-03-05 16:12:56', '2026-03-05 16:12:56'),
(2, 69, 'PC-S-PPLG1-01', 'PC Siswa', 'Kondisi', 'Rusak', 'Baik', 'Admin', '2026-03-05 16:17:55', '2026-03-05 16:17:55'),
(3, 69, 'PC-S-PPLG1-01', 'PC Siswa', 'Keterangan', 'Ram 8 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'Ram 16 GB, Prosesor Intel® core i5-4460 CPU @ 3.20GHz 3.20GHz, OS Windows 10 Pro', 'Admin', '2026-03-05 16:17:55', '2026-03-05 16:17:55'),
(4, 69, 'PC-S-PPLG1-01', 'PC Siswa', 'Lokasi', 'Lab PPLG1', 'Lab PPLG4', 'Admin', '2026-03-05 16:22:44', '2026-03-05 16:22:44'),
(5, 69, 'PC-S-PPLG1-01', 'PC Siswa', 'Kondisi', 'Baik', 'Kurang Baik', 'Admin', '2026-03-05 17:29:25', '2026-03-05 17:29:25');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_aset`
--
ALTER TABLE `tbl_aset`
  ADD PRIMARY KEY (`id_aset`);

--
-- Indexes for table `tbl_kategori_aset`
--
ALTER TABLE `tbl_kategori_aset`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `tbl_lokasi_aset`
--
ALTER TABLE `tbl_lokasi_aset`
  ADD PRIMARY KEY (`id_lokasi`);

--
-- Indexes for table `tbl_pegawai`
--
ALTER TABLE `tbl_pegawai`
  ADD PRIMARY KEY (`nip_pegawai`);

--
-- Indexes for table `tbl_peminjaman`
--
ALTER TABLE `tbl_peminjaman`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_riwayat_aset`
--
ALTER TABLE `tbl_riwayat_aset`
  ADD PRIMARY KEY (`id`);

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
-- AUTO_INCREMENT for table `tbl_aset`
--
ALTER TABLE `tbl_aset`
  MODIFY `id_aset` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1237;

--
-- AUTO_INCREMENT for table `tbl_kategori_aset`
--
ALTER TABLE `tbl_kategori_aset`
  MODIFY `id_kategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `tbl_peminjaman`
--
ALTER TABLE `tbl_peminjaman`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `tbl_riwayat_aset`
--
ALTER TABLE `tbl_riwayat_aset`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
