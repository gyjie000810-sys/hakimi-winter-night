@echo off
rem Antigravity Pro login helper. Set HAKIMI_PROXY=http://127.0.0.1:PORT before running if you need a proxy.
if defined HAKIMI_PROXY (
  set HTTP_PROXY=%HAKIMI_PROXY%
  set HTTPS_PROXY=%HAKIMI_PROXY%
)
set AGY=%LOCALAPPDATA%\agy\bin\agy.exe
if not exist "%AGY%" (
  echo agy CLI not found. Install it first in PowerShell:
  echo   irm https://antigravity.google/cli/install.ps1 ^| iex
  pause
  exit /b 1
)
echo Please choose "Continue with Google" to sign in with your own account.
"%AGY%" login
pause