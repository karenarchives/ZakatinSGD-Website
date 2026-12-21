-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 09, 2026 at 10:05 AM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db`
--
CREATE DATABASE IF NOT EXISTS `db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `db`;
--
-- Database: `db_daspro`
--
CREATE DATABASE IF NOT EXISTS `db_daspro` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `db_daspro`;

-- --------------------------------------------------------

--
-- Table structure for table `chat_nilai`
--

CREATE TABLE `chat_nilai` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `nilai` tinyint(4) NOT NULL,
  `sumber` varchar(10) NOT NULL,
  `pertanyaan` varchar(300) NOT NULL,
  `jawaban` text NOT NULL,
  `waktu` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chat_nilai`
--

INSERT INTO `chat_nilai` (`id`, `user_id`, `nilai`, `sumber`, `pertanyaan`, `jawaban`, `waktu`) VALUES
(1, 1, 1, 'faq', 'Berapa nisab zakat?', 'Nisab adalah batas minimal harta agar wajib zakat.Penghasilan, maal, emas, perdagangan: setara 85 gram emas (≈ Rp 190.290.945 saat ini).Pertanian: 653 kg gabah kering giling.Fitrah: tidak ada nisab.', '2026-12-08 12:22:58'),
(2, 1, -1, 'ai', 'zakat itu apa', 'Halo! Saya Tanya Zakat dari aplikasi Sistem Zakat UIN Sunan Gunung Djati Bandung. \n\nSecara bahasa, **zakat** berarti bersih, suci, dan berkembang. Secara istilah, zakat adalah sebagian harta tertentu yang wajib dikeluarkan oleh seorang Muslim untuk diberikan kepada golongan yang berhak menerimanya (8 asnaf) apabila telah mencapai syarat tertentu (nisab dan haul).\n\nZakat merupakan rukun Islam ketiga dan berfungsi untuk:\n- Membersihkan harta dan jiwa muzaki (pemberi zakat)\n- Membantu perekonomian mustahik (penerima zakat)\n- Mewujudkan keadilan sosial\n\nDalam aplikasi ini, Anda bisa menjelajahi berbagai menu seperti **Hitung** untuk menghitung zakat penghasilan atau maal, **Bayar**, hingga melihat daftar **Mustahik**. \n\nAda hal lain seputar zakat, infak, atau cara penggunaan aplikasi yang ingin Anda tanyakan?', '2026-12-08 12:23:24'),
(3, 1, 1, 'ai', 'apa itu fisabililah', 'Halo! Fisabilillah adalah salah satu dari 8 golongan (asnaf) yang berhak menerima zakat, sebagaimana tercantum dalam QS. At-Taubah: 60.\n\nSecara bahasa, **fisabilillah** berarti \"orang-orang yang berada di jalan Allah\". Dalam konteks zakat, istilah ini merujuk pada:\n- Orang atau lembaga yang berjuang, berdakwah, dan menegakkan agama Allah.\n- Kegiatan kebaikan umum untuk kemaslahatan umat Islam, seperti pembangunan sarana ibadah, pendidikan Islam, dan pelayanan sosial yang tidak berorientasi profit.\n\nAda pertanyaan lain seputar zakat atau cara menggunakan aplikasi ini? Silakan sampaikan!', '2026-12-08 13:53:31'),
(4, 2, 1, 'ai', 'apa itu amil zakat', 'Halo! Saya Tanya Zakat dari aplikasi UIN Sunan Gunung Djati Bandung. \n\nAmil zakat adalah pihak yang diberi wewenang dan tugas untuk mengumpulkan, mengelola, menjaga, serta mendistribusikan zakat kepada yang berhak. Dalam Al-Qur\'an (QS. At-Taubah: 60), amil termasuk dalam salah satu dari **8 golongan (asnaf) yang berhak menerima zakat**, sebagai bentuk penghargaan atas tenaga dan tugas sosial yang mereka jalankan.\n\nTugas utama amil meliputi:\n- **Pendataan:** Mencatat muzakki (pemberi zakat) dan mustahik (penerima zakat).\n- **Pengumpulan:** Menerima dan menghitung zakat, infak, atau sedekah.\n- **Pendistribusian:** Menyalurkan dana zakat secara tepat sasaran kepada mustahik yang membutuhkan.\n\nDi aplikasi ini, Anda juga bisa melihat daftar mustahik, menghitung zakat, hingga mencatat pembayarannya. Ada hal lain tentang zakat yang ingin ditanyakan?', '2026-12-08 15:39:01'),
(5, 2, 1, 'ai', 'gaji saya 100.000.000 per bulan jadi zakat yang perlu saya keluarkan perbulan berapa', 'Wah, alhamdulillah atas rezekinya! Mari kita hitung zakat penghasilan Anda.\n\nNisab zakat penghasilan adalah setara 85 gram emas per tahun (atau sekitar Rp 15.786.015 per bulan, berdasarkan harga acuan aplikasi Rp 2.228.614/gram). \n\nKarena gaji Anda **Rp 100.000.000 per bulan**, jumlah tersebut sudah **melebihi nisab**, sehingga wajib dikeluarkan zakatnya.\n\nCara menghitungnya:\n- Kadar zakat penghasilan adalah **2,5%**.\n- 2,5% × Rp 100.000.000 = **Rp 2.500.000 per bulan**.\n\nJadi, zakat yang perlu Anda keluarkan setiap bulan adalah **Rp 2.500.000**. \n\nAnda bisa langsung mencatat dan membayarnya melalui menu **Hitung** atau **Bayar** di aplikasi ini ya!', '2026-12-08 15:41:15');

-- --------------------------------------------------------

--
-- Table structure for table `harga_beras`
--

CREATE TABLE `harga_beras` (
  `id` int(11) NOT NULL,
  `medium` bigint(20) NOT NULL,
  `premium` bigint(20) DEFAULT NULL,
  `tanggal_data` varchar(40) DEFAULT NULL,
  `sumber` varchar(20) NOT NULL,
  `waktu` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `harga_beras`
--

INSERT INTO `harga_beras` (`id`, `medium`, `premium`, `tanggal_data`, `sumber`, `waktu`) VALUES
(1, 13622, 16247, '09 Desember 2026', 'otomatis', '2026-12-09 01:26:08'),
(2, 13622, 16247, '09 Desember 2026', 'otomatis', '2026-12-09 01:26:27'),
(3, 13622, 16247, '09 Desember 2026', 'otomatis', '2026-12-09 01:26:58'),
(4, 13622, 16247, '09 Desember 2026', 'otomatis', '2026-12-09 01:26:59'),
(5, 13748, 16280, '09 Desember 2026', 'otomatis', '2026-12-09 07:28:34');

-- --------------------------------------------------------

--
-- Table structure for table `harga_beras_coba`
--

CREATE TABLE `harga_beras_coba` (
  `id` tinyint(4) NOT NULL,
  `waktu` datetime NOT NULL,
  `pesan` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `harga_emas`
--

CREATE TABLE `harga_emas` (
  `id` int(11) NOT NULL,
  `harga_gram` bigint(20) NOT NULL,
  `usd_per_oz` decimal(12,2) DEFAULT NULL,
  `kurs_idr` decimal(14,2) DEFAULT NULL,
  `sumber` varchar(20) NOT NULL,
  `waktu` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `harga_emas`
--

INSERT INTO `harga_emas` (`id`, `harga_gram`, `usd_per_oz`, `kurs_idr`, `sumber`, `waktu`) VALUES
(1, 2240416, 3785.20, 18409.79, 'otomatis', '2026-12-08 06:43:40'),
(2, 2240416, 3785.20, 18409.79, 'otomatis', '2026-12-08 06:43:40'),
(3, 2240416, 3785.20, 18409.79, 'otomatis', '2026-12-08 06:43:40'),
(4, 2240416, 3785.20, 18409.79, 'otomatis', '2026-12-08 06:43:40'),
(5, 2240416, 3785.20, 18409.79, 'otomatis', '2026-12-08 06:43:40'),
(6, 2239256, 3783.24, 18409.79, 'otomatis', '2026-12-08 06:43:55'),
(7, 2240374, 3785.13, 18409.79, 'otomatis', '2026-12-08 07:11:55'),
(8, 2242097, 3788.04, 18409.79, 'otomatis', '2026-12-08 07:26:30'),
(9, 2234953, 3775.97, 18409.79, 'otomatis', '2026-12-08 09:18:13'),
(10, 2238717, 3782.33, 18409.79, 'otomatis', '2026-12-08 12:05:28'),
(11, 2228614, 3765.26, 18409.79, 'otomatis', '2026-12-08 13:40:48'),
(12, 2224932, 3759.04, 18409.79, 'otomatis', '2026-12-08 22:45:59'),
(13, 2223438, 3764.66, 18369.96, 'otomatis', '2026-12-09 00:21:17'),
(14, 2215093, 3750.53, 18369.96, 'otomatis', '2026-12-09 01:15:16'),
(15, 2220414, 3759.54, 18369.96, 'otomatis', '2026-12-09 01:26:22'),
(16, 2219570, 3758.11, 18369.96, 'otomatis', '2026-12-09 07:28:35');

-- --------------------------------------------------------

--
-- Table structure for table `harga_emas_coba`
--

CREATE TABLE `harga_emas_coba` (
  `id` tinyint(4) NOT NULL,
  `waktu` datetime NOT NULL,
  `pesan` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `harga_kripto`
--

CREATE TABLE `harga_kripto` (
  `id` int(11) NOT NULL,
  `kode` varchar(10) NOT NULL,
  `harga_idr` decimal(24,2) NOT NULL,
  `sumber` varchar(20) NOT NULL,
  `waktu` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `harga_kripto`
--

INSERT INTO `harga_kripto` (`id`, `kode`, `harga_idr`, `sumber`, `waktu`) VALUES
(1, 'BTC', 865062571.00, 'otomatis', '2026-12-09 03:14:33'),
(2, 'ETH', 26014260.00, 'otomatis', '2026-12-09 03:14:33'),
(3, 'USDT', 18379.77, 'otomatis', '2026-12-09 03:14:33'),
(4, 'BNB', 8130816.00, 'otomatis', '2026-12-09 03:14:33'),
(5, 'SOL', 1087627.00, 'otomatis', '2026-12-09 03:14:33'),
(6, 'XRP', 14420.10, 'otomatis', '2026-12-09 03:14:33'),
(7, 'BTC', 886165634.00, 'otomatis', '2026-12-09 07:21:55'),
(8, 'ETH', 26349726.00, 'otomatis', '2026-12-09 07:21:55'),
(9, 'USDT', 18377.38, 'otomatis', '2026-12-09 07:21:55'),
(10, 'BNB', 8276115.00, 'otomatis', '2026-12-09 07:21:55'),
(11, 'SOL', 1109130.00, 'otomatis', '2026-12-09 07:21:55'),
(12, 'XRP', 14643.64, 'otomatis', '2026-12-09 07:21:55');

-- --------------------------------------------------------

--
-- Table structure for table `harga_kripto_coba`
--

CREATE TABLE `harga_kripto_coba` (
  `id` tinyint(4) NOT NULL,
  `waktu` datetime NOT NULL,
  `pesan` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `log_notifikasi`
--

CREATE TABLE `log_notifikasi` (
  `id` int(11) NOT NULL,
  `pengingat_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `kanal` enum('wa','email') NOT NULL,
  `tujuan` varchar(120) NOT NULL,
  `status` enum('terkirim','gagal') NOT NULL,
  `pesan_error` text DEFAULT NULL,
  `waktu` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `log_notifikasi`
