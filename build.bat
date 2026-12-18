@echo off
rem Builds PrayerTimesTaskbar.exe with the C# compiler that ships with Windows (.NET Framework 4).
rem No Visual Studio, SDK or downloads needed.
cd /d "%~dp0"
set CSC=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe
if not exist "%CSC%" set CSC=%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe
"%CSC%" /nologo /target:winexe /optimize+ /out:PrayerTimesTaskbar.exe ^
  /r:System.Windows.Forms.dll /r:System.Drawing.dll ^
  /resource:fonts\Tajawal-Medium.ttf,Tajawal-Medium.ttf ^
  /resource:fonts\Tajawal-Bold.ttf,Tajawal-Bold.ttf ^
  src\PrayerTimesTaskbar.cs %*
if errorlevel 1 (echo Build failed. & pause & exit /b 1)
echo Built PrayerTimesTaskbar.exe
