@echo off
REM Script de déploiement automatique pour ecommerce-tp (Windows)
REM Usage: deploy.bat C:\chemin\vers\tomee

echo =========================================
echo   Deploiement ecommerce-tp
echo =========================================

REM Vérifier Maven
where mvn >nul 2>&1
if %errorlevel% neq 0 (
    echo Erreur: Maven n'est pas installe !
    exit /b 1
)

REM Vérifier le paramètre TomEE
if "%~1"=="" (
    echo Usage: %0 C:\chemin\vers\tomee
    exit /b 1
)

set TOMEE_HOME=%~1

if not exist "%TOMEE_HOME%" (
    echo Erreur: Le repertoire TomEE n'existe pas: %TOMEE_HOME%
    exit /b 1
)

echo.
echo Compilation du projet...
call mvn clean package

if %errorlevel% neq 0 (
    echo Erreur lors de la compilation !
    exit /b 1
)

echo.
echo Compilation reussie !

REM Arrêter TomEE
echo.
echo Arret de TomEE...
if exist "%TOMEE_HOME%\bin\shutdown.bat" (
    call "%TOMEE_HOME%\bin\shutdown.bat" 2>nul
    timeout /t 2 >nul
)

REM Copier le WAR
echo.
echo Copie du WAR dans TomEE...
copy /Y target\ecommerce-tp.war "%TOMEE_HOME%\webapps\" >nul

if %errorlevel% neq 0 (
    echo Erreur lors de la copie du WAR !
    exit /b 1
)

echo WAR copie avec succes !

REM Vérifier la configuration
if not exist "%TOMEE_HOME%\conf\resources.xml" (
    echo.
    echo ATTENTION : DataSource MySQL non configuree !
    echo    Copiez tomee-resources.xml dans %TOMEE_HOME%\conf\
    echo    Ou ajoutez la configuration dans tomee.xml
)

echo.
echo =========================================
echo   Deploiement termine !
echo =========================================
echo.
echo Pour demarrer TomEE :
echo   cd %TOMEE_HOME%\bin
echo   catalina.bat run
echo.
echo Application disponible sur :
echo   http://localhost:8080/ecommerce-tp/commandes
echo.

pause
