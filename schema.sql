-- ============================================================
--  SKEMA DATABASE: db_daspro
--  Sistem Zakat, Prioritas Mustahik & Pengingat (WA / Email)
--  Bisa diimpor lewat phpMyAdmin, atau otomatis dibuat oleh index.php / main.cpp
-- ============================================================

CREATE DATABASE IF NOT EXISTS `db_daspro`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `db_daspro`;

CREATE TABLE IF NOT EXISTS `mustahik` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `nama` VARCHAR(100) NOT NULL,
  `asnaf` TINYINT NOT NULL,
  `penghasilan` BIGINT NOT NULL,
  `tanggungan` INT NOT NULL,
  `darurat` TINYINT NOT NULL,
  `skor` INT NOT NULL,
  `dibuat` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS `users` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `username` VARCHAR(50) NOT NULL UNIQUE,
  `salt` CHAR(32) NOT NULL,
  `password_hash` CHAR(64) NOT NULL,
  `role` ENUM('admin','user') NOT NULL DEFAULT 'user',
  `wajib_ganti` TINYINT NOT NULL DEFAULT 0,
  `email` VARCHAR(120) NULL,
  `no_wa` VARCHAR(20) NULL,
  `dibuat` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS `riwayat_zakat` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `jenis` VARCHAR(50) NOT NULL,
  `jumlah` BIGINT NOT NULL,
  `status` ENUM('menunggu','disetujui','ditolak') NOT NULL DEFAULT 'disetujui',
  `user_id` INT NULL,
  `alasan` VARCHAR(255) NULL,
  `diproses_oleh` INT NULL,
  `diproses_waktu` DATETIME NULL,
  `waktu` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS `penyaluran` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `jumlah` BIGINT NOT NULL,
  `waktu` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS `pengingat_zakat` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `user_id` INT NOT NULL,
  `jenis` VARCHAR(50) NOT NULL,
  `nominal` BIGINT NOT NULL DEFAULT 0,
  `frekuensi` ENUM('sekali','bulanan','tahunan') NOT NULL DEFAULT 'bulanan',
  `kanal` ENUM('wa','email','keduanya') NOT NULL DEFAULT 'keduanya',
  `tanggal_berikutnya` DATE NOT NULL,
  `catatan` VARCHAR(200) NULL,
  `terakhir_dikirim` DATETIME NULL,
  `aktif` TINYINT(1) NOT NULL DEFAULT 1,
  `dibuat` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS `log_notifikasi` (
  `id` INT AUTO_INCREMENT PRIMARY KEY,
  `pengingat_id` INT NOT NULL,
  `user_id` INT NOT NULL,
  `kanal` ENUM('wa','email') NOT NULL,
  `tujuan` VARCHAR(120) NOT NULL,
  `status` ENUM('terkirim','gagal') NOT NULL,
  `pesan_error` TEXT NULL,
  `waktu` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
