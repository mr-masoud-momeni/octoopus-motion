@echo off
chcp 65001 >nul
title Octoopus - Online Store Without Payment Gateway
cd /d "%~dp0..\..\template"
echo.
echo رندر ریلز «هنوز اینماد نداری؟» با افکت صوتی
echo لطفاً تا پایان رندر پنجره را نبند.
echo.
node scripts\render.mjs --html ..\projects\without-payment-gateway\reel.html --video --mux-audio --sfx --out without-payment-gateway-with-sfx.mp4
echo.
if errorlevel 1 (
  echo خطا در رندر. متن خطا را برای بررسی بفرست.
) else (
  echo خروجی: octo-reels\template\out\without-payment-gateway-with-sfx.mp4
)
echo.
pause
