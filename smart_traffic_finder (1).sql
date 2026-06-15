-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 15, 2026 at 10:37 AM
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
-- Database: `smart_traffic_finder`
--

-- --------------------------------------------------------

--
-- Table structure for table `laporan`
--

CREATE TABLE `laporan` (
  `id_laporan` varchar(10) NOT NULL,
  `nama_pelapor` varchar(100) NOT NULL,
  `jenis_insiden` varchar(50) NOT NULL,
  `lokasi` varchar(200) NOT NULL,
  `deskripsi` text NOT NULL,
  `waktu_laporan` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(20) DEFAULT 'Pending',
  `petugas` varchar(50) DEFAULT '-',
  `petugas_lapangan` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `laporan`
--

INSERT INTO `laporan` (`id_laporan`, `nama_pelapor`, `jenis_insiden`, `lokasi`, `deskripsi`, `waktu_laporan`, `status`, `petugas`, `petugas_lapangan`) VALUES
('LP1', 'haris', 'Kemacetan', 'ada', 'ada', '2026-06-15 06:41:29', 'Diverifikasi', '-', NULL),
('LP2', 'haris', 'Kemacetan', 'aw', 'aw', '2026-06-15 07:02:11', 'Pending', '-', 'Rahmat'),
('LP3', 'hh', 'Kemacetan', 'as', 'as', '2026-06-15 07:12:00', 'Pending', '-', 'Rudi'),
('LP4', 'Haris', 'Kemacetan', 'Bojongsoang', 'Macet Banget', '2026-06-15 08:27:45', 'Diverifikasi', '-', 'Deni');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `laporan`
--
ALTER TABLE `laporan`
  ADD PRIMARY KEY (`id_laporan`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
