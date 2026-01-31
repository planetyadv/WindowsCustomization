@echo off
chcp 65001 >nul
title Windows Customizer
color 0A

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo start file from administrator name
    pause
    exit
)

:menu
cls
echo ==============================
echo     WINDOWS CUSTOMIZER
echo ==============================
echo 1. Speed up windows
echo 2. turn off telemetry
echo 3. Ads-fucker
echo 4. set up Explorer
echo 5. Dark mode
echo 6. Fuck-off-Animations
echo 7. Fuck-offUpdates
echo 8. Clean system
echo 0. exit
echo ==============================
set /p choice=Выбери пункт:

if "%choice%"=="1" goto speed
if "%choice%"=="2" goto telemetry
if "%choice%"=="3" goto ads
if "%choice%"=="4" goto explorer
if "%choice%"=="5" goto dark
if "%choice%"=="6" goto anim
if "%choice%"=="7" goto updates
if "%choice%"=="8" goto clean
if "%choice%"=="0" exit
goto menu

:speed
powercfg -setactive SCHEME_MIN
reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f
pause
goto menu

:telemetry
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f
sc stop DiagTrack
sc config DiagTrack start= disabled
pause
goto menu

:ads
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ShowSyncProviderNotifications /t REG_DWORD /d 0 /f
pause
goto menu

:explorer
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v Hidden /t REG_DWORD /d 1 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v HideFileExt /t REG_DWORD /d 0 /f
pause
goto menu

:dark
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v AppsUseLightTheme /t REG_DWORD /d 0 /f
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v SystemUsesLightTheme /t REG_DWORD /d 0 /f
pause
goto menu

:anim
reg add "HKCU\Control Panel\Desktop" /v UserPreferencesMask /t REG_BINARY /d 9012038010000000 /f
pause
goto menu

:updates
sc stop wuauserv
sc config wuauserv start= disabled
pause
goto menu

:clean
del /s /q %temp%\*
rd /s /q %temp%
pause
goto menu
