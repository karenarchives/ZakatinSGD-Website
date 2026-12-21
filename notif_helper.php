<?php
// ============================================================
//  KONFIGURASI & HELPER NOTIFIKASI (WA + EMAIL SMTP)
//  Taruh di: C:\xampp\htdocs\zakat\notif_helper.php
// ============================================================

// CATATAN: nilai di bawah hanyalah cadangan. Jika admin mengisi pengaturan lewat web,
// nilai dari database (tabel pengaturan_notif) yang dipakai.

// ---- 1. Konfigurasi WhatsApp Gateway (contoh: Fonnte) ----
// Daftar di fonnte.com (atau wablas/waha), scan QR WA pengirim, lalu tempel token di sini.
const WA_API_URL   = 'https://api.fonnte.com/send';
const WA_API_TOKEN = 'TopJ9H2DaEabk3A6TjfN'; // opsional: bisa diisi di sini ATAU lewat menu Pengingat > Pengaturan Pengiriman (admin)

// ---- 2. Konfigurasi Email SMTP (contoh: Gmail App Password) ----
// Di Akun Google -> Keamanan -> Verifikasi 2 Langkah -> Sandi Aplikasi (16 karakter tanpa spasi).
const SMTP_HOST      = 'smtp.gmail.com';
const SMTP_PORT      = 587; // 587 (STARTTLS) atau 465 (SSL)
const SMTP_USER      = 'karenagusw@gmail.com';  // <-- ISI EMAIL GMAIL ANDA (mis. zakat@gmail.com)
const SMTP_PASS      = '';  // <-- ISI APP PASSWORD 16 DIGIT
const SMTP_FROM_NAME = 'Sistem Zakat UIN SGD';

// Konfigurasi aktif: nilai dari database (diatur admin di web) menimpa konstanta di atas.
function notifCfg(?PDO $pdo = null): array {
    static $cfg = null;
    if ($cfg === null || $pdo !== null) {
        $cfg = [
            'wa_url' => WA_API_URL, 'wa_token' => WA_API_TOKEN,
            'smtp_host' => SMTP_HOST, 'smtp_port' => SMTP_PORT,
            'smtp_user' => SMTP_USER, 'smtp_pass' => SMTP_PASS,
            'smtp_from_name' => SMTP_FROM_NAME,
        ];
        if ($pdo !== null) {
            try {
                foreach ($pdo->query('SELECT kunci, nilai FROM pengaturan_notif') as $r) {
                    $v = trim((string)$r['nilai']);
                    if ($v === '' || !array_key_exists($r['kunci'], $cfg)) continue;
                    $cfg[$r['kunci']] = ($r['kunci'] === 'smtp_port') ? (int)$v : $v;
                }
            } catch (Throwable $e) { /* tabel belum ada: pakai nilai cadangan dari file */ }
        }
    }
    return $cfg;
}

function normalisasiNomorWa(string $no): string {
    $d = preg_replace('/[^0-9]/', '', $no);
    if ($d === '') return '';
    if (str_starts_with($d, '0')) $d = '62' . substr($d, 1);
    elseif (str_starts_with($d, '8')) $d = '62' . $d;
    return (strlen($d) >= 9 && strlen($d) <= 15) ? $d : '';
}

function kirimWA(string $nomor, string $pesan): array {
    $c = notifCfg();
    if ($c['wa_token'] === '') {
        return ['ok' => false, 'error' => 'Token WA belum diisi (menu Pengingat > Pengaturan Pengiriman)'];
    }
    if (!function_exists('curl_init')) {
        return ['ok' => false, 'error' => 'Ekstensi php_curl belum aktif di php.ini'];
    }
    $target = normalisasiNomorWa($nomor);
    if ($target === '') {
        return ['ok' => false, 'error' => 'Nomor WhatsApp tidak valid'];
    }

    $ch = curl_init($c['wa_url']);
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_POST           => true,
        CURLOPT_HTTPHEADER     => ['Authorization: ' . $c['wa_token']],
        CURLOPT_POSTFIELDS     => ['target' => $target, 'message' => $pesan],
        CURLOPT_TIMEOUT        => 15,
    ]);
    $raw  = curl_exec($ch);
    $err  = curl_error($ch);
    $code = (int)curl_getinfo($ch, CURLINFO_HTTP_CODE);
    curl_close($ch);

    if ($raw === false) {
        return ['ok' => false, 'error' => 'cURL error: ' . $err];
    }
    $j = json_decode($raw, true);
    if ($code >= 400 || (is_array($j) && array_key_exists('status', $j) && !$j['status'])) {
        $reason = is_array($j) ? ($j['reason'] ?? $j['message'] ?? $raw) : $raw;
        return ['ok' => false, 'error' => 'Gateway WA: ' . $reason];
    }
    return ['ok' => true, 'error' => ''];
}

