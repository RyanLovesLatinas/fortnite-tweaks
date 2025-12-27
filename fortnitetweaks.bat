@echo off
title Fortnite Performance Tweaks
color 0A

echo ================================
echo     FORTNITE FPS TWEAKS
echo ================================
echo Run as Administrator
echo.
pause

:: -----------------------------
:: High Performance Power Plan
:: -----------------------------
echo Setting High Performance power plan...
powercfg /setactive SCHEME_MIN
echo Done.
echo.

:: -----------------------------
:: Enable Game Mode
:: -----------------------------
echo Enabling Windows Game Mode...
reg add "HKCU\Software\Microsoft\GameBar" /v AllowAutoGameMode /t REG_DWORD /d 1 /f
reg add "HKCU\Software\Microsoft\GameBar" /v AutoGameModeEnabled /t REG_DWORD /d 1 /f
echo Done.
echo.

:: -----------------------------
:: Disable Fullscreen Optimizations
:: -----------------------------
echo Disabling Fullscreen Optimizations for Fortnite...
reg add "HKCU\Software\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers" ^
/v "%ProgramFiles%\Epic Games\Fortnite\FortniteGame\Binaries\Win64\FortniteClient-Win64-Shipping.exe" ^
/t REG_SZ /d "~ DISABLEDXMAXIMIZEDWINDOWEDMODE" /f
echo Done.
echo.

:: -----------------------------
:: Reduce Input Delay
:: -----------------------------
echo Reducing input delay...
reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f
reg add "HKCU\Control Panel\Mouse" /v MouseThreshold1 /t REG_SZ /d 0 /f
reg add "HKCU\Control Panel\Mouse" /v MouseThreshold2 /t REG_SZ /d 0 /f
echo Done.
echo.

:: -----------------------------
:: Network Responsiveness
:: -----------------------------
echo Applying network tweaks...
reg add "HKLM\SOFTWARE\Microsoft\MSMQ\Parameters" /v TCPNoDelay /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Microsoft\MSMQ\Parameters" /v TcpAckFrequency /t REG_DWORD /d 1 /f
echo Done.
echo.

:: -----------------------------
:: Clear Temp & Shader Cache
:: -----------------------------
echo Cleaning temp files...
del /s /q "%temp%\*" >nul 2>&1
for /d %%x in ("%temp%\*") do rd /s /q "%%x" >nul 2>&1

del /s /q "%localappdata%\NVIDIA\DXCache\*" >nul 2>&1
del /s /q "%localappdata%\NVIDIA\GLCache\*" >nul 2>&1

echo Cache cleaned.
echo.

echo ================================
echo   TWEAKS APPLIED SUCCESSFULLY
echo ================================
echo Restart your PC before playing Fortnite.
pause
