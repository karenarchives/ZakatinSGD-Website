<?php
// ============================================================
//  qr_helper.php  --  Pembuat QR Code mandiri (tanpa library)
//  Pasangan qrcode.hpp (C++): mode byte, koreksi galat level M, versi 1-10 (maks. 213 byte).
//  Hasilnya identik dengan versi C++.
//
//  Pemakaian:  $svg = qrSvg('https://contoh.id/?x=1');   // null bila teks terlalu panjang
// ============================================================

final class QrCode
{
    public int $version = 0;
    public int $size = 0;
    public int $mask = 0;
    private array $modules = [];
    private array $isFunc = [];

    public static function encodeText(string $text): ?QrCode
    {
        $n = strlen($text);
        for ($v = 1; $v <= 10; $v++) {
            $capBits = self::dataCodewords($v) * 8;
            $ccBits = $v <= 9 ? 8 : 16;
            if (4 + $ccBits + 8 * $n > $capBits) continue;

            $bb = [];
            self::appendBits($bb, 0x4, 4);
            self::appendBits($bb, $n, $ccBits);
            for ($i = 0; $i < $n; $i++) self::appendBits($bb, ord($text[$i]), 8);

            self::appendBits($bb, 0, min(4, $capBits - count($bb)));
            while (count($bb) % 8 !== 0) $bb[] = 0;
            for ($pad = 0xEC; count($bb) < $capBits; $pad ^= 0xEC ^ 0x11) self::appendBits($bb, $pad, 8);

            $data = array_fill(0, intdiv(count($bb), 8), 0);
            foreach ($bb as $i => $b) $data[$i >> 3] |= $b << (7 - ($i & 7));
            return new QrCode($v, $data);
        }
        return null;
    }

    public function get(int $x, int $y): bool
    {
        return $x >= 0 && $y >= 0 && $x < $this->size && $y < $this->size && $this->modules[$y][$x] !== 0;
    }

    public function toSvg(int $border = 4): string
    {
        $dim = $this->size + $border * 2;
        $d = '';
        for ($y = 0; $y < $this->size; $y++) {
            $x = 0;
            while ($x < $this->size) {
                if (!$this->get($x, $y)) { $x++; continue; }
                $run = 1;
                while ($x + $run < $this->size && $this->get($x + $run, $y)) $run++;
                $d .= 'M' . ($x + $border) . ',' . ($y + $border) . 'h' . $run . 'v1h-' . $run . 'z';
                $x += $run;
            }
        }
        return '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ' . $dim . ' ' . $dim .
               '" shape-rendering="crispEdges" role="img" aria-label="Kode QR verifikasi">' .
               '<rect width="100%" height="100%" fill="#ffffff"/><path d="' . $d . '" fill="#000000"/></svg>';
    }

    // ---------- tabel level M, versi 1..10 ----------
    private static function eccPerBlock(int $v): int { return [-1, 10, 16, 26, 18, 24, 16, 18, 22, 22, 26][$v]; }
    private static function numBlocks(int $v): int { return [-1, 1, 1, 1, 2, 2, 4, 4, 4, 5, 5][$v]; }
    private static function rawModules(int $v): int
    {
        $r = (16 * $v + 128) * $v + 64;
        if ($v >= 2) {
            $na = intdiv($v, 7) + 2;
            $r -= (25 * $na - 10) * $na - 55;
            if ($v >= 7) $r -= 36;
        }
        return $r;
    }
    private static function dataCodewords(int $v): int
    {
        return intdiv(self::rawModules($v), 8) - self::eccPerBlock($v) * self::numBlocks($v);
    }
    private static function appendBits(array &$bb, int $val, int $len): void
    {
        for ($i = $len - 1; $i >= 0; $i--) $bb[] = ($val >> $i) & 1;
    }
    private static function bit(int $x, int $i): bool { return (($x >> $i) & 1) !== 0; }