function kirimEmail(string $tujuan, string $subjek, string $isiHtml): array {
    $c = notifCfg();
    if ($c['smtp_user'] === '' || $c['smtp_pass'] === '') {
        return ['ok' => false, 'error' => 'Email pengirim / App Password belum diisi (menu Pengingat > Pengaturan Pengiriman)'];
    }
    if (!filter_var($tujuan, FILTER_VALIDATE_EMAIL)) {
        return ['ok' => false, 'error' => 'Alamat email tidak valid'];
    }

    $proto = ($c['smtp_port'] === 465) ? 'ssl://' : 'tcp://';
    $fp = @stream_socket_client($proto . $c['smtp_host'] . ':' . $c['smtp_port'], $errno, $errstr, 15);
    if (!$fp) {
        return ['ok' => false, 'error' => "Koneksi SMTP gagal: $errstr ($errno)"];
    }
    stream_set_timeout($fp, 15);

    $baca = static function () use ($fp): string {
        $out = '';
        while (($line = fgets($fp, 1024)) !== false) {
            $out .= $line;
            if (strlen($line) < 4 || $line[3] === ' ') break;
        }
        return $out;
    };
    $perintah = static function (string $cmd, array $okCodes) use ($fp, $baca): array {
        if ($cmd !== '') fwrite($fp, $cmd . "\r\n");
        $resp = $baca();
        $code = (int)substr($resp, 0, 3);
        if (!in_array($code, $okCodes, true)) {
            return [false, trim($resp) ?: 'Tidak ada respons dari server SMTP'];
        }
        return [true, $resp];
    };

    [$ok, $msg] = $perintah('', [220]);
    if (!$ok) { fclose($fp); return ['ok' => false, 'error' => $msg]; }

    [$ok, $msg] = $perintah('EHLO localhost', [250]);
    if (!$ok) { fclose($fp); return ['ok' => false, 'error' => $msg]; }

    if ($c['smtp_port'] === 587) {
        [$ok, $msg] = $perintah('STARTTLS', [220]);
        if (!$ok) { fclose($fp); return ['ok' => false, 'error' => $msg]; }
        if (!@stream_socket_enable_crypto($fp, true, STREAM_CRYPTO_METHOD_TLS_CLIENT)) {
            fclose($fp);
            return ['ok' => false, 'error' => 'Gagal mengaktifkan enkripsi TLS'];
        }
        [$ok, $msg] = $perintah('EHLO localhost', [250]);
        if (!$ok) { fclose($fp); return ['ok' => false, 'error' => $msg]; }
    }

    foreach ([
        ['AUTH LOGIN', [334]],
        [base64_encode($c['smtp_user']), [334]],
        [base64_encode($c['smtp_pass']), [235]],
        ['MAIL FROM:<' . $c['smtp_user'] . '>', [250]],
        ['RCPT TO:<' . $tujuan . '>', [250, 251]],
        ['DATA', [354]],
    ] as [$cmd, $codes]) {
        [$ok, $msg] = $perintah($cmd, $codes);
        if (!$ok) { fclose($fp); return ['ok' => false, 'error' => $msg]; }
    }

    $encSubj = '=?UTF-8?B?' . base64_encode($subjek) . '?=';
    $encFrom = '=?UTF-8?B?' . base64_encode($c['smtp_from_name']) . '?=';
    $headers = implode("\r\n", [
        'Date: ' . date('r'),
        "From: $encFrom <" . $c['smtp_user'] . '>',
        "To: <$tujuan>",
        "Subject: $encSubj",
        'MIME-Version: 1.0',
        'Content-Type: text/html; charset=UTF-8',
        'Content-Transfer-Encoding: base64',
    ]);
    $payload = $headers . "\r\n\r\n" . chunk_split(base64_encode($isiHtml)) . "\r\n.";

    [$ok, $msg] = $perintah($payload, [250]);
    $perintah('QUIT', [221, 250]);
    fclose($fp);

    return $ok ? ['ok' => true, 'error' => ''] : ['ok' => false, 'error' => $msg];
}

function tanggalPengingatBerikutnya(string $tglSaatIni, string $frekuensi): ?string {
    if ($frekuensi === 'sekali') return null;
    $hariIni = new DateTimeImmutable(date('Y-m-d'));
    $dt = DateTimeImmutable::createFromFormat('Y-m-d', $tglSaatIni) ?: $hariIni;
    $step = ($frekuensi === 'tahunan') ? '+354 days' : '+1 month'; // 354 hari ≈ 1 tahun hijriah
    do {
        $dt = $dt->modify($step);
    } while ($dt <= $hariIni);
    return $dt->format('Y-m-d');
}

