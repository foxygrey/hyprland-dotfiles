# Fedora Hyprland Dotfiles

<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/Global-English-555555?style=for-the-badge" alt="English"></a>
  <a href="README.fa.md"><img src="https://img.shields.io/badge/Language-%D9%81%D8%A7%D8%B1%D8%B3%DB%8C-238636?style=for-the-badge" alt="فارسی"></a>
</p>

<div dir="rtl">

تنظیمات محیط کار روزمره من روی Fedora 44 و Hyprland 0.57.2.
با تمرکز بر سادگی، عملکرد و مصرف انرژی.

## اجزای محیط دسکتاپ

| بخش | برنامه |
|---|---|
| محیط دسکتاپ | Hyprland (Lua) |
| ترمینال | Alacritty |
| نوار ابزار | Waybar |
| لانچر | Rofi |
| قفل و مدیریت زمان بیکاری | Hyprlock / Hypridle |
| والپیپر | Hyprpaper |
| اعلان‌ها | SwayNC |

## نصب

</div>

```sh
git clone https://github.com/foxygrey/hyprland-dotfiles.git
cd hyprland-dotfiles
```

<div dir="rtl">

علاوه بر برنامه‌های جدول بالا، ابزارهای Python 3،
NetworkManager، brightnessctl، playerctl، grim، slurp،
wl-clipboard، wpctl و hyprpolkitagent مورد نیاز هستند.

قبل از نصب، فایل `system/pam/hyprlock-password` را بررسی
و سرویس PAM مورد نیاز را متناسب با سیستم تنظیم کنید.

</div>

```sh
bash install.sh
```

<div dir="rtl">

از کانفیگ‌های قبلی بکاپ گرفته می‌شود.
نصب‌کننده پکیج‌ها یا فایل‌های سیستمی را تغییر نمی‌دهد.

## میانبرهای Hyprland

کلید Super همان کلید Windows است.

| میانبر | عملکرد |
|---|---|
| `Super + Enter` | ترمینال |
| `Super + D` | لانچر برنامه‌ها |
| `Super + Q` | بستن پنجره |
| `Super + F` | تمام‌صفحه |
| `Super + Shift + Space` | تغییر حالت شناور |
| `Super + Space` | تغییر زبان کیبورد |
| `Super + L` | قفل صفحه |
| `Super + Shift + E` | منوی خاموش و روشن |
| `Super + Arrow` | انتخاب پنجره |
| `Super + Shift + Arrow` | جابه‌جایی پنجره |
| `Super + Tab` | تغییر فوکوس پنجره |
| `Super + 1–9 / 0` | تغییر فضای کاری |
| `Super + Shift + 1–9 / 0` | انتقال پنجره به فضای کاری |
| `Super + E` | تغییر جهت تقسیم پنجره |
| `Super + W` | گروه‌بندی پنجره‌ها |
| `Super + [ / ]` | جابه‌جایی در گروه |
| `Super + -` | نمایش یا مخفی‌کردن Scratchpad |
| `Super + Shift + -` | انتقال به Scratchpad |
| `Super + R` | حالت تغییر اندازه |
| `Esc / Enter` | خروج از حالت تغییر اندازه |
| `Print` | تصویربرداری از ناحیه |
| `Super + Print` | تصویربرداری کامل |
| `Super + Shift + C / R` | بارگذاری مجدد کانفیگ |
| `Super + Left mouse` | کشیدن پنجره |
| `Super + Right mouse` | تغییر اندازه با ماوس |

در حالت تغییر اندازه از کلیدهای جهت‌نما استفاده کنید.
کلیدهای کنترل صدا، موسیقی و روشنایی نیز فعال هستند.

## میانبرهای Alacritty

| میانبر | عملکرد |
|---|---|
| `Ctrl + Shift + C / V` | کپی و پیست |
| `Ctrl + Shift + F / B` | جست‌وجو |
| `Ctrl + Shift + Space` | حالت Vi |
| `Ctrl + Shift + A` | میانبر انتخاب همه |
| `Ctrl + = / - / 0` | اندازه فونت |
| `Shift + Home / End` | ابتدا و انتهای خروجی |

## نکات

- اسکرین‌شات‌ها در `~/Pictures/Screenshots` ذخیره می‌شوند.
- Blur و سایه‌ها هنگام استفاده از باتری غیرفعال می‌شوند.
- با کلیک روی ساعت، مرکز اعلان‌ها باز می‌شود.
- با کلیک روی نشانگرهای سیستم، تنظیمات سریع باز می‌شود.
- تنظیمات مانیتور و کیبورد ممکن است نیاز به تغییر داشته باشند.
- فایل `packages.txt` فهرست پکیج‌های نصب‌شده است.

## پروژه مرتبط

[Black Clover Hyprlock](https://github.com/foxygrey/black-clover-hyprlock)

حقوق تصاویر متعلق به صاحبان اصلی آثار است.

</div>
