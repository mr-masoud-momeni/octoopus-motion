@echo off
chcp 65001 >nul
title Octoshop - Mobile Reels Promo
cd /d "%~dp0..\..\template"

echo.
echo رندر نسخه عمودی ریلز اکتوشاپ - 1080x1920
echo زمان‌بندی ویدئو: 25 ثانیه
echo صدا و تصویر به صورت دو فایل جداگانه خروجی گرفته می‌شوند.
echo لطفاً تا پایان رندر پنجره را نبند.
echo.

node scripts\render.mjs --html ..\projects\octoshop-promo-desktop\reel-mobile.html --width 1080 --height 1920 --video --sfx --out octoshop-promo-mobile.mp4

echo.
if errorlevel 1 (
  echo خطا در رندر. متن خطا را برای بررسی بفرست.
) else (
  echo ویدئو: octo-reels\template\out\octoshop-promo-mobile.mp4
  echo صدا:   octo-reels\template\out\octoshop-promo-mobile-sfx.wav
)
echo.
pause
