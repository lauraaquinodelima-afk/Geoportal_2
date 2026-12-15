@echo off
chcp 65001 > nul
title GEOPORTAL PERNAMBUCO - ACESSO PUBLICO
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0acesso_publico.ps1"
pause
