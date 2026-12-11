# Website Showcase Reels

دو قالب مستقل برای ساخت دو ریلز جداگانه داریم. قالب قدیمی `showcase/index.html` عمداً دست‌نخورده باقی مانده است.

## ریلز دسکتاپ
- قالب: `octo-reels/template/showcase-desktop/index.html`
- تصویر پس‌زمینه: `octo-reels/template/showcase-desktop/background.png`
- ویدئوی ورودی: `octo-reels/projects/website-showcase/current/desktop.mp4`

از پوشه `octo-reels/template` اجرا کن:

```powershell
node scripts/render.mjs --stills 1,3,5 --html showcase-desktop/index.html
node scripts/render.mjs --video --html showcase-desktop/index.html --out website-showcase-desktop.mp4
```

## ریلز موبایل (گوشی داخل گوشی)
- قالب: `octo-reels/template/showcase-mobile/index.html`
- تصویر پس‌زمینه: `octo-reels/template/showcase-mobile/background.png`
- ویدئوی ورودی: `octo-reels/projects/website-showcase/current/mobile.mp4`

از پوشه `octo-reels/template` اجرا کن:

```powershell
node scripts/render.mjs --stills 1,3,5 --html showcase-mobile/index.html
node scripts/render.mjs --video --html showcase-mobile/index.html --out website-showcase-mobile.mp4
```

## مختصات صفحه نمایش
در ابتدای اسکریپت هر فایل HTML آرایه `corners` را با مختصات پیکسلی چهار گوشه ناحیه شیشه‌ای نمایشگر در فایل پس‌زمینه همان قالب جایگزین کن.

ترتیب نقاط:
1. بالا-چپ
2. بالا-راست
3. پایین-راست
4. پایین-چپ

مختصات نسبت به تصویر 1080×1920 هستند. تبدیل پرسپکتیو به‌صورت خودکار انجام می‌شود؛ لازم نیست خودت ماتریس CSS محاسبه کنی.

برای قالب موبایل، تصویر گوشی بیرونی و گوشی داخلی را در خود `background.png` طراحی کن. ویدئوی ضبط‌شده موبایل روی صفحه گوشی داخلی قرار می‌گیرد. بنابراین قاب گوشی‌ها جزئی از تصویر پس‌زمینه است و فقط محتوای نمایشگر با ویدئو جایگزین می‌شود.

هر دو تصویر پس‌زمینه باید PNG با ابعاد 1080×1920 باشند. فایل‌های ویدئویی ورودی همان فایل‌های فعلی `desktop.mp4` و `mobile.mp4` هستند و در Git ذخیره نمی‌شوند.
