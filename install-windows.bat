@echo off
REM Genesis Forge - AI Workbench One-Click Installer (Windows)
REM Installs Hermes Agent (Nous Research, official installer) with safe defaults.
REM Your API key is stored only in your own %%LOCALAPPDATA%%\hermes\.env on this PC.
REM Double-click friendly: runs from any folder, pauses at the end.
cd /d "%~dp0"
title Genesis Forge AI Workbench Installer
setlocal EnableDelayedExpansion

echo ============================================================
echo  Genesis Forge AI Workbench installer (Hermes Agent)
echo ============================================================
echo.

REM ---- 1. Run the official Hermes installer (native Windows) ----
echo Downloading and running the official installer from:
echo   https://hermes-agent.nousresearch.com/install.ps1
echo This may take 5-15 minutes on first run.
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "iex (irm https://hermes-agent.nousresearch.com/install.ps1)"
if errorlevel 1 (
  echo.
  echo ERROR: The official installer failed. See README.md troubleshooting,
  echo or use the WSL2 path instead ^(install-mac-linux.sh inside Ubuntu^).
  pause
  exit /b 1
)

set "HERMES=%LOCALAPPDATA%\hermes\bin\hermes.exe"
if not exist "%HERMES%" (
  echo.
  echo Install finished but hermes.exe was not found at %HERMES%.
  echo Close this window, open a NEW PowerShell, and re-run this file.
  pause
  exit /b 1
)

REM ---- 2. Wizard: pick a model provider, paste your key ----
echo.
echo Which AI model do you want to use?
echo   1) Google Gemini 2.5 Flash  (recommended - free tier: aistudio.google.com/apikey)
echo   2) OpenAI GPT-5 mini        (platform.openai.com/api-keys)
echo   (For Anthropic, Nous Portal, local models: run "hermes model" after install)
set /p CHOICE="Choose 1-2 [1]: "
if "%CHOICE%"=="" set CHOICE=1
if "%CHOICE%"=="1" (set MODEL=gemini/gemini-2.5-flash & set KEYVAR=GOOGLE_API_KEY)
if "%CHOICE%"=="2" (set MODEL=openai/gpt-5-mini & set KEYVAR=OPENAI_API_KEY)
if not defined MODEL (
  echo Invalid choice.
  pause
  exit /b 1
)

echo.
set /p KEY="Paste your API key for %MODEL% (stored ONLY on this PC): "
if "%KEY%"=="" (
  echo No API key provided. Re-run this file when you have one.
  pause
  exit /b 1
)

REM ---- 3. Write configuration ----
echo.
echo Setting model: %MODEL%
"%HERMES%" config set model %MODEL% >nul

REM The key goes to .env under the provider's standard variable name.
"%HERMES%" config set %KEYVAR% %KEY% >nul
set KEY=

REM Safe default: always ask before running potentially dangerous commands.
"%HERMES%" config set approvals.mode manual >nul
echo Safe defaults applied: Hermes asks before running risky commands.

REM ---- 4. Done ----
echo.
echo ============================================================
echo  Installation complete.
echo.
echo  Start your workbench:   open PowerShell and type:  hermes
echo  Change model later:     hermes model
echo  Health check:           hermes doctor
echo.
echo  Your API key lives only in %%LOCALAPPDATA%%\hermes\.env on
echo  this PC. It is never sent anywhere except directly to your
echo  model provider.
echo.
echo  Need help? Kala - Genesis Forge Studio - grok19980420@gmail.com
echo ============================================================
pause
