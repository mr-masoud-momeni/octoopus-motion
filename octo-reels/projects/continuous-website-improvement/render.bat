@echo off
chcp 65001 >nul
title Octoopus - Continuous Website Improvement Reel
cd /d "%~dp0..\..\template"

echo.
echo رندر ريلز «وب‌سايتت تاريخ انقضا داره؟» با افکت صوتی
echo لطفاً تا پايان رندر پنجره را نبند.
echo.

node scripts\render.mjs --html ..\projects\continuous-website-improvement\reel.html --video --mux-audio --sfx --out continuous-website-improvement-with-sfx.mp4

echo.
if errorlevel 1 (
  echo خطا در رندر. متن خطا را برای بررسی بفرست.
) else (
  echo خروجی: octo-reels\template\out\continuous-website-improvement.mp4
)
echo.
pause
