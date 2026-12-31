@echo off
chcp 65001 >nul
title Octoshop - Desktop Promo
cd /d "%~dp0..\..\template"

echo.
echo رندر ویدئوی افقی معرفی اکتوشاپ - Full HD
echo لطفاً تا پایان رندر پنجره را نبند.
echo.

node scripts\render.mjs --html ..\projects\octoshop-promo-desktop\reel.html --width 1920 --height 1080 --video --mux-audio --sfx --out octoshop-promo-desktop.mp4

echo.
if errorlevel 1 (
  echo خطا در رندر. متن خطا را برای بررسی بفرست.
) else (
  echo خروجی: octo-reels\template\out\octoshop-promo-desktop.mp4
)
echo.
pause
