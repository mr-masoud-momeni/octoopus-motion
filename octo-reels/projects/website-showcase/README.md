# Website Showcase Reels

دو قالب مستقل برای ساخت دو ریلز جداگانه داریم. قالب قدیمی `showcase/index.html` عمداً دست‌نخورده باقی مانده است.

## ریلز دسکتاپ
- بوم و خروجی: افقی، 1920×1080
- قالب: `octo-reels/template/showcase-desktop/index.html`
- تصویر پس‌زمینه: `octo-reels/template/showcase-desktop/background.png` با ابعاد 1920×1080
- ویدئوی ورودی: `octo-reels/projects/website-showcase/current/desktop.mp4`
- محدوده نمایش ویدئو: چپ 190، بالا 78، عرض 1534، ارتفاع 771 پیکسل

از پوشه `octo-reels/template` اجرا کن:

```powershell
node scripts/render.mjs --stills 1,3,5 --width 1920 --height 1080 --html showcase-desktop/index.html
node scripts/render.mjs --video --width 1920 --height 1080 --html showcase-desktop/index.html --out website-showcase-desktop.mp4
```

## ریلز موبایل (گوشی داخل گوشی)
- بوم و خروجی: عمودی، 1080×1920
- قالب: `octo-reels/template/showcase-mobile/index.html`
- تصویر پس‌زمینه: `octo-reels/template/showcase-mobile/background.png` با ابعاد 1080×1920
- ویدئوی ورودی: `octo-reels/projects/website-showcase/current/mobile.mp4`
- محدوده نمایش ویدئو: چپ 241، بالا 263، عرض 600، ارتفاع 1379 پیکسل
- شعاع گوشه‌های صفحه: 60 پیکسل

از پوشه `octo-reels/template` اجرا کن:

```powershell
node scripts/render.mjs --stills 1,3,5 --html showcase-mobile/index.html
node scripts/render.mjs --video --html showcase-mobile/index.html --out website-showcase-mobile.mp4
```

## فایل‌های پس‌زمینه و ورودی
هر قالب پس‌زمینه مستقل خودش را دارد. پس‌زمینه دسکتاپ باید افقی 1920×1080 و پس‌زمینه موبایل عمودی 1080×1920 باشد. فایل‌های ورودی `desktop.mp4` و `mobile.mp4` در Git ذخیره نمی‌شوند و باید در مسیرهای بالا قرار بگیرند.

ابعاد رندرکننده به‌صورت پیش‌فرض 1080×1920 است؛ برای رندر افقی فقط از `--width 1920 --height 1080` استفاده می‌شود. این تغییر پیش‌فرض قالب‌های قدیمی را عوض نمی‌کند.