--

INSERT INTO `log_notifikasi` (`id`, `pengingat_id`, `user_id`, `kanal`, `tujuan`, `status`, `pesan_error`, `waktu`) VALUES
(1, 1, 1, 'wa', '082216546669', 'terkirim', '', '2026-12-08 06:32:04'),
(2, 1, 1, 'wa', '6285945273385', 'terkirim', '', '2026-12-08 06:51:00'),
(3, 1, 1, 'wa', '6285973644874', 'terkirim', '', '2026-12-08 06:52:08'),
(4, 1, 1, 'wa', '6282219801827', 'terkirim', '', '2026-12-08 06:56:07'),
(5, 1, 1, 'wa', '6287720030404', 'terkirim', '', '2026-12-08 07:08:34'),
(6, 4, 1, 'wa', '6287720030404', 'terkirim', '', '2026-12-08 07:18:12'),
(7, 4, 1, 'email', 'karenagusw@gmail.com', 'gagal', 'Email pengirim / App Password belum diisi (menu Pengingat > Pengaturan Pengiriman)', '2026-12-08 07:18:12'),
(8, 1, 1, 'wa', '6282216546669', 'terkirim', '', '2026-12-08 11:03:52'),
(9, 1, 1, 'wa', '6282216546669', 'terkirim', '', '2026-12-08 13:05:40'),
(10, 1, 1, 'wa', '62859395205177', 'terkirim', '', '2026-12-09 02:23:28'),
(11, 0, 1, 'wa', '62859395205177', 'terkirim', NULL, '2026-12-09 02:27:32'),
(12, 1, 1, 'wa', '6285282413750', 'terkirim', '', '2026-12-09 02:28:38'),
(13, 0, 1, 'wa', '6285282413750', 'terkirim', NULL, '2026-12-09 02:29:03'),
(14, 1, 1, 'wa', '6281241126266', 'terkirim', '', '2026-12-09 02:30:09'),
(15, 0, 1, 'wa', '6281241126266', 'terkirim', NULL, '2026-12-09 02:30:36'),
(16, 1, 1, 'wa', '6281241126266', 'terkirim', '', '2026-12-09 02:32:18'),
(17, 3, 1, 'wa', '6281241126266', 'terkirim', '', '2026-12-09 02:32:29'),
(18, 3, 1, 'email', 'karenagusw@gmail.com', 'terkirim', '', '2026-12-09 02:32:34');