    // ---------- Reed-Solomon (GF(256), polinomial 0x11D) ----------
    private static function rsMul(int $x, int $y): int
    {
        $z = 0;
        for ($i = 7; $i >= 0; $i--) {
            $z = ($z << 1) ^ (($z >> 7) * 0x11D);
            $z ^= (($y >> $i) & 1) * $x;
        }
        return $z;
    }
    private static function rsDivisor(int $degree): array
    {
        $res = array_fill(0, $degree, 0);
        $res[$degree - 1] = 1;
        $root = 1;
        for ($i = 0; $i < $degree; $i++) {
            for ($j = 0; $j < $degree; $j++) {
                $res[$j] = self::rsMul($res[$j], $root);
                if ($j + 1 < $degree) $res[$j] ^= $res[$j + 1];
            }
            $root = self::rsMul($root, 0x02);
        }
        return $res;
    }
    private static function rsRemainder(array $data, array $divisor): array
    {
        $res = array_fill(0, count($divisor), 0);
        foreach ($data as $b) {
            $factor = $b ^ $res[0];
            array_shift($res);
            $res[] = 0;
            foreach ($divisor as $i => $dv) $res[$i] ^= self::rsMul($dv, $factor);
        }
        return $res;
    }

    // ---------- konstruksi ----------
    private function __construct(int $ver, array $dataCw)
    {
        $this->version = $ver;
        $this->size = $ver * 4 + 17;
        $this->modules = array_fill(0, $this->size, array_fill(0, $this->size, 0));
        $this->isFunc = array_fill(0, $this->size, array_fill(0, $this->size, 0));
        $this->drawFunctionPatterns();
        $this->drawCodewords($this->addEccAndInterleave($dataCw));

        $best = 0;
        $minPenalty = PHP_INT_MAX;
        for ($m = 0; $m < 8; $m++) {
            $this->applyMask($m);
            $this->drawFormatBits($m);
            $p = $this->penaltyScore();
            if ($p < $minPenalty) { $best = $m; $minPenalty = $p; }
            $this->applyMask($m);
        }
        $this->mask = $best;
        $this->applyMask($best);
        $this->drawFormatBits($best);
        $this->isFunc = [];
    }

    private function setFunc(int $x, int $y, bool $dark): void
    {
        $this->modules[$y][$x] = $dark ? 1 : 0;
        $this->isFunc[$y][$x] = 1;
    }

    private function drawFinder(int $cx, int $cy): void
    {
        for ($dy = -4; $dy <= 4; $dy++)
            for ($dx = -4; $dx <= 4; $dx++) {
                $dist = max(abs($dx), abs($dy));
                $xx = $cx + $dx; $yy = $cy + $dy;
                if ($xx >= 0 && $xx < $this->size && $yy >= 0 && $yy < $this->size) $this->setFunc($xx, $yy, $dist !== 2 && $dist !== 4);
            }
    }
    private function drawAlignment(int $cx, int $cy): void
    {
        for ($dy = -2; $dy <= 2; $dy++)
            for ($dx = -2; $dx <= 2; $dx++)
                $this->setFunc($cx + $dx, $cy + $dy, max(abs($dx), abs($dy)) !== 1);
    }
    private function alignmentPositions(): array
    {
        if ($this->version === 1) return [];
        $na = intdiv($this->version, 7) + 2;
        $step = intdiv(($this->version * 4 + $na * 2 + 1) + ($na * 2 - 2) - 1, $na * 2 - 2) * 2;
        $res = [6];
        $tail = [];
        for ($pos = $this->size - 7; count($tail) + 1 < $na; $pos -= $step) $tail[] = $pos;
        for ($i = count($tail) - 1; $i >= 0; $i--) $res[] = $tail[$i];
        return $res;
    }

