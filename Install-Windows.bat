@echo off
title Antigravity Persona Suite — Windows Installer
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-windows.ps1" %*
echo.
pause
