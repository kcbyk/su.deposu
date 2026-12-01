@echo off
chcp 65001 >nul
title Drain It All - Otomatik Mod Kurulumu
echo ==========================================================
echo   DRAIN IT ALL - TEK TIK OTOMATIK MOD KURULUMU
echo ==========================================================
echo.

set "GAMEDIR="
for /f "usebackq delims=" %%I in (`powershell -NoProfile -Command "$vdf = 'C:\Program Files (x86)\Steam\steamapps\libraryfolders.vdf'; $found = ''; if (Test-Path $vdf) { $paths = Select-String -Path $vdf -Pattern '\"path\"\s+\"([^\"]+)\"' | ForEach-Object { $_.Matches[0].Groups[1].Value -replace '\\\\', '\' }; foreach ($p in $paths) { $d = Join-Path $p 'steamapps\common\Drain It All Demo'; if (Test-Path (Join-Path $d 'drainitall.exe')) { $found = $d; break } } }; if (-not $found) { foreach ($drv in @('C','D','E','F')) { $d = $drv + ':\SteamLibrary\steamapps\common\Drain It All Demo'; if (Test-Path (Join-Path $d 'drainitall.exe')) { $found = $d; break } } }; Write-Output $found"`) do set "GAMEDIR=%%I"

if "%GAMEDIR%"=="" (
    echo [!] Oyun klasoru otomatik bulunamadi.
    echo     Once Steam'den "Drain It All Demo" oyununu indirdiginizden emin olun.
    echo.
    set /p "GAMEDIR=Oyun klasor yolunu yapistirip Enter'a basin: "
)

if not exist "%GAMEDIR%\drainitall.exe" (
    echo.
    echo [HATA] "%GAMEDIR%" icinde drainitall.exe bulunamadi!
    pause
    exit /b 1
)

echo [1/3] Oyun klasoru bulundu:
echo       %GAMEDIR%
echo.

set "TMPZIP=%TEMP%\DrainItAll_Mod.zip"
if exist "%TMPZIP%" del /f /q "%TMPZIP%" >nul 2>&1

echo [2/3] Mod paketi indiriliyor (~211 MB, lutfen bekleyin)...
curl.exe -L --progress-bar -o "%TMPZIP%" "https://github.com/kcbyk/su.deposu/releases/download/v1.0/DrainItAll_Mod.zip"
if errorlevel 1 (
    echo.
    echo [HATA] Indirme basarisiz oldu! Internet baglantinizi kontrol edin.
    pause
    exit /b 1
)

echo.
echo [3/3] Dosyalar oyun klasorune kuruluyor...
powershell -NoProfile -Command "Add-Type -AssemblyName System.IO.Compression.FileSystem; $zip = [System.IO.Compression.ZipFile]::OpenRead('%TMPZIP%'); foreach ($e in $zip.Entries) { if ($e.FullName.EndsWith('/')) { continue }; $dest = Join-Path '%GAMEDIR%' ($e.FullName.Replace('/', '\')); $parent = Split-Path $dest -Parent; if (-not (Test-Path $parent)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }; [System.IO.Compression.ZipFileExtensions]::ExtractToFile($e, $dest, $true) }; $zip.Dispose()"
if errorlevel 1 (
    echo.
    echo [HATA] Dosyalar cikartilirken hata olustu! Oyunun kapali oldugundan emin olun ve sag tik -> Yonetici olarak calistir deneyin.
    pause
    exit /b 1
)

del /f /q "%TMPZIP%" >nul 2>&1

if exist "%GAMEDIR%\gdcef.dll" (
    echo.
    echo ==========================================================
    echo   KURULUM BASARIYLA TAMAMLANDI!
    echo   Artik oyunu Steam uzerinden acabilirsiniz.
    echo ==========================================================
) else (
    echo.
    echo [UYARI] Kurulum bitti ancak gdcef.dll gorunmuyor, lutfen tekrar deneyin.
)
echo.
pause