    private function drawFunctionPatterns(): void
    {
        for ($i = 0; $i < $this->size; $i++) { $this->setFunc(6, $i, $i % 2 === 0); $this->setFunc($i, 6, $i % 2 === 0); }
        $this->drawFinder(3, 3);
        $this->drawFinder($this->size - 4, 3);
        $this->drawFinder(3, $this->size - 4);
        $ap = $this->alignmentPositions();
        $na = count($ap);
        for ($i = 0; $i < $na; $i++)
            for ($j = 0; $j < $na; $j++)
                if (!(($i === 0 && $j === 0) || ($i === 0 && $j === $na - 1) || ($i === $na - 1 && $j === 0)))
                    $this->drawAlignment($ap[$i], $ap[$j]);
        $this->drawFormatBits(0);
        $this->drawVersion();
    }

    private function drawFormatBits(int $m): void
    {
        $data = (0 << 3) | $m;           // level M = 00
        $rem = $data;
        for ($i = 0; $i < 10; $i++) $rem = ($rem << 1) ^ (($rem >> 9) * 0x537);
        $bits = (($data << 10) | $rem) ^ 0x5412;
        $s = $this->size;
        for ($i = 0; $i <= 5; $i++) $this->setFunc(8, $i, self::bit($bits, $i));
        $this->setFunc(8, 7, self::bit($bits, 6));
        $this->setFunc(8, 8, self::bit($bits, 7));
        $this->setFunc(7, 8, self::bit($bits, 8));
        for ($i = 9; $i < 15; $i++) $this->setFunc(14 - $i, 8, self::bit($bits, $i));
        for ($i = 0; $i < 8; $i++) $this->setFunc($s - 1 - $i, 8, self::bit($bits, $i));
        for ($i = 8; $i < 15; $i++) $this->setFunc(8, $s - 15 + $i, self::bit($bits, $i));
        $this->setFunc(8, $s - 8, true);
    }

    private function drawVersion(): void
    {
        if ($this->version < 7) return;
        $rem = $this->version;
        for ($i = 0; $i < 12; $i++) $rem = ($rem << 1) ^ (($rem >> 11) * 0x1F25);
        $bits = ($this->version << 12) | $rem;
        for ($i = 0; $i < 18; $i++) {
            $color = self::bit($bits, $i);
            $a = $this->size - 11 + $i % 3;
            $b = intdiv($i, 3);
            $this->setFunc($a, $b, $color);
            $this->setFunc($b, $a, $color);
        }
    }

    private function addEccAndInterleave(array $data): array
    {
        $nb = self::numBlocks($this->version);
        $eccLen = self::eccPerBlock($this->version);
        $raw = intdiv(self::rawModules($this->version), 8);
        $numShort = $nb - $raw % $nb;
        $shortLen = intdiv($raw, $nb);
        $blocks = [];
        $div = self::rsDivisor($eccLen);
        for ($i = 0, $k = 0; $i < $nb; $i++) {
            $len = $shortLen - $eccLen + ($i < $numShort ? 0 : 1);
            $dat = array_slice($data, $k, $len);
            $k += $len;
            $ecc = self::rsRemainder($dat, $div);
            if ($i < $numShort) $dat[] = 0;
            $blocks[] = array_merge($dat, $ecc);
        }
        $result = [];
        $n0 = count($blocks[0]);
        for ($i = 0; $i < $n0; $i++)
            for ($j = 0; $j < $nb; $j++)
                if ($i !== $shortLen - $eccLen || $j >= $numShort) $result[] = $blocks[$j][$i];
        return $result;
    }

    private function drawCodewords(array $data): void
    {
        $i = 0;
        $total = count($data) * 8;
        for ($right = $this->size - 1; $right >= 1; $right -= 2) {
            if ($right === 6) $right = 5;
            for ($vert = 0; $vert < $this->size; $vert++) {
                for ($j = 0; $j < 2; $j++) {
                    $x = $right - $j;
                    $upward = (($right + 1) & 2) === 0;
                    $y = $upward ? $this->size - 1 - $vert : $vert;
                    if (!$this->isFunc[$y][$x] && $i < $total) {
                        $this->modules[$y][$x] = self::bit($data[$i >> 3], 7 - ($i & 7)) ? 1 : 0;
                        $i++;
                    }
                }
            }
        }
    }

