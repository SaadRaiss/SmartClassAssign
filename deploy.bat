@echo off
REM ============================================
REM SmartClassAssign - Script de Déploiement
REM ============================================

echo ============================================
echo    SmartClassAssign - Deploiement
echo ============================================
echo.

REM Vérifier si Docker est installé
docker --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERREUR] Docker n'est pas installe ou n'est pas dans le PATH.
    echo Veuillez installer Docker Desktop depuis https://www.docker.com/products/docker-desktop
    pause
    exit /b 1
)

REM Vérifier si Docker est en cours d'exécution
docker info >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERREUR] Docker n'est pas en cours d'execution.
    echo Veuillez demarrer Docker Desktop.
    pause
    exit /b 1
)

echo [INFO] Docker detecte et en cours d'execution.
echo.

REM Se placer dans le répertoire du script
cd /d "%~dp0"

REM Choix du mode de déploiement
echo Choisissez le mode de deploiement:
echo   1. Demarrer l'application (docker-compose up)
echo   2. Reconstruire et demarrer (docker-compose up --build)
echo   3. Arreter l'application (docker-compose down)
echo   4. Voir les logs
echo   5. Nettoyer tout (supprimer volumes et images)
echo   6. Quitter
echo.
set /p choix="Votre choix (1-6): "

if "%choix%"=="1" goto start
if "%choix%"=="2" goto rebuild
if "%choix%"=="3" goto stop
if "%choix%"=="4" goto logs
if "%choix%"=="5" goto clean
if "%choix%"=="6" goto end
goto end

:start
echo.
echo [INFO] Demarrage de l'application...
docker-compose up -d
echo.
echo [OK] Application demarree!
echo     - Application: http://localhost:8080/smartclassassign
echo     - Base de donnees MySQL: localhost:3306
echo     - phpMyAdmin: http://localhost:8081
echo.
pause
goto end

:rebuild
echo.
echo [INFO] Reconstruction et demarrage...
docker-compose down
docker-compose build --no-cache
docker-compose up -d
echo.
echo [OK] Application reconstruite et demarree!
echo     - Application: http://localhost:8080/smartclassassign
echo     - Base de donnees MySQL: localhost:3306
echo     - phpMyAdmin: http://localhost:8081
echo.
pause
goto end

:stop
echo.
echo [INFO] Arret de l'application...
docker-compose down
echo [OK] Application arretee.
pause
goto end

:logs
echo.
echo [INFO] Affichage des logs (Ctrl+C pour quitter)...
docker-compose logs -f
goto end

:clean
echo.
echo [ATTENTION] Cette action va supprimer toutes les donnees!
set /p confirm="Confirmer (O/N): "
if /i "%confirm%"=="O" (
    echo [INFO] Nettoyage en cours...
    docker-compose down -v --rmi all
    echo [OK] Nettoyage termine.
)
pause
goto end

:end
echo.
echo Au revoir!

