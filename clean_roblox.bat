@echo off
setlocal
title Roblox Cleaner
:: Admin Check
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] Run as Administrator.
    pause
    exit /b
)

echo Cleaning processes...
taskkill /F /IM RobloxPlayerBeta.exe >nul 2>&1
taskkill /F /IM RobloxPlayerLauncher.exe >nul 2>&1
taskkill /F /IM s_executor.exe >nul 2>&1
taskkill /F /IM s_loader.exe >nul 2>&1

echo Deleting local data...
set "roblox_path=%localappdata%\Roblox"
if exist "%roblox_path%" rmdir /s /q "%roblox_path%" >nul 2>&1

echo Cleaning registry...
reg delete "HKEY_CURRENT_USER\Software\Roblox" /f >nul 2>&1
reg delete "HKEY_CURRENT_USER\Software\Roblox Corporation" /f >nul 2>&1

echo Resetting network...
ipconfig /flushdns >nul 2>&1
ipconfig /release >nul 2>&1
ipconfig /renew >nul 2>&1

echo Wiping temp files...
del /q /f /s "%temp%\*" >nul 2>&1

echo ---
echo Cleaning complete. You can close this window.
pause >nul