    private function applyMask(int $m): void
    {
        for ($y = 0; $y < $this->size; $y++)
            for ($x = 0; $x < $this->size; $x++) {
                switch ($m) {
                    case 0: $inv = ($x + $y) % 2 === 0; break;
                    case 1: $inv = $y % 2 === 0; break;
                    case 2: $inv = $x % 3 === 0; break;
                    case 3: $inv = ($x + $y) % 3 === 0; break;
                    case 4: $inv = (intdiv($x, 3) + intdiv($y, 2)) % 2 === 0; break;
                    case 5: $inv = ($x * $y) % 2 + ($x * $y) % 3 === 0; break;
                    case 6: $inv = (($x * $y) % 2 + ($x * $y) % 3) % 2 === 0; break;
                    default: $inv = ((($x + $y) % 2) + ($x * $y) % 3) % 2 === 0; break;
                }
                if (!$this->isFunc[$y][$x] && $inv) $this->modules[$y][$x] ^= 1;
            }
    }

    // ---------- skor penalti (pemilihan mask terbaik) ----------
    private function historyAdd(int $run, array &$h): void
    {
        if ($h[0] === 0) $run += $this->size;
        for ($i = 6; $i >= 1; $i--) $h[$i] = $h[$i - 1];
        $h[0] = $run;
    }
    private function historyCount(array $h): int
    {
        $n = $h[1];
        $core = $n > 0 && $h[2] === $n && $h[3] === $n * 3 && $h[4] === $n && $h[5] === $n;
        return (($core && $h[0] >= $n * 4 && $h[6] >= $n) ? 1 : 0) + (($core && $h[6] >= $n * 4 && $h[0] >= $n) ? 1 : 0);
    }
    private function historyTerminate(bool $color, int $run, array &$h): int
    {
        if ($color) { $this->historyAdd($run, $h); $run = 0; }
        $run += $this->size;
        $this->historyAdd($run, $h);
        return $this->historyCount($h);
    }

    private function penaltyScore(): int
    {
        $result = 0;
        $s = $this->size;
        for ($pass = 0; $pass < 2; $pass++) {
            for ($a = 0; $a < $s; $a++) {
                $runColor = false;
                $runLen = 0;
                $h = [0, 0, 0, 0, 0, 0, 0];
                for ($b = 0; $b < $s; $b++) {
                    $dark = ($pass === 0 ? $this->modules[$a][$b] : $this->modules[$b][$a]) !== 0;
                    if ($dark === $runColor) {
                        $runLen++;
                        if ($runLen === 5) $result += 3;
                        elseif ($runLen > 5) $result++;
                    } else {
                        $this->historyAdd($runLen, $h);
                        if (!$runColor) $result += $this->historyCount($h) * 40;
                        $runColor = $dark;
                        $runLen = 1;
                    }
                }
                $result += $this->historyTerminate($runColor, $runLen, $h) * 40;
            }
        }
        for ($y = 0; $y < $s - 1; $y++)
            for ($x = 0; $x < $s - 1; $x++) {
                $c = $this->modules[$y][$x];
                if ($c === $this->modules[$y][$x + 1] && $c === $this->modules[$y + 1][$x] && $c === $this->modules[$y + 1][$x + 1]) $result += 3;
            }
        $dark = 0;
        foreach ($this->modules as $row) $dark += array_sum($row);
        $total = $s * $s;
        $diff = abs($dark * 20 - $total * 10);
        $k = intdiv($diff + $total - 1, $total) - 1;
        $result += $k * 10;
        return $result;
    }
}

// SVG QR siap sisip; null bila teks terlalu panjang (> 213 byte).
function qrSvg(string $teks, int $border = 4): ?string
{
    $q = QrCode::encodeText($teks);
    return $q ? $q->toSvg($border) : null;
}