-- --------------------------------------------------------

--
-- Table structure for table `mustahik`
--

CREATE TABLE `mustahik` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `asnaf` tinyint(4) NOT NULL,
  `penghasilan` bigint(20) NOT NULL,
  `tanggungan` int(11) NOT NULL,
  `darurat` tinyint(4) NOT NULL,
  `skor` int(11) NOT NULL,
  `dibuat` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mustahik`
--

INSERT INTO `mustahik` (`id`, `nama`, `asnaf`, `penghasilan`, `tanggungan`, `darurat`, `skor`, `dibuat`) VALUES
(2, 'Nabil', 1, 1000000, 3, 1, 145, '2026-12-08 00:43:44'),
(3, 'Gilang', 0, 1200000, 3, 0, 135, '2026-12-08 01:31:47'),
(4, 'Alipuy', 4, 1000000, 2, 0, 110, '2026-12-08 01:55:38'),
(5, 'Hasybi', 1, 1200000, 4, 1, 150, '2026-12-08 03:41:06'),
(6, 'Irfan', 4, 1000000, 2, 1, 130, '2026-12-08 05:36:36'),
(7, 'Raza', 3, 500000, 3, 1, 120, '2026-12-08 07:09:21'),
(8, 'Aula Muafiyah', 3, 1200000, 3, 1, 110, '2026-12-08 09:19:10'),
(9, 'Galang', 6, 500000, 3, 1, 125, '2026-12-08 12:07:10'),
(10, 'Muhadin', 0, 1000000, 0, 1, 140, '2026-12-08 13:43:24'),
(11, 'Khotibul Imam', 3, 500000, 3, 1, 120, '2026-12-09 00:11:53'),
(12, 'Khotibul Imam', 3, 500000, 3, 1, 120, '2026-12-09 00:11:55'),
(13, 'Khotibul', 1, 0, 20, 1, 180, '2026-12-09 00:25:13');

-- --------------------------------------------------------

--
-- Table structure for table `mutasi_dompet`
--

CREATE TABLE `mutasi_dompet` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `jenis` enum('topup','bayar','poin','tukar') NOT NULL,
  `saldo` bigint(20) NOT NULL DEFAULT 0,
  `poin` int(11) NOT NULL DEFAULT 0,
  `status` enum('menunggu','disetujui','ditolak') NOT NULL DEFAULT 'disetujui',
  `ket` varchar(120) DEFAULT NULL,
  `waktu` timestamp NULL DEFAULT current_timestamp(),
  `metode` varchar(20) DEFAULT NULL,
  `referensi` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mutasi_dompet`
