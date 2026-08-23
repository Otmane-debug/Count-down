@echo off
setlocal EnableDelayedExpansion

echo ============================================
echo   Countdown Timer - Desinstallation
echo ============================================
echo.

set "DESKTOP_SHORTCUT=%USERPROFILE%\Desktop\Countdown Timer.lnk"
set "STARTUP_SHORTCUT=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\Countdown Timer.lnk"

echo Cette operation va :
echo   - Fermer l'application si elle est en cours d'execution
echo   - Supprimer le raccourci du Bureau
echo   - Supprimer le raccourci de demarrage automatique (s'il existe)
echo   - Supprimer le dossier 'dist' (executable + donnees de l'application)
echo   - Supprimer les fichiers temporaires de build ('build', '*.spec')
echo.
set /p "CONFIRM=Voulez-vous continuer ? (O/N) : "
if /i not "%CONFIRM%"=="O" (
    echo.
    echo Desinstallation annulee.
    pause
    exit /b 0
)
echo.

REM Fermer l'application si elle est en cours d'execution
taskkill /f /im "Countdown Timer.exe" >nul 2>&1

REM Supprimer les raccourcis
if exist "%DESKTOP_SHORTCUT%" (
    del "%DESKTOP_SHORTCUT%"
    echo Raccourci Bureau supprime.
) else (
    echo Aucun raccourci Bureau trouve.
)

if exist "%STARTUP_SHORTCUT%" (
    del "%STARTUP_SHORTCUT%"
    echo Raccourci de demarrage supprime.
)

REM Supprimer le dossier dist (executable + donnees/config de l'application)
if exist "%~dp0dist" (
    rmdir /s /q "%~dp0dist"
    echo Dossier 'dist' supprime.
) else (
    echo Aucun dossier 'dist' trouve.
)

REM Supprimer les fichiers temporaires generes par PyInstaller
if exist "%~dp0build" (
    rmdir /s /q "%~dp0build"
)
for %%F in ("%~dp0*.spec") do (
    del "%%F"
)

echo.
echo Countdown Timer a ete desinstalle avec succes.
pause
