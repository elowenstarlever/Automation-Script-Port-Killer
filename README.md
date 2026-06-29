# Port Killer

## Descripción

`Port Killer` es un archivo `.bat` para Windows que permite cerrar rápidamente procesos que están ocupando un puerto específico.

Es útil para desarrolladores web cuando un servidor local queda ejecutándose en segundo plano y aparece el error:

```txt
Port already in use
```

El script:

* Solicita un puerto al usuario.
* Busca automáticamente el PID (Process ID) asociado.
* Finaliza el proceso usando `taskkill`.

Compatible con puertos comunes como:

* 3000
* 5173
* 8000
* 4200
* y cualquier otro puerto local.

Ideal para proyectos con tecnologías como:

* Next.js
* React
* Vue
* Angular
* Laravel
* Django
* Flask

---

## Código del archivo `.bat`

```bat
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
```
