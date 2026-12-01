@echo off
title Drain It All - Otomatik Mod Kurulumu
echo ==========================================================
echo   DRAIN IT ALL - TEK TIK OTOMATIK MOD KURULUMU
echo ==========================================================
echo.

set "GAMEDIR="
if exist "C:\Program Files (x86)\Steam\steamapps\common\Drain It All Demo\drainitall.exe" set "GAMEDIR=C:\Program Files (x86)\Steam\steamapps\common\Drain It All Demo"
if "%GAMEDIR%"=="" if exist "C:\Program Files\Steam\steamapps\common\Drain It All Demo\drainitall.exe" set "GAMEDIR=C:\Program Files\Steam\steamapps\common\Drain It All Demo"
if "%GAMEDIR%"=="" if exist "D:\SteamLibrary\steamapps\common\Drain It All Demo\drainitall.exe" set "GAMEDIR=D:\SteamLibrary\steamapps\common\Drain It All Demo"
if "%GAMEDIR%"=="" if exist "D:\Steam\steamapps\common\Drain It All Demo\drainitall.exe" set "GAMEDIR=D:\Steam\steamapps\common\Drain It All Demo"
if "%GAMEDIR%"=="" if exist "E:\SteamLibrary\steamapps\common\Drain It All Demo\drainitall.exe" set "GAMEDIR=E:\SteamLibrary\steamapps\common\Drain It All Demo"
if "%GAMEDIR%"=="" if exist "F:\SteamLibrary\steamapps\common\Drain It All Demo\drainitall.exe" set "GAMEDIR=F:\SteamLibrary\steamapps\common\Drain It All Demo"

if not "%GAMEDIR%"=="" goto :FOUND
echo [!] Oyun klasoru otomatik bulunamadi.
echo     Steam'den "Drain It All Demo" indirdiginizden emin olun.
echo.
set /p "GAMEDIR=Oyun klasor yolunu yapistirip Enter'a basin: "

:FOUND
if exist "%GAMEDIR%\drainitall.exe" goto :DOWNLOAD
echo.
echo [HATA] "%GAMEDIR%" icinde drainitall.exe bulunamadi!
pause
exit /b 1

:DOWNLOAD
echo [1/3] Oyun klasoru bulundu:
echo       %GAMEDIR%
echo.

set "TMPZIP=%TEMP%\DrainItAll_Mod.zip"
if exist "%TMPZIP%" del /f /q "%TMPZIP%" >nul 2>&1

echo [2/3] Mod paketi indiriliyor (~211 MB, lutfen bekleyin)...
curl.exe -L --progress-bar -o "%TMPZIP%" "https://github.com/kcbyk/su.deposu/releases/download/v1.0/DrainItAll_Mod.zip"
if errorlevel 1 goto :ERR_DL

echo.
echo [3/3] Dosyalar oyun klasorune cikariliyor...
tar.exe -xf "%TMPZIP%" -C "%GAMEDIR%"
if errorlevel 1 goto :ERR_EXT

del /f /q "%TMPZIP%" >nul 2>&1
if exist "%GAMEDIR%\gdcef.dll" goto :OK
echo.
echo [UYARI] Kurulum bitti ancak gdcef.dll bulunamadi.
pause
exit /b 1

:OK
echo.
echo ==========================================================
echo   KURULUM BASARIYLA TAMAMLANDI!
echo   Artik oyunu Steam uzerinden acabilirsiniz.
echo ==========================================================
echo.
pause
exit /b 0

:ERR_DL
echo.
echo [HATA] Indirme basarisiz oldu! Internet baglantinizi kontrol edin.
pause
exit /b 1

:ERR_EXT
echo.
echo [HATA] Dosyalar cikartilamadi! Oyunun kapali oldugundan emin olun ve sag tik - Yonetici olarak calistir deneyin.
pause
exit /b 1
