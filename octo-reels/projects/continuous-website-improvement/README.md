# وب‌سایتت تاریخ انقضا داره؟
نمونه ریلز ۳۰ ثانیه‌ای برای مقاله:
https://octoopus.ir/continuous-website-improvement/

## ساختار
- `reel.html`: صحنه‌های موشن‌گرافیک عمودی 1080×1920
- `render.bat`: رندر MP4 با افکت صوتی
- افکت‌ها از موتور موجود در `template/scripts/sfx.mjs` ساخته می‌شوند؛ فایل صوتی خارجی لازم نیست.

## رندر در ویندوز
پیش‌نیازها: Node.js، Chrome و FFmpeg در PATH.
از همین پوشه `render.bat` را اجرا کن. خروجی در این مسیر ساخته می‌شود:
`octo-reels/template/out/continuous-website-improvement-with-sfx.mp4`

یا از پوشه `octo-reels/template` اجرا کن:
```bash
node scripts/render.mjs --html ../projects/continuous-website-improvement/reel.html --video --mux-audio --sfx --out continuous-website-improvement.mp4
```

نکته: خروجی فعلی افکت‌های صوتی دارد، اما گفتار ضبط‌شده و موسیقی پس‌زمینه ندارد. صدای گوینده را می‌توان بعداً با `--audio` به همین رندر اضافه کرد.
