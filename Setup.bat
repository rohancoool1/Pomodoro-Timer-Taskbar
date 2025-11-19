@echo off
title Installer Timer Taskbar
cls

:: 1. CEK IZIN ADMIN (Wajib)
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo ---------------------------------------------------------
    echo  MAAF, PERLU AKSES ADMINISTRATOR!
    echo  Klik Kanan file ini -> Pilih "Run as administrator"
    echo ---------------------------------------------------------
    pause
    exit
)

:: 2. SETTING LOKASI
cd /d "%~dp0"
set DLL_NAME=TaskbarTimer.dll
set REGASM="C:\Windows\Microsoft.NET\Framework64\v4.0.30319\RegAsm.exe"

:: 3. LOGIKA SAKLAR (Install/Uninstall)
if exist "status.installed" (
    goto UNINSTALL
) else (
    goto INSTALL
)

:INSTALL
echo ==========================================
echo      SEDANG MENGINSTALL TIMER...
echo ==========================================
echo.
%REGASM% /codebase "%DLL_NAME%"
if %errorLevel% == 0 (
    echo TERINSTALL > "status.installed"
    echo.
    echo [SUKSES] Aplikasi berhasil dipasang!
    echo Silakan aktifkan lewat Klik Kanan Taskbar - Toolbars.
) else (
    echo [GAGAL] Terjadi kesalahan saat registrasi.
)
goto END

:UNINSTALL
echo ==========================================
echo      SEDANG MENGHAPUS (UNINSTALL)...
echo ==========================================
echo.
:: Matikan Explorer sebentar agar file tidak terkunci
taskkill /f /im explorer.exe
%REGASM% /u "%DLL_NAME%"
del "status.installed"
start explorer.exe
echo.
echo [SUKSES] Aplikasi berhasil dihapus dari sistem.
goto END

:END
echo.
echo Tekan tombol apa saja untuk keluar...
pause >nul