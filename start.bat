@echo off
title Smart Mood Journal - Launcher
:menu
cls
echo ========================================================
echo   SMART MOOD JOURNAL - MENU UTAMA
echo ========================================================
echo.
echo   Mau jalankan yang mana?
echo.
echo   [1] Aplikasi Desktop (Untuk dipakai sendiri)
echo   [2] Sharing Website  (Dapat Link Publik untuk Teman)
echo   [3] Keluar
echo.
echo ========================================================
set /p pilihan="Ketik angka (1/2/3) lalu Enter: "

if "%pilihan%"=="1" goto desktop
if "%pilihan%"=="2" goto sharing
if "%pilihan%"=="3" exit

goto menu

:desktop
cls
echo.
echo Membuka Aplikasi Desktop...
start npm start
exit

:sharing
cls
echo ========================================================
echo   MODE SHARING - SMART MOOD JOURNAL
echo ========================================================
echo.
echo   [1/2] Menyalakan server website...
start /MIN cmd /c "npm run web"
timeout /t 3 >nul

echo   [2/2] Membuat link publik...
echo.
echo ========================================================
echo   LINK WEBSITE PUBLIK:
echo ========================================================
echo.
echo   Tunggu sebentar... Link akan muncul di bawah.
echo   Cari tulisan "Forwarding HTTP://..."
echo.
echo   Link tersebut bisa langsung dibuka teman TANPA password.
echo.
echo   PENTING: JANGAN TUTUP JENDELA INI SELAMA SHARING!
echo --------------------------------------------------------
ssh -o ServerAliveInterval=60 -R 80:localhost:3000 serveo.net
echo --------------------------------------------------------
pause
goto menu