function prosesKirimPengingat(PDO $pdo, array $row, bool $isTest = false): array {
    notifCfg($pdo);   // muat pengaturan terbaru dari database
    $nama    = $row['username'] ?? 'Muzakki';
    $jenis   = $row['jenis'];
    $nominal = (int)$row['nominal'];
    $tgl     = $row['tanggal_berikutnya'];
    $catatan = trim((string)($row['catatan'] ?? ''));

    $nomTxt = $nominal > 0 ? 'Rp ' . number_format($nominal, 0, ',', '.') : '(sesuai perhitungan saat bayar)';
    $tagTes = $isTest ? "[TES PENGINGAT]\n" : '';

    $pesanWa = "{$tagTes}*Pengingat {$jenis}*\n"
        . "Assalamu'alaikum {$nama},\n\n"
        . "Ini adalah pengingat untuk menunaikan *{$jenis}*.\n"
        . "• Jadwal : {$tgl}\n"
        . "• Estimasi : {$nomTxt}\n"
        . ($catatan !== '' ? "• Catatan : {$catatan}\n" : '')
        . "\nSilakan hitung & catat zakat Anda melalui Sistem Zakat UIN SGD.";

    $subjek = ($isTest ? '[Tes] ' : '') . "Pengingat {$jenis}";
    $htmlEmail = '<div style="font-family:Arial,sans-serif;max-width:560px;margin:auto;padding:20px;border:1px solid #e2e8f0;border-radius:12px">'
        . '<h2 style="color:#0d68a3;margin-top:0">Pengingat ' . htmlspecialchars($jenis) . '</h2>'
        . '<p>Assalamu\'alaikum <b>' . htmlspecialchars($nama) . '</b>,</p>'
        . '<p>Berikut pengingat jadwal pembayaran zakat Anda:</p>'
        . '<table style="width:100%;border-collapse:collapse;margin:14px 0">'
        . '<tr><td style="padding:6px 0;color:#64748b">Jenis Zakat</td><td style="padding:6px 0;font-weight:bold">' . htmlspecialchars($jenis) . '</td></tr>'
        . '<tr><td style="padding:6px 0;color:#64748b">Jadwal</td><td style="padding:6px 0;font-weight:bold">' . htmlspecialchars($tgl) . '</td></tr>'
        . '<tr><td style="padding:6px 0;color:#64748b">Estimasi Nominal</td><td style="padding:6px 0;font-weight:bold">' . htmlspecialchars($nomTxt) . '</td></tr>'
        . ($catatan !== '' ? '<tr><td style="padding:6px 0;color:#64748b">Catatan</td><td style="padding:6px 0">' . htmlspecialchars($catatan) . '</td></tr>' : '')
        . '</table>'
        . '<p style="color:#64748b;font-size:13px">Pesan ini dikirim otomatis oleh Sistem Zakat &amp; Prioritas Mustahik.</p>'
        . '</div>';

    $kanal = $row['kanal'];
    $hasil = [];
    $adaSukses = false;

    $catatLog = $pdo->prepare(
        'INSERT INTO log_notifikasi (pengingat_id, user_id, kanal, tujuan, status, pesan_error) VALUES (?,?,?,?,?,?)'
    );

    if ($kanal === 'wa' || $kanal === 'keduanya') {
        $no = trim((string)($row['no_wa'] ?? ''));
        $res = ($no === '') ? ['ok' => false, 'error' => 'Nomor WA belum diisi'] : kirimWA($no, $pesanWa);
        $catatLog->execute([$row['id'], $row['user_id'], 'wa', $no ?: '-', $res['ok'] ? 'terkirim' : 'gagal', $res['error']]);
        $hasil['wa'] = $res;
        if ($res['ok']) $adaSukses = true;
    }

    if ($kanal === 'email' || $kanal === 'keduanya') {
        $em = trim((string)($row['email'] ?? ''));
        $res = ($em === '') ? ['ok' => false, 'error' => 'Email belum diisi'] : kirimEmail($em, $subjek, $htmlEmail);
        $catatLog->execute([$row['id'], $row['user_id'], 'email', $em ?: '-', $res['ok'] ? 'terkirim' : 'gagal', $res['error']]);
        $hasil['email'] = $res;
        if ($res['ok']) $adaSukses = true;
    }

    if (!$isTest && $adaSukses) {
        $next = tanggalPengingatBerikutnya($tgl, $row['frekuensi']);
        if ($next === null) {
            $pdo->prepare('UPDATE pengingat_zakat SET aktif = 0, terakhir_dikirim = NOW() WHERE id = ?')
                ->execute([$row['id']]);
        } else {
            $pdo->prepare('UPDATE pengingat_zakat SET tanggal_berikutnya = ?, terakhir_dikirim = NOW() WHERE id = ?')
                ->execute([$next, $row['id']]);
        }
    }

    return ['ok' => $adaSukses, 'detail' => $hasil];
}
