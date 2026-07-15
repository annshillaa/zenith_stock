-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jul 15, 2026 at 03:29 PM
-- Server version: 8.0.46
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_zenith`
--

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int NOT NULL,
  `kode_customer` varchar(50) DEFAULT NULL,
  `nama_customer` varchar(100) DEFAULT NULL,
  `alamat` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `kode_customer`, `nama_customer`, `alamat`) VALUES
(1, 'C001', 'Budi Santoso', 'Jl. Merdeka No. 1'),
(2, 'C002', 'Siti Aminah', 'Jl. Sudirman No. 5'),
(4, 'B004', 'Apotek Sehat Sentosa', 'Jl. Merdeka No. 12, Jakarta'),
(5, 'B005', 'Klinik Medika Pratama', 'Jl. Sudirman Kav. 45, Bandung'),
(6, 'B006', 'CV Biogen Nusantara', 'Kawasan Industri Candi Blok C-5, Semarang'),
(7, 'B007', 'Apotek K-24 Jaya', 'Jl. Ahmad Yani No. 88, Surabaya'),
(8, 'B008', 'PT Pharmanova Indonesia', 'Jl. Gatot Subroto No. 102, Medan'),
(9, 'B009', 'Klinik Utama Asy-Syifa', 'Jl. Diponegoro No. 17, Yogyakarta'),
(10, 'B010', 'Apotek Kimia Prima', 'Jl. Pemuda No. 54, Solo'),
(11, 'B011', 'Toko Obat Sumber Waras', 'Jl. Gajah Mada No. 201, Semarang'),
(12, 'B012', 'PT Medika Distribusi', 'Ruko Raden Saleh No. 3A, Depok'),
(13, 'B013', 'Apotek Sari Asih', 'Jl. Pajajaran No. 8, Bogor'),
(14, 'B014', 'Klinik Griya Husada', 'Jl. Kolonel Sugiono No. 42, Malang'),
(15, 'B015', 'Toko Alkes Menara', 'Jl. pahlawan No. 15, Bali'),
(16, 'B016', 'Apotek Keluarga Sejahtera', 'Jl. Teuku Umar No. 99, Makassar'),
(17, 'B017', 'PT Global Healthcare', 'Graha Kencana Lantai 5, Surabaya'),
(18, 'B018', 'Klinik Bakti Ibu', 'Jl. Kartini No. 11, Cirebon');

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `id` int NOT NULL,
  `kode_barang` varchar(50) DEFAULT NULL,
  `nama_barang` varchar(100) DEFAULT NULL,
  `stok` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`id`, `kode_barang`, `nama_barang`, `stok`) VALUES
(1, 'B001', 'Zenirec Expectorant', 34),
(2, 'B002', 'Coldrexin', 50),
(3, 'B003', 'Zetamol', 12),
(4, 'B004', 'Vitazen', 12),
(5, 'B005', 'Zepto', 105),
(6, 'B006', 'Zetcom', 16),
(7, 'B007', 'Zen D3 Tablet', 36),
(8, 'B008', 'Zenirex Sirup 60 ml', 85),
(9, 'B009', 'Coldrexin Sirup 60 ml', 120),
(10, 'B010', 'Triocid Tablet Kunyah', 188),
(11, 'B011', 'Triocid Sirup 60 ml', 75),
(12, 'B012', 'Flumin Kaplet', 150),
(13, 'B013', 'Flumin Plus Sirup 60 ml', 90),
(14, 'B014', 'Bronex 8 mg Tablet', 300),
(15, 'B015', 'Zelona Emulgel 20 g', 65),
(16, 'B016', 'Hustarex Sirup 60 ml', 110),
(17, 'B017', 'Allerzen Tablet', 250),
(18, 'B018', 'Gastulen Tablet', 180),
(19, 'B019', 'Zentamol 500 mg', 400),
(20, 'B020', 'Zentamol Sirup 60 ml', 95),
(21, 'B021', 'Bronex Sirup 60 ml', 80),
(22, 'B022', 'Triocid Suspensi 100 ml', 50);

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `id` int NOT NULL,
  `kode_sales` varchar(50) DEFAULT NULL,
  `nama_sales` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `sales`
--

INSERT INTO `sales` (`id`, `kode_sales`, `nama_sales`) VALUES
(1, 'S001', 'Andi Kurniawan'),
(2, 'S002', 'Rina Melati');

-- --------------------------------------------------------

--
-- Table structure for table `sales_transactions`
--

CREATE TABLE `sales_transactions` (
  `id` int NOT NULL,
  `tanggal` date DEFAULT NULL,
  `customer_id` int DEFAULT NULL,
  `sales_id` int DEFAULT NULL,
  `item_id` int DEFAULT NULL,
  `qty` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `sales_transactions`
--

INSERT INTO `sales_transactions` (`id`, `tanggal`, `customer_id`, `sales_id`, `item_id`, `qty`) VALUES
(1, '2026-07-14', 1, 1, 1, 3),
(2, '2026-07-15', 2, 2, 1, 1),
(3, '2026-07-15', 5, 2, 5, 7),
(4, '2026-07-15', 8, 1, 10, 12);

-- --------------------------------------------------------

--
-- Table structure for table `stock_in`
--

CREATE TABLE `stock_in` (
  `id` int NOT NULL,
  `tanggal` date DEFAULT NULL,
  `item_id` int DEFAULT NULL,
  `qty` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `stock_in`
--

INSERT INTO `stock_in` (`id`, `tanggal`, `item_id`, `qty`) VALUES
(1, '2026-07-14', 1, 10),
(2, '2026-07-14', 1, 10),
(3, '2026-07-14', 2, 10),
(4, '2026-07-14', 1, 5);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_customer` (`kode_customer`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_barang` (`kode_barang`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_sales` (`kode_sales`);

--
-- Indexes for table `sales_transactions`
--
ALTER TABLE `sales_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `sales_id` (`sales_id`),
  ADD KEY `item_id` (`item_id`);

--
-- Indexes for table `stock_in`
--
ALTER TABLE `stock_in`
  ADD PRIMARY KEY (`id`),
  ADD KEY `item_id` (`item_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sales_transactions`
--
ALTER TABLE `sales_transactions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `stock_in`
--
ALTER TABLE `stock_in`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `sales_transactions`
--
ALTER TABLE `sales_transactions`
  ADD CONSTRAINT `sales_transactions_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sales_transactions_ibfk_2` FOREIGN KEY (`sales_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sales_transactions_ibfk_3` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `stock_in`
--
ALTER TABLE `stock_in`
  ADD CONSTRAINT `stock_in_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
