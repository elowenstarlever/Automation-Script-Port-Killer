@echo off
title Cerrador de Puertos
color 0A

echo ============================
echo     CERRADOR DE PUERTOS
echo ============================
echo.

set /p puerto=Ingresa el puerto: 

echo.
echo Buscando proceso en el puerto %puerto%...
echo.

for /f "tokens=5" %%a in ('netstat -ano ^| findstr :%puerto%') do (
    set pid=%%a
)

if not defined pid (
    echo No se encontro ningun proceso usando el puerto %puerto%.
    pause
    exit
)

echo PID encontrado: %pid%
echo.

taskkill /PID %pid% /F

echo.
echo Proceso cerrado correctamente.
pause