@echo off
title Antigravity Persona Suite — Uninstall (Restore Stock)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0uninstall-windows.ps1" %*
echo.
pause
