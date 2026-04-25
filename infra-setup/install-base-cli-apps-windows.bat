@echo off
REM Unattended setup script for Windows:
REM - Git, Docker Desktop, nvm, and Node.js
REM Usage: Run as administrator for best results

:: Install Chocolatey if not installed
where choco >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Installing Chocolatey...
    powershell -NoProfile -InputFormat None -ExecutionPolicy Bypass -Command "Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))"
) else (
    echo Chocolatey already installed.
)

:: Refresh environment variables
refreshenv >nul 2>nul

:: Install Git
where git >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Installing Git...
    choco install -y git
) else (
    echo Git already installed.
)

:: Install Docker Desktop
where docker >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Installing Docker Desktop...
    choco install -y docker-desktop
) else (
    echo Docker already installed.
)

:: Install nvm-windows
where nvm >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Installing nvm-windows...
    choco install -y nvm
) else (
    echo nvm-windows already installed.
)

:: Set NVM_HOME and NVM_SYMLINK for current session
set "NVM_HOME=%ProgramFiles%\nvm"
set "NVM_SYMLINK=%ProgramFiles%\nodejs"
set "PATH=%NVM_HOME%;%NVM_SYMLINK%;%PATH%"

:: Install latest LTS Node.js via nvm
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Installing latest LTS Node.js...
    nvm install lts
    nvm use lts
) else (
    echo Node.js already installed.
)
