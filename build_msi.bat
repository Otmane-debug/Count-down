@echo off
REM Script de build MSI - Countdown Timer
REM Ce script simplifié crée un MSI pour soumission à Microsoft Store

setlocal enabledelayedexpansion

echo.
echo ========================================
echo Build MSI - Countdown Timer
echo ========================================
echo.

REM Vérifier les fichiers requis
if not exist "Code.py" (
    echo Erreur: Code.py non trouvé
    pause
    exit /b 1
)

if not exist "icon.ico" (
    echo Avertissement: icon.ico non trouvé
)

REM Étape 1: Installer les dépendances Python
echo [1] Installation des dependances Python...
pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo Erreur lors de l'installation des dependances
    pause
    exit /b 1
)

REM Étape 2: Créer l'exécutable
echo.
echo [2] Creation de l'executable avec PyInstaller...
pyinstaller --onefile --windowed --icon=icon.ico --add-data "victory.gif;." --name "Countdown Timer" Code.py --distpath "./dist" --specpath "./build" --workpath "./build"

if not exist "dist\Countdown Timer.exe" (
    echo Erreur: Impossible de creer l'executable
    pause
    exit /b 1
)

echo Executable cree avec succes!

REM Étape 3: Vérifier WiX Toolset
echo.
echo [3] Verification de WiX Toolset...
where light.exe >nul 2>&1
if %errorlevel% neq 0 (
    REM Chercher WiX manuellement
    set "WIXPATH="
    
    if exist "C:\Program Files\WiX Toolset v3.14\bin\candle.exe" (
        set "WIXPATH=C:\Program Files\WiX Toolset v3.14\bin"
    ) else if exist "C:\Program Files\WiX Toolset v3.13\bin\candle.exe" (
        set "WIXPATH=C:\Program Files\WiX Toolset v3.13\bin"
    ) else if exist "C:\Program Files\WiX Toolset v3.12\bin\candle.exe" (
        set "WIXPATH=C:\Program Files\WiX Toolset v3.12\bin"
    ) else if exist "C:\Program Files\WiX Toolset v3.11\bin\candle.exe" (
        set "WIXPATH=C:\Program Files\WiX Toolset v3.11\bin"
    ) else if exist "C:\Program Files (x86)\WiX Toolset v3.14\bin\candle.exe" (
        set "WIXPATH=C:\Program Files (x86)\WiX Toolset v3.14\bin"
    ) else if exist "C:\Program Files (x86)\WiX Toolset v3.13\bin\candle.exe" (
        set "WIXPATH=C:\Program Files (x86)\WiX Toolset v3.13\bin"
    ) else if exist "C:\Program Files (x86)\WiX Toolset v3.12\bin\candle.exe" (
        set "WIXPATH=C:\Program Files (x86)\WiX Toolset v3.12\bin"
    ) else if exist "C:\Program Files (x86)\WiX Toolset v3.11\bin\candle.exe" (
        set "WIXPATH=C:\Program Files (x86)\WiX Toolset v3.11\bin"
    )
    
    if "!WIXPATH!"=="" (
        echo.
        echo ATTENTION: WiX Toolset n'a pas pu etre localise
        echo.
        echo Pour installer WiX Toolset:
        echo 1. Allez sur: https://github.com/wixtoolset/wix3/releases
        echo 2. Telecharger et installer le dernier ".exe"
        echo 3. Relancez ce script
        echo.
        echo Ou utilisez PowerShell:
        echo   .\build_msi.ps1 -InstallWiX
        echo.
        pause
        exit /b 1
    ) else (
        echo WiX Toolset trouve: !WIXPATH!
        set "PATH=!WIXPATH!;!PATH!"
    )
)

REM Étape 4: Compiler le WiX
echo.
echo [4] Compilation du fichier WiX...

if not exist "msi_build" mkdir "msi_build"

candle.exe -o "msi_build\obj.wixobj" "Countdown Timer.wxs"
if %errorlevel% neq 0 (
    echo Erreur: Impossible de compiler le fichier WiX
    pause
    exit /b 1
)

REM Étape 5: Lier les fichiers
echo.
echo [5] Liaison des fichiers...
light.exe -o "Countdown Timer.msi" -pdbout "msi_build\Countdown Timer.wixpdb" "msi_build\obj.wixobj"

if %errorlevel% neq 0 (
    echo Erreur: Impossible de creer le MSI
    pause
    exit /b 1
)

REM Étape 6: Afficher le résumé
echo.
echo ========================================
echo BUILD REUSSI!
echo ========================================
echo.
echo Fichier MSI: Countdown Timer.msi
echo Dossier EXE: dist\
echo.
echo Prochaines etapes:
echo 1. Ouvrez Microsoft Partner Center
echo 2. Creez une nouvelle soumission
echo 3. Telechargez le fichier MSI
echo 4. Completer les details de l'application
echo.
echo Documentation: Voir MICROSOFT_STORE_GUIDE.md
echo.
pause
