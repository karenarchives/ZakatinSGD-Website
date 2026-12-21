@echo off
REM ============================================================
REM  Jalankan worker pengingat zakat & simpan log harian
REM  Taruh di: C:\xampp\htdocs\zakat\jalankan_pengingat.bat
REM  Bisa dijalankan manual (double-click) atau lewat Windows Task Scheduler
REM ============================================================

"C:\xampp\php\php.exe" -f "C:\xampp\htdocs\zakat\kirim_pengingat.php" >> "C:\xampp\htdocs\zakat\pengingat.log" 2>&1