--

INSERT INTO `mutasi_dompet` (`id`, `user_id`, `jenis`, `saldo`, `poin`, `status`, `ket`, `waktu`, `metode`, `referensi`) VALUES
(1, 1, 'topup', 100000, 0, 'disetujui', 'Top-up saldo', '2026-12-08 07:31:24', NULL, NULL),
(2, 1, 'bayar', -10000, 1, 'disetujui', 'Zakat Maal', '2026-12-08 07:31:44', NULL, NULL),
(3, 1, 'bayar', -90000, 9, 'disetujui', 'Zakat Fitrah', '2026-12-08 07:31:52', NULL, NULL),
(4, 1, 'topup', 10000, 0, 'ditolak', 'Kadaluarsa', '2026-12-08 08:54:10', 'QRIS', 'QR-4'),
(7, 1, 'topup', 10000, 0, 'disetujui', 'Top-up saldo', '2026-12-08 08:58:22', 'GoPay', NULL),
(8, 1, 'bayar', -10000, 1, 'disetujui', 'Zakat Fitrah', '2026-12-08 08:58:41', NULL, NULL),
(9, 1, 'topup', 10000, 0, 'disetujui', 'Top-up saldo', '2026-12-08 09:01:22', 'GoPay', NULL),
(11, 1, 'topup', 50000, 0, 'ditolak', 'Kadaluarsa', '2026-12-08 12:09:41', 'QRIS', 'QR-11'),
(12, 9, 'topup', 10000, 0, 'ditolak', 'Kadaluarsa', '2026-12-08 13:35:08', 'QRIS', 'QR-12'),
(13, 1, 'topup', 50000, 0, 'ditolak', 'Kadaluarsa', '2026-12-09 00:11:11', 'QRIS', 'QR-13');

-- --------------------------------------------------------

--
-- Table structure for table `pengaturan_notif`
--

