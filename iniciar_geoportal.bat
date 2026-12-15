@echo off
chcp 65001 > nul
title GEOPORTAL PERNAMBUCO - WebQGIS Interativo

echo ====================================================================
echo             GEOPORTAL PERNAMBUCO - WEBQGIS INTERATIVO
echo ====================================================================
echo.
echo Iniciando servidor local e abrindo o navegador...
echo.

:: Abre o navegador padrao no endereço local
start "" "http://localhost:8080/index.html"

:: Inicia o servidor HTTP nativo do Python na porta 8080
python -m http.server 8080

if errorlevel 1 (
    echo.
    echo Servidor Python nao disponivel. Abrindo arquivo diretamente no navegador...
    start "" "index.html"
)

pause
