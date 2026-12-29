<p align="center">
  <img src="logo-emblem.png" alt="Logo ZakatinSGD" width="120">
</p>

<h1 align="center">ZakatinSGD Website</h1>

<p align="center">
  <img src="https://img.shields.io/badge/PHP-8.0%2B-777BB4?style=for-the-badge&logo=php&logoColor=white" alt="PHP">
  <img src="https://img.shields.io/badge/MySQL-MariaDB-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL">
  <img src="https://img.shields.io/badge/XAMPP-Apache-FB7A24?style=for-the-badge&logo=xampp&logoColor=white" alt="XAMPP">
</p>

<p align="center">
  <img src="zakat-islamic-bg.webp" alt="Latar bernuansa Islami ZakatinSGD" width="100%">
</p>

Sistem manajemen zakat berbasis web yang dibangun dengan PHP dan MySQL, sebagai pendamping aplikasi konsol C++ ZakatinSGD. Keduanya memakai database yang sama. Proyek ini dibuat untuk mata kuliah Dasar Pemrograman.

## Daftar Isi

- [Tampilan](#tampilan)
- [Fitur](#fitur)
- [Teknologi](#teknologi)
- [Struktur Proyek](#struktur-proyek)
- [Instalasi](#instalasi)
- [Database](#database)
- [Notifikasi WhatsApp dan Email](#notifikasi-whatsapp-dan-email)
- [Pemecahan Masalah](#pemecahan-masalah)
- [Keamanan](#keamanan)
- [Pengembang](#pengembang)

## Tampilan

<div align="center">

### Halaman Login
<img src="screenshot-login.png" alt="Halaman login Zakat Manager" width="92%">

### Dashboard
<img src="screenshot-dashboard.png" alt="Dashboard Zakat Manager" width="92%">

</div>

---

## Fitur

**Perhitungan zakat**
- Zakat Penghasilan, Maal, Emas, Perdagangan, Pertanian, Fitrah, dan Kripto.
- Harga acuan emas dan beras untuk membantu perhitungan.
- Estimasi Zakat Kripto untuk BTC, ETH, USDT, BNB, SOL, dan XRP dengan harga dari CoinGecko.

> Perhitungan Zakat Kripto hanya estimasi dengan analogi zakat maal, bukan fatwa. Aplikasi tidak menerima, menyimpan, atau memproses aset kripto.

**Pengelolaan**
- Akun dengan peran `admin` dan `user`.
- Riwayat zakat berstatus menunggu, disetujui, atau ditolak.
- Data mustahik berdasarkan 8 asnaf, dengan skor prioritas dari penghasilan, tanggungan, dan kondisi darurat.
- Pencatatan penyaluran zakat.

**Kuitansi**
- Verifikasi kuitansi secara online.
- Pembuat QR Code mandiri (`qr_helper.php`) tanpa library, hasilnya sama dengan versi C++.

**Pengingat zakat**
- Jadwal sekali, bulanan, atau tahunan (tahunan memakai 354 hari, mendekati tahun Hijriah).
- Pengiriman lewat WhatsApp, email, atau keduanya, lengkap dengan log pengiriman.

---

## Teknologi

| Bagian | Teknologi |
|---|---|
| Backend | PHP 8.0 atau lebih baru, PDO |
| Database | MySQL atau MariaDB |
| Server lokal | XAMPP (Apache) |
| WhatsApp | Gateway Fonnte |
| Email | SMTP (contoh: Gmail) |
| Harga kripto | API publik CoinGecko |
| Penjadwalan | Batch file dan Windows Task Scheduler |

---

## Struktur Proyek

```
ZakatinSGD-Website/
├── index.php                 # Titik masuk, memuat app/ dan views/
├── app/
│   ├── config.php
│   ├── fungsi/               # database, akun, harga, kuitansi, pembayaran, AI
│   └── rute/                 # api, cli, pwa, kuitansi, verifikasi
├── views/                    # halaman, css, js, chatbot
├── notif_helper.php          # Kirim WhatsApp dan email
├── qr_helper.php             # Pembuat QR Code
├── schema.sql                # Skema database dasar
├── jalankan_pengingat.bat    # Menjalankan pengingat otomatis
└── htaccess-cache.txt        # Aturan cache Apache (opsional)
```

---

## Instalasi

> **Catatan:** folder `app/`, folder `views/`, dan `kirim_pengingat.php` belum ada di repositori. Aplikasi belum bisa dijalankan dari hasil clone sampai file tersebut ditambahkan.

1. Pasang [XAMPP](https://www.apachefriends.org/) dengan PHP 8.0 atau lebih baru.
2. Clone repositori ke folder `htdocs`:
   ```bash
   cd C:\xampp\htdocs
   git clone https://github.com/karenarchives/ZakatinSGD-Website.git zakat
   ```
3. Pastikan ekstensi `pdo_mysql`, `curl`, dan `openssl` aktif di `php.ini`.
4. Jalankan **Apache** dan **MySQL** dari XAMPP Control Panel.
5. Impor `schema.sql` lewat phpMyAdmin (`http://localhost/phpmyadmin`).
6. Sesuaikan koneksi database di `app/config.php`.
7. Buka `http://localhost/zakat`.

### Cache aset (opsional)

Salin isi `htaccess-cache.txt` ke bagian bawah `.htaccess` di folder web. Jika gambar diganti, gunakan nama file baru.

---

## Database

Nama database: `db_daspro`

| Tabel | Isi |
|---|---|
| `users` | Akun, peran, email, dan nomor WhatsApp |
| `mustahik` | Data penerima zakat dan skor prioritas |
| `riwayat_zakat` | Transaksi zakat dan status persetujuan |
| `penyaluran` | Dana yang sudah disalurkan |
| `pengingat_zakat` | Jadwal pengingat |
| `log_notifikasi` | Hasil pengiriman notifikasi |

Tabel tambahan seperti `pengaturan_notif` dan `harga_kripto` tidak ada di `schema.sql`. Tabel tersebut dibuat oleh aplikasi.

---

## Notifikasi WhatsApp dan Email

Pengaturan diisi oleh admin lewat menu **Pengingat > Pengaturan Pengiriman**.

- **WhatsApp:** daftar di [Fonnte](https://fonnte.com), hubungkan nomor pengirim, lalu masukkan token.
- **Email:** aktifkan Verifikasi 2 Langkah di akun Google, buat Sandi Aplikasi, lalu masukkan ke pengaturan SMTP (`smtp.gmail.com`, port 587).

Jangan menulis token atau sandi langsung di kode yang diunggah ke GitHub.

### Pengingat otomatis

1. Sesuaikan path di `jalankan_pengingat.bat` jika lokasi XAMPP atau folder proyek berbeda.
2. Buka Windows Task Scheduler, lalu buat tugas harian yang menjalankan file tersebut.
3. Hasil pengiriman tercatat di `pengingat.log`.

Batch file ini memanggil `kirim_pengingat.php`.

---

## Pemecahan Masalah

| Masalah | Solusi |
|---|---|
| `Failed opening required ... app/config.php` | Pastikan folder `app/` dan `views/` ada |
| `Ekstensi php_curl belum aktif` | Aktifkan `extension=curl` di `php.ini`, lalu restart Apache |
| Email gagal terkirim | Periksa Sandi Aplikasi dan port SMTP |
| WhatsApp gagal terkirim | Periksa token dan status perangkat di Fonnte |
| Harga kripto tidak muncul | Periksa koneksi internet, atau isi nilai aset secara manual |

---

## Keamanan

- Simpan token dan sandi di luar repositori, lalu daftarkan file tersebut di `.gitignore`.
- Jangan mengunggah dump database yang berisi data pengguna.

---

## Pengembang

**Karen Agus Welas** ([@karenarchives](https://github.com/karenarchives))