CREATE TABLE `pengaturan_notif` (
  `kunci` varchar(40) NOT NULL,
  `nilai` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengaturan_notif`
--

INSERT INTO `pengaturan_notif` (`kunci`, `nilai`) VALUES
('kunci_kuitansi', '05996e3b31ccf4b6389460c2c9b388b93c1c5ece7e9f2c89a2414c1bac19f8b0'),
('smtp_from_name', 'Sistem Zakat UIN SGD'),
('smtp_host', 'smtp.gmail.com'),
('smtp_pass', 'jcivpqjtezbfsiyg'),
('smtp_port', '587'),
('smtp_user', 'karenarchivesmail@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `pengingat_zakat`
--

CREATE TABLE `pengingat_zakat` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `jenis` varchar(50) NOT NULL,
  `nominal` bigint(20) NOT NULL DEFAULT 0,
  `frekuensi` enum('sekali','bulanan','tahunan') NOT NULL DEFAULT 'bulanan',
  `kanal` enum('wa','email','keduanya') NOT NULL DEFAULT 'keduanya',
  `tanggal_berikutnya` date NOT NULL,
  `catatan` varchar(200) DEFAULT NULL,
  `terakhir_dikirim` datetime DEFAULT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `dibuat` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengingat_zakat`
--

INSERT INTO `pengingat_zakat` (`id`, `user_id`, `jenis`, `nominal`, `frekuensi`, `kanal`, `tanggal_berikutnya`, `catatan`, `terakhir_dikirim`, `aktif`, `dibuat`) VALUES
(1, 1, 'Zakat Mal', 2500000, 'sekali', 'wa', '2026-12-08', 'Tes pengingat', NULL, 1, '2026-12-08 06:08:00'),
(2, 1, 'Zakat Mal', 2500000, 'sekali', 'wa', '2026-12-08', 'Tes pengingat', NULL, 0, '2026-12-08 06:14:55'),
(3, 1, 'Zakat Penghasilan', 1000000, 'bulanan', 'keduanya', '2026-12-08', NULL, NULL, 1, '2026-12-08 06:50:53'),
(4, 1, 'Zakat Penghasilan', 1000000, 'bulanan', 'keduanya', '2026-12-08', NULL, NULL, 1, '2026-12-08 06:52:02'),
(5, 1, 'Zakat Penghasilan', 999978, 'bulanan', 'keduanya', '2026-12-08', NULL, NULL, 1, '2026-12-08 06:56:02'),
(6, 1, 'Zakat Penghasilan', 999975, 'bulanan', 'keduanya', '2026-12-08', NULL, NULL, 1, '2026-12-08 07:08:27'),
(7, 1, 'Zakat Penghasilan', 0, 'bulanan', 'keduanya', '2026-12-08', NULL, NULL, 1, '2026-12-08 11:03:48'),
(8, 1, 'Zakat Penghasilan', 1000000, 'bulanan', 'keduanya', '2026-12-09', NULL, NULL, 1, '2026-12-09 02:28:34'),
(9, 1, 'Zakat Penghasilan', 1000000, 'bulanan', 'keduanya', '2026-12-09', NULL, NULL, 1, '2026-12-09 02:30:05');

-- --------------------------------------------------------

--
-- Table structure for table `penyaluran`
--

CREATE TABLE `penyaluran` (
  `id` int(11) NOT NULL,
  `jumlah` bigint(20) NOT NULL,
  `waktu` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penyaluran`
--

INSERT INTO `penyaluran` (`id`, `jumlah`, `waktu`) VALUES
(1, 2725248, '2026-12-08 03:42:58'),
(2, 3859999, '2026-12-08 09:20:53'),
(3, 1874998, '2026-12-08 12:08:40'),
(4, 37500001, '2026-12-09 00:25:32');

-- --------------------------------------------------------

--
-- Table structure for table `percobaan_auth`
--

CREATE TABLE `percobaan_auth` (
  `id` bigint(20) NOT NULL,
  `aksi` varchar(20) NOT NULL,
  `kunci` varchar(64) NOT NULL,
  `waktu` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `percobaan_auth`
--

INSERT INTO `percobaan_auth` (`id`, `aksi`, `kunci`, `waktu`) VALUES
(1, 'cek', '::1', '2026-12-08 10:47:50'),
(2, 'cek', '::1', '2026-12-08 10:48:09'),
(3, 'cek', '::1', '2026-12-08 10:48:12'),
(4, 'cek', '::1', '2026-12-08 10:48:12'),
(5, 'cek', '::1', '2026-12-08 10:49:12'),
(6, 'cek', '::1', '2026-12-08 10:49:16'),
(7, 'cek', '::1', '2026-12-08 10:49:19'),
(10, 'cek', '::1', '2026-12-08 11:05:24'),
(11, 'cek', '::1', '2026-12-08 11:05:25'),
(12, 'cek', '::1', '2026-12-08 11:05:36'),
(18, 'cek', '::1', '2026-12-08 12:01:08'),
(19, 'cek', '::1', '2026-12-08 12:01:09'),
(20, 'cek', '::1', '2026-12-08 12:01:19'),
(30, 'cek', '::1', '2026-12-08 13:32:43'),
(36, 'cek', '::1', '2026-12-08 15:26:19'),
(37, 'cek', '::1', '2026-12-08 15:26:25'),
(45, 'cek', '::1', '2026-12-09 00:12:46'),
(48, 'cek', '::1', '2026-12-09 00:22:42'),
(51, 'cek', '::1', '2026-12-09 00:47:10'),
(53, 'cek', '::1', '2026-12-09 00:47:35'),
(15, 'chat', 'u1', '2026-12-08 11:54:18'),
(16, 'chat', 'u1', '2026-12-08 11:55:18'),
(17, 'chat', 'u1', '2026-12-08 11:59:25'),
(24, 'chat', 'u1', '2026-12-08 12:04:46'),
(25, 'chat', 'u1', '2026-12-08 12:05:06'),
(26, 'chat', 'u1', '2026-12-08 12:07:36'),
(28, 'chat', 'u1', '2026-12-08 12:23:05'),
(33, 'chat', 'u1', '2026-12-08 13:41:38'),
(35, 'chat', 'u1', '2026-12-08 13:53:40'),
(55, 'chat', 'u13', '2026-12-09 00:49:47'),
(56, 'chat', 'u13', '2026-12-09 00:50:04'),
(57, 'chat', 'u13', '2026-12-09 00:50:43'),
(58, 'chat', 'u13', '2026-12-09 00:50:57'),
(40, 'chat', 'u2', '2026-12-08 15:38:38'),
(42, 'chat', 'u2', '2026-12-08 15:40:10'),
(43, 'chat', 'u2', '2026-12-08 15:41:06'),
(8, 'daftar', '::1', '2026-12-08 10:49:23'),
(9, 'daftar', '::1', '2026-12-08 10:49:30'),
(13, 'daftar', '::1', '2026-12-08 11:05:52'),
(21, 'daftar', '::1', '2026-12-08 12:02:50'),
(31, 'daftar', '::1', '2026-12-08 13:33:17'),
(38, 'daftar', '::1', '2026-12-08 15:27:05'),
(46, 'daftar', '::1', '2026-12-09 00:13:28'),
(49, 'daftar', '::1', '2026-12-09 00:23:20'),
(52, 'daftar', '::1', '2026-12-09 00:47:13'),
(65, 'kirim_kw', 'u1', '2026-12-09 02:27:16'),
(66, 'kirim_kw', 'u1', '2026-12-09 02:27:21'),
(67, 'kirim_kw', 'u1', '2026-12-09 02:27:29'),
(68, 'kirim_kw', 'u1', '2026-12-09 02:29:02'),
(69, 'kirim_kw', 'u1', '2026-12-09 02:30:35'),
(27, 'nilai', 'u1', '2026-12-08 12:22:58'),
(29, 'nilai', 'u1', '2026-12-08 12:23:24'),
(34, 'nilai', 'u1', '2026-12-08 13:53:31'),
(41, 'nilai', 'u2', '2026-12-08 15:39:01'),
(44, 'nilai', 'u2', '2026-12-08 15:41:15'),
(14, 'verif', '::1', '2026-12-08 11:06:42'),
(22, 'verif', '::1', '2026-12-08 12:03:29'),
(23, 'verif', '::1', '2026-12-08 12:03:33'),
(32, 'verif', '::1', '2026-12-08 13:34:41'),
(39, 'verif', '::1', '2026-12-08 15:27:43'),
(47, 'verif', '::1', '2026-12-09 00:13:56'),
(50, 'verif', '::1', '2026-12-09 00:23:54'),
(54, 'verif', '::1', '2026-12-09 00:48:41'),
(59, 'verifikasi_kw', '::1', '2026-12-09 02:06:43'),
(60, 'verifikasi_kw', '::1', '2026-12-09 02:06:45'),
(61, 'verifikasi_kw', '::1', '2026-12-09 02:07:17'),
(62, 'verifikasi_kw', '::1', '2026-12-09 02:07:23'),
(63, 'verifikasi_kw', '::1', '2026-12-09 02:08:01'),
(64, 'verifikasi_kw', '::1', '2026-12-09 02:08:58'),
(70, 'verifikasi_kw', '::1', '2026-12-09 02:30:52');

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_zakat`
--

CREATE TABLE `riwayat_zakat` (
  `id` int(11) NOT NULL,
  `jenis` varchar(50) NOT NULL,
  `jumlah` bigint(20) NOT NULL,
  `waktu` timestamp NULL DEFAULT current_timestamp(),
  `status` enum('menunggu','disetujui','ditolak') NOT NULL DEFAULT 'disetujui',
  `user_id` int(11) DEFAULT NULL,
  `alasan` varchar(255) DEFAULT NULL,
  `diproses_oleh` int(11) DEFAULT NULL,
  `diproses_waktu` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `riwayat_zakat`
--

INSERT INTO `riwayat_zakat` (`id`, `jenis`, `jumlah`, `waktu`, `status`, `user_id`, `alasan`, `diproses_oleh`, `diproses_waktu`) VALUES
(1, 'Zakat Fitrah', 75000, '2026-12-08 00:43:01', 'disetujui', NULL, NULL, NULL, NULL),
(2, 'Zakat Penghasilan', 25250, '2026-12-08 00:55:30', 'disetujui', NULL, NULL, NULL, NULL),
(3, 'Zakat Penghasilan', 2625000, '2026-12-08 03:42:40', 'disetujui', 1, NULL, 1, '2026-12-08 10:42:40'),
(4, 'Zakat Maal', 10000, '2026-12-08 07:31:44', 'disetujui', 1, 'Dibayar dari saldo dompet', NULL, '2026-12-08 14:31:44'),
(5, 'Zakat Fitrah', 90000, '2026-12-08 07:31:52', 'disetujui', 1, 'Dibayar dari saldo dompet', NULL, '2026-12-08 14:31:52'),
(6, 'Zakat Fitrah', 10000, '2026-12-08 08:58:41', 'disetujui', 1, 'Dibayar dari saldo dompet', NULL, '2026-12-08 15:58:41'),
(7, 'Zakat Fitrah', 3750000, '2026-12-08 09:20:17', 'disetujui', 1, NULL, 1, '2026-12-08 16:20:17'),
(8, 'Zakat Fitrah', 1875000, '2026-12-08 12:06:26', 'disetujui', 1, NULL, 1, '2026-12-08 19:06:26'),
(9, 'Zakat Fitrah', 37500000, '2026-12-08 13:44:49', 'disetujui', 1, NULL, 1, '2026-12-08 20:44:49'),
(10, 'Zakat Fitrah', 100000, '2026-12-09 00:20:24', 'ditolak', 11, 'HMI', 1, '2026-12-09 07:56:22');

-- --------------------------------------------------------

--
-- Table structure for table `skor_game`
--

CREATE TABLE `skor_game` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `benar` tinyint(4) NOT NULL,
  `total` tinyint(4) NOT NULL,
  `skor` int(11) NOT NULL,
  `waktu` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `salt` char(32) NOT NULL,
  `password_hash` char(64) NOT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  `dibuat` timestamp NULL DEFAULT current_timestamp(),
  `wajib_ganti` tinyint(4) NOT NULL DEFAULT 0,
  `email` varchar(120) DEFAULT NULL,
  `no_wa` varchar(20) DEFAULT NULL,
  `email_verified` tinyint(4) NOT NULL DEFAULT 1,
  `kode_hash` char(64) DEFAULT NULL,
  `kode_kadaluarsa` datetime DEFAULT NULL,
  `kode_coba` tinyint(4) NOT NULL DEFAULT 0,
  `kode_dikirim` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `salt`, `password_hash`, `role`, `dibuat`, `wajib_ganti`, `email`, `no_wa`, `email_verified`, `kode_hash`, `kode_kadaluarsa`, `kode_coba`, `kode_dikirim`) VALUES
(1, 'admin', '60d3867d5fc6ddd4c4a520ed8ec9292f', '9e1a74cac9081d6e4209a6940bcf4e43af9beda9c0316399f8a3a8fd377214bf', 'admin', '2026-12-08 01:23:07', 0, 'karenagusw@gmail.com', '6281241126266', 1, NULL, NULL, 0, NULL),
(2, 'aliyatur', '9c86f144f2ac873a970e291b9a631771', 'f348b146b971ff5b8e52ba861eb980c281e43647577c3ad4a5098b8340530f57', 'user', '2026-12-08 02:13:40', 0, NULL, NULL, 1, NULL, NULL, 0, NULL),
(7, 'AulaMuafiyah', '4edfad00ede18040b25d38edea23e5f0', '24dc42c66aaba429686479e6f3e4d5fed2db8a5a5a71a4959f83faa7d6c64e67', 'user', '2026-12-08 11:05:52', 0, 'karenaguswelas26@gmail.com', NULL, 1, NULL, NULL, 0, '2026-12-08 18:05:52'),
(8, 'NurliaSari', 'a599c6861293c2e91cc25d6dd169a999', 'e2b7a640d05a974bc8f3eb2d479c42f5d89d2d5ae23f14a193549528b5cac9bc', 'user', '2026-12-08 12:02:50', 0, 'karenagus111@gmail.com', NULL, 1, NULL, NULL, 0, '2026-12-08 19:02:50'),
(9, 'Karen', '4733a83288addfeccf904af545eb6b07', 'b1e96edcb86c79a235e41330b4eb6cbdbc0d7161af01f3ff10af6f2f83df0287', 'user', '2026-12-08 13:33:17', 0, 'yamilmaruk@gmail.com', NULL, 1, NULL, NULL, 0, '2026-12-08 20:33:17'),
(10, 'Elongasi', '41e832040fab405cc04918cdf963f188', 'f3795b03f11dd85fd9030e490b496f58306b3655b7e7569fcb519d93e80e2025', 'user', '2026-12-08 15:27:05', 0, 'karenarchivesmail@gmail.com', NULL, 1, NULL, NULL, 0, '2026-12-08 22:27:05'),
(11, 'Fawwaz', '86370a0671ffb811200a975c93d8cacc', '6779011d13137b6fe0d918e8842b6ba58fda4aa1028babff6700b68ac9c7b1c9', 'user', '2026-12-09 00:13:28', 0, 'paralox1230@gmail.com', NULL, 1, NULL, NULL, 0, '2026-12-09 07:13:28'),
(12, 'Irfan', 'dafa6666ddaa9ea9909acb8013350c07', '2cccfa3bf9578c6acfba02293fdaad4c47d146b5d517a517245ce819b764e219', 'user', '2026-12-09 00:23:20', 0, 'irfnnsyh1601@gmail.com', NULL, 1, NULL, NULL, 0, '2026-12-09 07:23:20'),
(13, 'Febi', '2989e78b976d3455dcf6ab414186c470', '69e89b05006ef376ed6b5b509cffd3d114da414c8c3e8f2e1ae7fdaf29892052', 'user', '2026-12-09 00:47:13', 0, 'febianr854@gmail.com', NULL, 1, NULL, NULL, 0, '2026-12-09 07:47:13');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `chat_nilai`
--
ALTER TABLE `chat_nilai`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_chat_nilai` (`nilai`,`waktu`);

--
-- Indexes for table `harga_beras`
--
ALTER TABLE `harga_beras`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `harga_beras_coba`
--
ALTER TABLE `harga_beras_coba`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `harga_emas`
--
ALTER TABLE `harga_emas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `harga_emas_coba`
--
ALTER TABLE `harga_emas_coba`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `harga_kripto`
--
ALTER TABLE `harga_kripto`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_harga_kripto` (`kode`,`id`);

--
-- Indexes for table `harga_kripto_coba`
--
ALTER TABLE `harga_kripto_coba`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_notifikasi`
--
ALTER TABLE `log_notifikasi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mustahik`
--
ALTER TABLE `mustahik`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mutasi_dompet`
--
ALTER TABLE `mutasi_dompet`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pengaturan_notif`
--
ALTER TABLE `pengaturan_notif`
  ADD PRIMARY KEY (`kunci`);

--
-- Indexes for table `pengingat_zakat`
--
ALTER TABLE `pengingat_zakat`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `penyaluran`
--
ALTER TABLE `penyaluran`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `percobaan_auth`
--
ALTER TABLE `percobaan_auth`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_percobaan` (`aksi`,`kunci`,`waktu`);

--
-- Indexes for table `riwayat_zakat`
--
ALTER TABLE `riwayat_zakat`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `skor_game`
--
ALTER TABLE `skor_game`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `uq_users_email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `chat_nilai`
--
ALTER TABLE `chat_nilai`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `harga_beras`
--
ALTER TABLE `harga_beras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `harga_emas`
--
ALTER TABLE `harga_emas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `harga_kripto`
--
ALTER TABLE `harga_kripto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `log_notifikasi`
--
ALTER TABLE `log_notifikasi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `mustahik`
--
ALTER TABLE `mustahik`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `mutasi_dompet`
--
ALTER TABLE `mutasi_dompet`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `pengingat_zakat`
--
ALTER TABLE `pengingat_zakat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `penyaluran`
--
ALTER TABLE `penyaluran`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `percobaan_auth`
--
ALTER TABLE `percobaan_auth`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT for table `riwayat_zakat`
--
ALTER TABLE `riwayat_zakat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `skor_game`
--
ALTER TABLE `skor_game`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
--
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8mb3 COLLATE utf8mb3_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Table structure for table `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Table structure for table `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Table structure for table `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Settings related to Designer';

-- --------------------------------------------------------

--
-- Table structure for table `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Saved export templates';

-- --------------------------------------------------------

--
-- Table structure for table `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Table structure for table `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Table structure for table `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Recently accessed tables';

--
-- Dumping data for table `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('root', '[{\"db\":\"db_daspro\",\"table\":\"pengaturan_notif\"},{\"db\":\"db_daspro\",\"table\":\"mustahik\"},{\"db\":\"db_daspro\",\"table\":\"riwayat_zakat\"},{\"db\":\"db_daspro\",\"table\":\"harga_emas\"},{\"db\":\"db_daspro\",\"table\":\"log_notifikasi\"},{\"db\":\"db_daspro\",\"table\":\"harga_emas_coba\"},{\"db\":\"db_daspro\",\"table\":\"pengingat_zakat\"},{\"db\":\"db_daspro\",\"table\":\"penyaluran\"},{\"db\":\"db_daspro\",\"table\":\"users\"},{\"db\":\"zakat_db\",\"table\":\"riwayat\"}]');

-- --------------------------------------------------------

--
-- Table structure for table `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Table structure for table `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Table structure for table `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Dumping data for table `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2026-12-09 09:05:47', '{\"Console\\/Mode\":\"collapse\"}');

-- --------------------------------------------------------

--
-- Table structure for table `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Table structure for table `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='Users and their assignments to user groups';

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indexes for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indexes for table `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indexes for table `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indexes for table `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indexes for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indexes for table `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indexes for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indexes for table `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indexes for table `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indexes for table `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indexes for table `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indexes for table `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indexes for table `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
--
-- Database: `zakat_db`
--
CREATE DATABASE IF NOT EXISTS `zakat_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `zakat_db`;

-- --------------------------------------------------------

--
-- Table structure for table `mustahik`
--

CREATE TABLE `mustahik` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `asnaf` int(11) DEFAULT NULL,
  `penghasilan` bigint(20) DEFAULT NULL,
  `tanggungan` int(11) DEFAULT NULL,
  `darurat` int(11) DEFAULT NULL,
  `skor` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `riwayat`
--

CREATE TABLE `riwayat` (
  `id` int(11) NOT NULL,
  `jenis` varchar(50) DEFAULT NULL,
  `jumlah` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `mustahik`
--
ALTER TABLE `mustahik`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `riwayat`
--
ALTER TABLE `riwayat`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `mustahik`
--
ALTER TABLE `mustahik`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `riwayat`
--
ALTER TABLE `riwayat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
