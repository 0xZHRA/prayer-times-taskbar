# Performance

All numbers come from real measurements of the release build (v1.2.0). They aren't estimates.

**Machine:** Windows 11 Home (build 26300), Intel Core i7-12700H (20 threads), 1920×1080 at 100% scale.
**Widget settings:** 3 prayers, taskbar on the left, timer running.

## Results

| Metric | Result | How it was measured |
|---|---|---|
| File size | 151,552 bytes | The single `.exe`. The Tajawal font (~120 KB) is embedded |
| Start-up | 108 / 132 / 133 / 142 / 175 ms | From `Process.Start` until the widget window is visible. 5 runs, app closed in between |
| CPU | 234 ms of CPU time per 60 s | `TotalProcessorTime` sampled 60 s apart, after a 10 s warm-up. That's 0.39 % of one core, or 0.02 % of the whole CPU |
| Memory | 23.8 MB private, 32.6 MB working set | `Process.PrivateMemorySize64` / `WorkingSet64` after 70 s |
| Threads | 6 | `.NET` runtime defaults, plus the UI thread |
| Handles | 260 kernel, 28 GDI, 17 USER | `HandleCount`, `GetGuiResources` |
| Network | none | The app has no networking code |
| Disk writes | none while running | Settings are saved to the registry only when you change something |

## Why it's light

- **One redraw per second.** The widget is a per-pixel-alpha layered window. Each tick draws a ~250×48 bitmap once and hands it to Windows with `UpdateLayeredWindow`. There are no animations and nothing is redrawn while idle.
- **Prayer times are calculated once a day,** for yesterday, today and the next two days, then cached.
- **No dependencies.** It uses only .NET Framework 4, which ships with every Windows 10/11, so there's no runtime to download.
- **No background services** and no scheduled tasks. Close it from the menu and it's gone.

## What the memory is

About 24 MB of private memory is mostly the .NET runtime and WinForms being loaded, which is the floor for any .NET Framework app. The widget's own data (fonts, one bitmap, the prayer table) is well under 1 MB.

## Reproduce it

```powershell
$p = Start-Process .\PrayerTimesTaskbar.exe -PassThru
Start-Sleep 10; $c0 = $p.TotalProcessorTime
Start-Sleep 60; $p.Refresh(); $c1 = $p.TotalProcessorTime
"CPU ms per minute: $(($c1 - $c0).TotalMilliseconds)"
"Private MB: $([math]::Round($p.PrivateMemorySize64 / 1MB, 1))"
```
