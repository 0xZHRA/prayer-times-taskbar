<div align="center">

<img src="docs/images/hero.png" alt="Prayer Times Taskbar: prayer times in the Windows taskbar" width="100%">

# Prayer Times Taskbar

**Prayer times that live in your Windows taskbar.**<br>
A tiny, offline widget: one 150 KB file, no installer, no internet.

[**⬇ Download for Windows**](https://github.com/0xZHRA/prayer-times-taskbar/releases/latest/download/PrayerTimesTaskbar.zip)
&nbsp;·&nbsp; [Website](https://0xzhra.github.io/prayer-times-taskbar/)
&nbsp;·&nbsp; [العربية](README.ar.md)

![Windows 10 / 11](https://img.shields.io/badge/Windows-10%20%2F%2011-2b3a3d)
![Size](https://img.shields.io/badge/size-150%20KB-2b3a3d)
![Offline](https://img.shields.io/badge/internet-not%20needed-2b3a3d)
![License](https://img.shields.io/badge/license-MIT-2b3a3d)

</div>

---

**Quick jump:** [⬇ Download](https://github.com/0xZHRA/prayer-times-taskbar/releases/latest/download/PrayerTimesTaskbar.zip) · [Install](#install-2-minutes-no-technical-steps) · [Features](#features) · [Timer](#how-the-timer-works) · [Performance](#performance) · [Accuracy](#accuracy) · [Build](#build-from-source)

## Why

I use Windows all day and kept picking up my phone just to check the next prayer. The taskbar is always on screen and mostly empty, so the prayer times went there. It's clean Arabic text in the gap next to your apps, with no window and no clutter.

## Features

- **Lives in the taskbar.** It sits in the empty space on the left (or next to the tray icons) and never covers your desktop.
- **Countdown, then count-up.** It counts down to the next prayer. When the adhan time arrives, it counts **up** for 30 minutes so you can see how long it has been, then moves on to the next prayer.
- **1, 2 or 3 prayers.** Fewer prayers means bigger text.
- **Clean Arabic type.** Uses [Tajawal](https://fonts.google.com/specimen/Tajawal), built into the exe, so nothing gets installed.
- **Umm al-Qura times.** Uses the calculation method behind Saudi Arabia's official calendar, worked out on your PC. No internet and no tracking.
- **Hides in fullscreen.** Games and videos stay clean.
- **Tray menu** for city, size, position, start with Windows and exit. Drag the widget to move it along the taskbar.
- **Friday aware.** Dhuhr shows as **الجمعة** on Fridays.

## How the timer works

<img src="docs/images/timer.png" alt="Countdown before the prayer, count-up for 30 minutes after, then the next prayer" width="100%">

| When | Shows | Example |
|---|---|---|
| Before a prayer | Time **left**, with hours | `0:09:29` |
| Adhan time arrives | Time **since** the adhan, in minutes | `08:12` |
| 30 minutes after | Moves to the next prayer and counts down again | `0:57:54` |

Sunrise (الشروق) isn't a prayer, so it never counts up. Click the widget to switch between the timer and a clock.

<img src="docs/images/sizes.png" alt="Show one, two or three prayers" width="100%">

## Install (2 minutes, no technical steps)

1. [Download the zip](https://github.com/0xZHRA/prayer-times-taskbar/releases/latest/download/PrayerTimesTaskbar.zip), right-click it, and choose **Extract All**.
2. Move `PrayerTimesTaskbar.exe` somewhere permanent (for example a folder on your Desktop).
3. Double-click it. If Windows shows *"Windows protected your PC"*, click **More info** → **Run anyway**. This appears because the app isn't code-signed, which costs money for a solo project. The full source is in this repo if you want to check it or build it yourself.
4. Right-click the widget → **التشغيل مع ويندوز** so it starts with Windows.

To remove it: right-click → **خروج**, then delete the exe.

## Performance

Measured on Windows 11 with an Intel Core i7-12700H, the widget showing 3 prayers. Full method in [docs/PERFORMANCE.md](docs/PERFORMANCE.md).

| | |
|---|---|
| Download size | **150 KB** (one exe, font included) |
| Start-up to visible | **110–175 ms** |
| CPU, steady state | **0.4 % of one core** (0.02 % of the whole CPU) |
| Memory (private) | **~24 MB** |
| Threads / GDI objects | 6 / 28 |
| Network | **none, ever** |
| Writes to disk | none (settings live in `HKCU\Software\PrayerTimesTaskbar`) |

## Accuracy

Times are calculated with the **Umm al-Qura** method: Fajr at 18.5°, Asr by the standard (Shafi'i) shadow rule, and Isha 90 minutes after Maghrib (120 in Ramadan). I checked them against the popular *Athkar* app for the Eastern Province. Fajr and Isha matched to the minute, and sunrise was within 2 minutes.

It doesn't download times from a server, so very small differences from your local mosque are normal. Cities are currently in Saudi Arabia only (UTC+3). PRs adding more are very welcome.

## Build from source

You don't need Visual Studio. Windows already includes the C# compiler.

```bat
git clone https://github.com/0xZHRA/prayer-times-taskbar
cd prayer-times-taskbar
build.bat
```

That's the whole build. Everything is in one file, [`src/PrayerTimesTaskbar.cs`](src/PrayerTimesTaskbar.cs), about 800 lines:

| Part | What it does |
|---|---|
| `Pray` | Sun position → prayer times (PrayTimes.org formulas, Umm al-Qura parameters) |
| `Bar` | The widget: a per-pixel transparent layered window placed over the taskbar |
| `Cities` | City list. Add yours here: `new City("name", lat, lng)` |
| `CountUpMinutes` | How long it counts up after the adhan (default 30) |

Developer switches: `build.bat /define:SHIFT` shifts the clock by `PTT_SHIFT` minutes to test the timer, and `/define:SHOTS` adds `--shot` to render the README images.

## Contributing

Forks and PRs are welcome. Ideas: more cities and time zones, an English UI, an iqama countdown option, a light-taskbar theme.

## Credits

- Prayer time formulas: [PrayTimes.org](http://praytimes.org) by Hamid Zarrabi-Zadeh
- Font: [Tajawal](https://fonts.google.com/specimen/Tajawal) by Boutros Fonts, [SIL Open Font License 1.1](fonts/OFL.txt)
- Code: [MIT License](LICENSE)

<div align="center"><sub>Made by <a href="https://github.com/0xZHRA">0xZHRA</a>, a small tool I wanted for myself and decided to share.</sub></div>
