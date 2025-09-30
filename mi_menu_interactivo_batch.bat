@echo off
title Mi Menú Interactivo - Taller Batch
color 0B

:MENU
cls
echo ==============================================
echo       MENU INTERACTIVO DANIEL - TALLER BATCH
echo ==============================================
echo [1] Abrir Microsoft Word
echo [2] Abrir Microsoft Excel
echo [3] Ir a la página de la Universidad Javeriana Cali
echo [4] Ir a mi pagina web favorita (Steam)
echo [5] Reproducir Video Musical Favorito 1
echo [6] Reproducir Video Musical Favorito 2
echo [7] Bloquear la pantalla
echo [0] Salir
echo ==============================================
set /p opcion="Selecciona una opcion: "

if "%opcion%"=="1" goto WORD
if "%opcion%"=="2" goto EXCEL
if "%opcion%"=="3" goto JAVERIANA
if "%opcion%"=="4" goto STEAM
if "%opcion%"=="5" goto VIDEO1
if "%opcion%"=="6" goto VIDEO2
if "%opcion%"=="7" goto BLOQUEAR
if "%opcion%"=="0" exit
goto MENU

:WORD
echo Abriendo Microsoft Word...
start winword
pause
goto MENU

:EXCEL
echo Abriendo Microsoft Excel...
start excel
pause
goto MENU

:JAVERIANA
echo Abriendo pagina de la Universidad Javeriana Cali...
start https://www.javerianacali.edu.co
pause
goto MENU

:STEAM
echo Abriendo Steam (pagina web)...
start https://store.steampowered.com/
pause
goto MENU

:VIDEO1
echo Reproduciendo video musical favorito 1...
start https://www.youtube.com/watch?v=aIEukq1jf4w&list=RDaIEukq1jf4w&start_radio=1
pause
goto MENU

:VIDEO2
echo Reproduciendo video musical favorito 2...
start https://www.youtube.com/watch?v=5ensVGQU9Xg&list=RD5ensVGQU9Xg&start_radio=1
pause
goto MENU

:BLOQUEAR
echo Bloqueando pantalla...
rundll32.exe user32.dll,LockWorkStation
goto MENU
