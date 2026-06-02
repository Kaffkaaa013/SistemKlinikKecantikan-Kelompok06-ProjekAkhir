-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 02, 2026 at 07:43 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `klinikkecantikan`
--

-- --------------------------------------------------------

--
-- Table structure for table `dokter`
--

CREATE TABLE `dokter` (
  `dokterId` int NOT NULL,
  `namaDokter` varchar(100) NOT NULL,
  `spesialis` varchar(100) DEFAULT NULL,
  `noHp` varchar(15) DEFAULT NULL,
  `jadwalPraktek` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `dokter`
--

INSERT INTO `dokter` (`dokterId`, `namaDokter`, `spesialis`, `noHp`, `jadwalPraktek`) VALUES
(1, 'dr. Amanda Sp.KK', 'Dermatologi', '081222222001', 'Senin - Rabu, 09:00 - 15:00'),
(2, 'dr. Bambang Sp.DV', 'Venerologi', '081222222002', 'Kamis - Sabtu, 10:00 - 16:00'),
(3, 'dr. Clara Aesthetic', 'Estetika', '081222222003', 'Senin - Jumat, 13:00 - 20:00'),
(4, 'dr. Deni Sp.KK', 'Dermatologi', '081222222004', 'Selasa & Kamis, 08:00 - 14:00'),
(5, 'dr. Elvina Aesthetic', 'Estetika', '081222222005', 'Sabtu & Minggu, 09:00 - 17:00'),
(6, 'dr. Fahmi Sp.DV', 'Dermatologi', '081222222006', 'Rabu - Jumat, 15:00 - 21:00'),
(7, 'dr. Gita Aesthetic', 'Estetika', '081222222007', 'Senin - Kamis, 10:00 - 16:00'),
(8, 'dr. Hendra Sp.KK', 'Dermatologi', '081222222008', 'Jumat - Minggu, 13:00 - 19:00'),
(9, 'dr. Indah Aesthetic', 'Estetika', '081222222009', 'Selasa - Sabtu, 11:00 - 17:00'),
(10, 'dr. Kevin Sp.DV', 'Venerologi', '081222222010', 'Senin & Rabu, 16:00 - 21:00'),
(11, 'dr. Lestari Sp.KK', 'Dermatologi', '081222222011', 'Kamis - Sabtu, 08:00 - 13:00'),
(12, 'dr. Maulana Aesthetic', 'Estetika', '081222222012', 'Senin - Jumat, 09:00 - 15:00'),
(13, 'dr. Nadia Aesthetic', 'Estetika', '081222222013', 'Rabu - Minggu, 12:00 - 18:00'),
(14, 'dr. Oki Sp.KK', 'Dermatologi', '081222222014', 'Selasa & Jumat, 14:00 - 20:00'),
(15, 'dr. Putri Sp.DV', 'Venerologi', '081222222015', 'Senin - Kamis, 08:00 - 14:00'),
(16, 'dr. Ryan Aesthetic', 'Estetika', '081222222016', 'Sabtu & Minggu, 10:00 - 16:00'),
(17, 'dr. Siska Sp.KK', 'Dermatologi', '081222222017', 'Rabu - Jumat, 09:00 - 15:00'),
(18, 'dr. Taufik Aesthetic', 'Estetika', '081222222018', 'Senin - Rabu, 13:00 - 19:00'),
(19, 'dr. Ursula Sp.DV', 'Dermatologi', '081222222019', 'Kamis - Sabtu, 15:00 - 21:00'),
(20, 'dr. Viko Aesthetic', 'Estetika', '081222222020', 'Selasa - Sabtu, 10:00 - 16:00');

-- --------------------------------------------------------

--
-- Table structure for table `pasien`
--

CREATE TABLE `pasien` (
  `pasienId` int NOT NULL,
  `namaPasien` varchar(100) NOT NULL,
  `jenisKelamin` enum('L','P') NOT NULL,
  `noHp` varchar(15) DEFAULT NULL,
  `alamat` text,
  `tanggalDaftar` date DEFAULT (curdate())
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pasien`
--

INSERT INTO `pasien` (`pasienId`, `namaPasien`, `jenisKelamin`, `noHp`, `alamat`, `tanggalDaftar`) VALUES
(1, 'Ayu Lestari', 'P', '081111111001', 'Surabaya', '2026-06-02'),
(2, 'Budi Santoso', 'L', '081111111002', 'Gresik', '2026-06-02'),
(3, 'Citra Melati', 'P', '081111111003', 'Sidoarjo', '2026-06-02'),
(4, 'Dimas Pratama', 'L', '081111111004', 'Lamongan', '2026-06-02'),
(5, 'Siti Aisyah', 'P', '081111111005', 'Mojokerto', '2026-06-02'),
(6, 'Rina Wulandari', 'P', '081111111006', 'Surabaya', '2026-06-02'),
(7, 'Agus Salim', 'L', '081111111007', 'Gresik', '2026-06-02'),
(8, 'Nina Safitri', 'P', '081111111008', 'Sidoarjo', '2026-06-02'),
(9, 'Fajar Ramadhan', 'L', '081111111009', 'Malang', '2026-06-02'),
(10, 'Dewi Anggraini', 'P', '081111111010', 'Kediri', '2026-06-02'),
(11, 'Tono Wijaya', 'L', '081111111011', 'Jombang', '2026-06-02'),
(12, 'Lia Amelia', 'P', '081111111012', 'Bojonegoro', '2026-06-02'),
(13, 'Eko Prasetyo', 'L', '081111111013', 'Tuban', '2026-06-02'),
(14, 'Putri Zahra', 'P', '081111111014', 'Surabaya', '2026-06-02'),
(15, 'Yoga Saputra', 'L', '081111111015', 'Lamongan', '2026-06-02'),
(16, 'Maya Sari', 'P', '081111111016', 'Gresik', '2026-06-02'),
(17, 'Rudi Hartono', 'L', '081111111017', 'Sidoarjo', '2026-06-02'),
(18, 'Intan Permata', 'P', '081111111018', 'Malang', '2026-06-02'),
(19, 'Andi Kurniawan', 'L', '081111111019', 'Surabaya', '2026-06-02'),
(20, 'Salsa Bila', 'P', '081111111020', 'Mojokerto', '2026-06-02');

-- --------------------------------------------------------

--
-- Table structure for table `pembayaran`
--

CREATE TABLE `pembayaran` (
  `pembayaranId` int NOT NULL,
  `perawatanId` int NOT NULL,
  `tanggalPembayaran` datetime DEFAULT CURRENT_TIMESTAMP,
  `metodePembayaran` enum('Cash','Transfer','QRIS','Debit') DEFAULT NULL,
  `totalBayar` decimal(12,2) NOT NULL,
  `statusPembayaran` enum('Lunas','Belum Lunas') DEFAULT 'Lunas'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pembayaran`
--

INSERT INTO `pembayaran` (`pembayaranId`, `perawatanId`, `tanggalPembayaran`, `metodePembayaran`, `totalBayar`, `statusPembayaran`) VALUES
(1, 1, '2026-06-02 13:44:20', 'Cash', '235000.00', 'Lunas'),
(2, 2, '2026-06-02 13:44:20', 'QRIS', '270000.00', 'Lunas'),
(3, 3, '2026-06-02 13:44:20', 'Transfer', '120000.00', 'Lunas'),
(4, 4, '2026-06-02 13:44:20', 'Debit', '770000.00', 'Lunas'),
(5, 5, '2026-06-02 13:44:20', 'Cash', '175000.00', 'Lunas'),
(6, 6, '2026-06-02 13:44:20', 'QRIS', '200000.00', 'Lunas'),
(7, 7, '2026-06-02 13:44:20', 'Transfer', '335000.00', 'Lunas'),
(8, 8, '2026-06-02 13:44:20', 'Debit', '1500000.00', 'Lunas'),
(9, 9, '2026-06-02 13:44:20', 'Transfer', '110000.00', 'Lunas'),
(10, 10, '2026-06-02 13:44:20', 'Debit', '2010000.00', 'Lunas'),
(11, 11, '2026-06-02 13:44:20', 'QRIS', '1200000.00', 'Lunas'),
(12, 12, '2026-06-02 13:44:20', 'Cash', '560000.00', 'Lunas'),
(13, 13, '2026-06-02 13:44:20', 'QRIS', '125000.00', 'Lunas'),
(14, 14, '2026-06-02 13:44:20', 'Cash', '280000.00', 'Lunas'),
(15, 15, '2026-06-02 13:44:20', 'Debit', '675000.00', 'Belum Lunas'),
(16, 16, '2026-06-02 13:44:20', 'Transfer', '350000.00', 'Belum Lunas'),
(17, 17, '2026-06-02 13:44:20', 'Debit', '1035000.00', 'Lunas'),
(18, 18, '2026-06-02 13:44:20', 'Cash', '0.00', 'Belum Lunas'),
(19, 19, '2026-06-02 13:44:20', 'QRIS', '1000000.00', 'Lunas'),
(20, 20, '2026-06-02 13:44:20', 'Transfer', '165000.00', 'Lunas');

-- --------------------------------------------------------

--
-- Table structure for table `perawatan`
--

CREATE TABLE `perawatan` (
  `perawatanId` int NOT NULL,
  `pasienId` int NOT NULL,
  `dokterId` int DEFAULT NULL,
  `treatmentId` int DEFAULT NULL,
  `ruanganId` int DEFAULT NULL,
  `produkId` int DEFAULT NULL,
  `tanggalPerawatan` datetime DEFAULT CURRENT_TIMESTAMP,
  `catatanPerawatan` text,
  `statusPerawatan` enum('Proses','Selesai','Batal') DEFAULT 'Proses'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `perawatan`
--

INSERT INTO `perawatan` (`perawatanId`, `pasienId`, `dokterId`, `treatmentId`, `ruanganId`, `produkId`, `tanggalPerawatan`, `catatanPerawatan`, `statusPerawatan`) VALUES
(1, 1, 1, 1, 1, 1, '2026-06-02 13:44:20', 'Pasien treatment Facial Acne + Beli Acne Wash.', 'Selesai'),
(2, 2, 3, 2, 2, 2, '2026-06-02 13:44:20', 'Pasien treatment Brightening Facial + Beli Toner.', 'Selesai'),
(3, 3, NULL, NULL, NULL, 3, '2026-06-02 13:44:20', 'Pasien beli Sunscreen saja via kasir.', 'Selesai'),
(4, 4, 1, 4, 5, 3, '2026-06-02 13:44:20', 'Pasien treatment Laser NdYag + Beli Sunscreen.', 'Selesai'),
(5, 5, NULL, NULL, NULL, 4, '2026-06-02 13:44:20', 'Pasien beli Retinol Serum.', 'Selesai'),
(6, 6, 7, 6, 12, NULL, '2026-06-02 13:44:20', 'IPL Underarm tanpa beli produk.', 'Selesai'),
(7, 7, 9, 7, 12, 1, '2026-06-02 13:44:20', 'Pasien treatment IPL Acne + Beli Acne Wash.', 'Selesai'),
(8, 8, 10, 8, 7, NULL, '2026-06-02 13:44:20', 'Suntik Botox tanpa beli produk.', 'Selesai'),
(9, 9, NULL, NULL, NULL, 6, '2026-06-02 13:44:20', 'Pasien beli Centella Cream.', 'Selesai'),
(10, 10, 13, 10, 10, 15, '2026-06-02 13:44:20', 'Pasien treatment DNA Salmon + Beli Collagen Cream.', 'Selesai'),
(11, 11, 14, 11, 13, NULL, '2026-06-02 13:44:20', 'HIFU Full Face tanpa beli produk.', 'Selesai'),
(12, 12, 16, 12, 17, 5, '2026-06-02 13:44:20', 'Pasien treatment Oxy Geneo + Beli Vitamin C Serum.', 'Selesai'),
(13, 13, NULL, NULL, NULL, 12, '2026-06-02 13:44:20', 'Pasien beli Niacinamide.', 'Selesai'),
(14, 14, 1, 14, 1, 13, '2026-06-02 13:44:20', 'Pasien treatment Detox Facial + Beli Micellar Water.', 'Selesai'),
(15, 15, 3, 15, 2, 4, '2026-06-02 13:44:20', 'Pasien treatment Meso Glow + Beli Retinol Serum.', 'Proses'),
(16, 16, 4, 16, 14, NULL, '2026-06-02 13:44:20', 'Pembersihan milia, proses tindakan.', 'Proses'),
(17, 17, 7, 17, 10, 16, '2026-06-02 13:44:20', 'Pasien treatment Vampire Facial + Beli Repair Serum.', 'Proses'),
(18, 18, 9, 18, 13, NULL, '2026-06-02 13:44:20', 'Rencana RF Wajah tapi dibatalkan.', 'Batal'),
(19, 19, 10, 19, 7, NULL, '2026-06-02 13:44:20', 'Infus Whitening Premium.', 'Selesai'),
(20, 20, NULL, NULL, NULL, 19, '2026-06-02 13:44:20', 'Beli Alpha Arbutin Serum.', 'Selesai');

-- --------------------------------------------------------

--
-- Table structure for table `produk`
--

CREATE TABLE `produk` (
  `produkId` int NOT NULL,
  `namaProduk` varchar(100) NOT NULL,
  `kategoriProduk` varchar(50) DEFAULT NULL,
  `stokProduk` int DEFAULT '0',
  `hargaProduk` decimal(12,2) NOT NULL,
  `tanggalExpired` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `produk`
--

INSERT INTO `produk` (`produkId`, `namaProduk`, `kategoriProduk`, `stokProduk`, `hargaProduk`, `tanggalExpired`) VALUES
(1, 'Acne Facial Wash', 'Cleanser', 50, '85000.00', '2027-12-31'),
(2, 'Brightening Toner', 'Toner', 40, '95000.00', '2027-10-15'),
(3, 'Sunscreen SPF 50', 'Protection', 100, '120000.00', '2028-01-20'),
(4, 'Retinol Night Serum', 'Serum', 30, '175000.00', '2027-08-05'),
(5, 'Vitamin C Glow Serum', 'Serum', 45, '160000.00', '2027-09-12'),
(6, 'Centella Soothing Cream', 'Moisturizer', 60, '110000.00', '2027-11-18'),
(7, 'AHABHA Exfoliating Toner', 'Toner', 25, '105000.00', '2027-07-22'),
(8, 'Anti Aging Eye Cream', 'Cream', 20, '190000.00', '2027-05-30'),
(9, 'Lip Care Serum', 'Lip Balm', 35, '65000.00', '2027-04-14'),
(10, 'Clay Mask Matcha', 'Mask', 40, '80000.00', '2028-03-01'),
(11, 'Salicylic Acid Spot Gel', 'Acne Treatment', 55, '75000.00', '2027-06-19'),
(12, 'Niacinamide Moisturizer', 'Moisturizer', 70, '125000.00', '2028-02-10'),
(13, 'Micellar Water Rose', 'Cleanser', 80, '55000.00', '2028-05-25'),
(14, 'Hyaluronic Acid Mist', 'Face Mist', 50, '90000.00', '2027-10-01'),
(15, 'Collagen Firming Cream', 'Cream', 15, '210000.00', '2027-03-15'),
(16, 'Barrier Repair Serum', 'Serum', 30, '185000.00', '2027-11-30'),
(17, 'Gentle Milk Cleanser', 'Cleanser', 65, '85000.00', '2027-12-20'),
(18, 'Hydrogel Eye Patch', 'Mask', 100, '45000.00', '2028-04-05'),
(19, 'Alpha Arbutin Serum', 'Serum', 40, '165000.00', '2027-09-28'),
(20, 'Peeling Solution AHA BHA', 'Exfoliator', 20, '140000.00', '2027-08-17');

-- --------------------------------------------------------

--
-- Table structure for table `ruangan`
--

CREATE TABLE `ruangan` (
  `ruanganId` int NOT NULL,
  `namaRuangan` varchar(50) NOT NULL,
  `lantai` int DEFAULT NULL,
  `kapasitas` int DEFAULT NULL,
  `statusRuangan` enum('Tersedia','Dipakai','Maintenance') DEFAULT 'Tersedia'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `ruangan`
--

INSERT INTO `ruangan` (`ruanganId`, `namaRuangan`, `lantai`, `kapasitas`, `statusRuangan`) VALUES
(1, 'Ruang Facial 01', 1, 3, 'Tersedia'),
(2, 'Ruang Facial 02', 1, 3, 'Dipakai'),
(3, 'Ruang Konsultasi 1', 1, 1, 'Tersedia'),
(4, 'Ruang Konsultasi 2', 1, 1, 'Tersedia'),
(5, 'Ruang Tindakan Laser 1', 2, 1, 'Tersedia'),
(6, 'Ruang Tindakan Laser 2', 2, 1, 'Maintenance'),
(7, 'Ruang Injeksi & Botox', 2, 2, 'Dipakai'),
(8, 'Ruang Peeling 01', 1, 2, 'Tersedia'),
(9, 'Ruang Peeling 02', 1, 2, 'Tersedia'),
(10, 'Ruang VIP Treatment 1', 3, 1, 'Tersedia'),
(11, 'Ruang VIP Treatment 2', 3, 1, 'Dipakai'),
(12, 'Ruang IPL Therapy', 2, 2, 'Tersedia'),
(13, 'Ruang HIFU & RF', 2, 2, 'Tersedia'),
(14, 'Ruang Bedah Minor', 3, 1, 'Tersedia'),
(15, 'Ruang Tunggu Utama', 1, 15, 'Tersedia'),
(16, 'Ruang Tunggu VIP', 3, 5, 'Tersedia'),
(17, 'Ruang Facial 03', 1, 4, 'Tersedia'),
(18, 'Ruang Tindakan Laser 3', 2, 1, 'Tersedia'),
(19, 'Ruang Apotek', 1, 2, 'Tersedia'),
(20, 'Ruang Observasi', 2, 3, 'Tersedia');

-- --------------------------------------------------------

--
-- Table structure for table `treatment`
--

CREATE TABLE `treatment` (
  `treatmentId` int NOT NULL,
  `namaTreatment` varchar(100) NOT NULL,
  `kategoriTreatment` varchar(50) DEFAULT NULL,
  `hargaTreatment` decimal(12,2) NOT NULL,
  `deskripsiTreatment` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `treatment`
--

INSERT INTO `treatment` (`treatmentId`, `namaTreatment`, `kategoriTreatment`, `hargaTreatment`, `deskripsiTreatment`) VALUES
(1, 'Facial Acne Therapy', 'Facial', '150000.00', 'Pembersihan komedo dan jerawat mendalam serta masker khusus acne.'),
(2, 'Brightening Facial Glow', 'Facial', '175000.00', 'Facial untuk mencerahkan wajah kusam dan memberikan efek glowing.'),
(3, 'Chemical Peeling Acne', 'Peeling', '250000.00', 'Pengangkatan sel kulit mati khusus untuk meredakan jerawat aktif.'),
(4, 'Laser NdYag Rejuve', 'Laser', '650000.00', 'Peremajaan kulit menggunakan teknologi laser untuk menyamarkan flek.'),
(5, 'Microdermabrasion', 'Exfoliation', '300000.00', 'Pengikisan sel kulit mati secara mekanis untuk menghaluskan tekstur kulit.'),
(6, 'IPL Hair Removal Underarm', 'IPL', '200000.00', 'Menghilangkan bulu ketiak secara permanen menggunakan teknologi cahaya.'),
(7, 'IPL Acne Therapy', 'IPL', '250000.00', 'Terapi sinar untuk membunuh bakteri penyebab jerawat parah.'),
(8, 'Botox Forehead', 'Injeksi', '1500000.00', 'Injeksi botox untuk menghilangkan kerutan di dahi.'),
(9, 'Filler Lip', 'Injeksi', '2500000.00', 'Injeksi filler untuk memberikan volume dan bentuk bibir yang ideal.'),
(10, 'Skin Booster Salmon DNA', 'Injeksi', '1800000.00', 'Injeksi ekstrak DNA salmon untuk hidrasi dan regenerasi kulit maksimal.'),
(11, 'HIFU Full Face', 'Lifting', '1200000.00', 'Pengencangan kulit wajah tanpa bedah menggunakan teknologi ultrasound.'),
(12, 'Oxy Geneo Facial', 'Facial', '400000.00', 'Perawatan 3-in-1: eksfoliasi, infus nutrisi, dan oksigenasi kulit.'),
(13, 'Black Doll Laser Peel', 'Laser', '700000.00', 'Laser menggunakan karbon aktif untuk mengecilkan pori-pori wajah.'),
(14, 'Detox Facial Multi-Vitamin', 'Facial', '225000.00', 'Mengeluarkan racun polusi pada kulit wajah dengan serum vitamin.'),
(15, 'Meso Glow Facial', 'Injeksi', '500000.00', 'Pemasukan serum pencerah ke dalam lapisan kulit dengan jarum mikro.'),
(16, 'Cauter Milia/Kutil', 'Surgical', '350000.00', 'Pembersihan bintil milia atau kutil menggunakan alat kouterisasi.'),
(17, 'PRP Treatment (Vampire Facial)', 'Therapy', '850000.00', 'Terapi menggunakan plasma darah sendiri untuk menyembuhkan scar bopeng.'),
(18, 'RF Wajah (Radio Frequency)', 'Lifting', '250000.00', 'Pengencangan wajah dan penirusan pipi tembem menggunakan gelombang radio.'),
(19, 'Infus Whitening Premium', 'Injeksi', '1000000.00', 'Infus vitamin dan antioksidan dosis tinggi untuk mencerahkan seluruh tubuh.'),
(20, 'Thread Lift (Tanam Benang) Hidung', 'Lifting', '3000000.00', 'Membentuk dan memancungkan hidung menggunakan benang protein steril.');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dokter`
--
ALTER TABLE `dokter`
  ADD PRIMARY KEY (`dokterId`);

--
-- Indexes for table `pasien`
--
ALTER TABLE `pasien`
  ADD PRIMARY KEY (`pasienId`);

--
-- Indexes for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`pembayaranId`),
  ADD KEY `perawatanId` (`perawatanId`);

--
-- Indexes for table `perawatan`
--
ALTER TABLE `perawatan`
  ADD PRIMARY KEY (`perawatanId`),
  ADD KEY `pasienId` (`pasienId`),
  ADD KEY `dokterId` (`dokterId`),
  ADD KEY `treatmentId` (`treatmentId`),
  ADD KEY `ruanganId` (`ruanganId`),
  ADD KEY `produkId` (`produkId`);

--
-- Indexes for table `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`produkId`);

--
-- Indexes for table `ruangan`
--
ALTER TABLE `ruangan`
  ADD PRIMARY KEY (`ruanganId`);

--
-- Indexes for table `treatment`
--
ALTER TABLE `treatment`
  ADD PRIMARY KEY (`treatmentId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `dokter`
--
ALTER TABLE `dokter`
  MODIFY `dokterId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `pasien`
--
ALTER TABLE `pasien`
  MODIFY `pasienId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `pembayaranId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `perawatan`
--
ALTER TABLE `perawatan`
  MODIFY `perawatanId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `produk`
--
ALTER TABLE `produk`
  MODIFY `produkId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `ruangan`
--
ALTER TABLE `ruangan`
  MODIFY `ruanganId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `treatment`
--
ALTER TABLE `treatment`
  MODIFY `treatmentId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `pembayaran_ibfk_1` FOREIGN KEY (`perawatanId`) REFERENCES `perawatan` (`perawatanId`);

--
-- Constraints for table `perawatan`
--
ALTER TABLE `perawatan`
  ADD CONSTRAINT `perawatan_ibfk_1` FOREIGN KEY (`pasienId`) REFERENCES `pasien` (`pasienId`),
  ADD CONSTRAINT `perawatan_ibfk_2` FOREIGN KEY (`dokterId`) REFERENCES `dokter` (`dokterId`),
  ADD CONSTRAINT `perawatan_ibfk_3` FOREIGN KEY (`treatmentId`) REFERENCES `treatment` (`treatmentId`),
  ADD CONSTRAINT `perawatan_ibfk_4` FOREIGN KEY (`ruanganId`) REFERENCES `ruangan` (`ruanganId`),
  ADD CONSTRAINT `perawatan_ibfk_5` FOREIGN KEY (`produkId`) REFERENCES `produk` (`produkId`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
