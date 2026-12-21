<?php
define('APP_ROOT', __DIR__);

require APP_ROOT . '/app/config.php';
require APP_ROOT . '/app/fungsi/kuitansi.php';
require APP_ROOT . '/app/fungsi/database.php';
require APP_ROOT . '/app/fungsi/umum.php';
require APP_ROOT . '/app/fungsi/harga.php';
require APP_ROOT . '/app/fungsi/ai.php';
require APP_ROOT . '/app/fungsi/pembayaran.php';
require APP_ROOT . '/app/fungsi/akun.php';
require APP_ROOT . '/app/rute/cli.php';
require APP_ROOT . '/app/rute/pwa.php';
require APP_ROOT . '/app/rute/verifikasi.php';
require APP_ROOT . '/app/rute/kuitansi.php';
require APP_ROOT . '/app/rute/api.php';

require APP_ROOT . '/views/halaman/kepala.php';
require APP_ROOT . '/views/css/utama.php';
require APP_ROOT . '/views/css/tema.php';
require APP_ROOT . '/views/css/tambahan.php';
require APP_ROOT . '/views/halaman/isi.php';
require APP_ROOT . '/views/chatbot/tampilan.php';
require APP_ROOT . '/views/halaman/login.php';
require APP_ROOT . '/views/js/dasar.php';
require APP_ROOT . '/views/js/offline-api.php';
require APP_ROOT . '/views/js/kalkulator.php';
require APP_ROOT . '/views/js/dashboard-hitung.php';
require APP_ROOT . '/views/js/pengingat-haul-peta.php';
require APP_ROOT . '/views/js/data.php';
require APP_ROOT . '/views/js/akun-bayar.php';
require APP_ROOT . '/views/js/dompet-game-qris.php';
require APP_ROOT . '/views/chatbot/chatbot.js.php';
require APP_ROOT . '/views/js/ulasan-menu.php';
require APP_ROOT . '/views/js/masuk.php';
