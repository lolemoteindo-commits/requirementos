@echo off
title Requirements Installer
:: Admin check
net session >nul 2>&1
if %errorLevel% == 0 (
    echo Administrator privileges confirmed.
) else (
    echo Please run as administrator.
    pause
    exit
)

:: DirectX Download and Install
if not exist "C:\Windows\System32\d3dx9_43.dll" (
    echo Downloading DirectX...
    powershell -Command "Invoke-WebRequest 'https://download.microsoft.com/download/1/7/1/1718CCC4-6315-4D8E-9543-8E28A4E18C4C/dxwebsetup.exe' -OutFile '%temp%\dxwebsetup.exe'"
    echo Installing DirectX...
    start /wait "" "%temp%\dxwebsetup.exe" /q
)

:: Visual C++ Redistributable Download and Install (x64)
if not exist "C:\Windows\System32\msvcp140.dll" (
    echo Downloading C++ Redistributable...
    powershell -Command "Invoke-WebRequest 'https://aka.ms/vs/17/release/vc_redist.x64.exe' -OutFile '%temp%\vc_redist.exe'"
    echo Installing C++ Redistributable...
    start /wait "" "%temp%\vc_redist.exe" /passive /norestart
)

echo.
echo ===================================
echo   Setup Complete! Restart Loader.
echo ===================================
pause
exit