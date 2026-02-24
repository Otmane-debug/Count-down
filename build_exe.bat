@echo off
echo Installation des dépendances...
pip install -r requirements.txt

echo.
echo Création de l'executable...
pyinstaller --onefile --windowed --icon=icon.ico --add-data "victory.gif;." --name "Countdown Timer" Code.py

echo.
echo Installation de l'application au démarrage...

REM Définir les chemins
set "APPDATA_SHORTCUT=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\Countdown Timer.lnk"
set "EXE_PATH=%CD%\dist\Countdown Timer.exe"

REM Créer un script VBScript pour générer le raccourci
set "VBSCRIPT_PATH=%TEMP%\create_shortcut.vbs"

(
echo Set objShell = CreateObject("WScript.Shell"^)
echo Set objShortcut = objShell.CreateShortcut("%APPDATA_SHORTCUT%"^)
echo objShortcut.TargetPath = "%EXE_PATH%"
echo objShortcut.WorkingDirectory = "%CD%\dist"
echo objShortcut.IconLocation = "%EXE_PATH%"
echo objShortcut.Save
) > "%VBSCRIPT_PATH%"

REM Exécuter le script VBScript
cscript.exe "%VBSCRIPT_PATH%"

REM Supprimer le script temporaire
del "%VBSCRIPT_PATH%"

echo.
echo Terminé! L'executable se trouve dans le dossier 'dist'
echo L'application se lancera automatiquement au démarrage de votre session
pause
