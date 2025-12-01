@echo off
chcp 65001 >nul
title Cafe de l'Avenir - Docker

echo ========================================
echo   LE CAFE DE L'AVENIR - Version Docker
echo ========================================
echo.

REM Vérifie Docker
where docker >nul 2>&1
if errorlevel 1 (
    echo [ERREUR] Docker n'est pas installé.
    echo.
    echo Téléchargez Docker Desktop depuis:
    echo https://www.docker.com/products/docker-desktop/
    echo.
    pause
    exit /b 1
)

echo Construction de l'image...
docker-compose build

echo.
echo Démarrage des services...
echo Ouvrez http://localhost:3000 dans votre navigateur
echo Appuyez sur Ctrl+C pour arrêter
echo.

docker-compose up

pause