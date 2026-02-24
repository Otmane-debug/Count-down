# Script de build MSI pour Countdown Timer
# Ce script crée un installeur MSI professionnel pour Microsoft Store

param(
    [switch]$InstallWiX = $false
)

$ErrorActionPreference = "Stop"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Build MSI - Countdown Timer" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Vérifier si WiX Toolset est installé
function Test-WiXInstalled {
    try {
        $wixPath = Get-Command light.exe -ErrorAction SilentlyContinue
        return $null -ne $wixPath
    }
    catch {
        return $false
    }
}

# Installer WiX Toolset
function Install-WiX {
    Write-Host "Installation de WiX Toolset..." -ForegroundColor Yellow
    
    # Télécharger le dernier WiX Toolset
    $wixUrl = "https://github.com/wixtoolset/wix3/releases/download/wix3112rtm/wix311.exe"
    $wixInstaller = "$env:TEMP\wix311.exe"
    
    Write-Host "Téléchargement de WiX Toolset..."
    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        Invoke-WebRequest -Uri $wixUrl -OutFile $wixInstaller -UseBasicParsing
        
        Write-Host "Lancement de l'installeur WiX..."
        Start-Process $wixInstaller -Wait
        
        Remove-Item $wixInstaller -Force
        Write-Host "WiX Toolset installé avec succès!" -ForegroundColor Green
    }
    catch {
        Write-Host "Erreur lors de l'installation de WiX: $_" -ForegroundColor Red
        Write-Host "Vous pouvez télécharger WiX manuellement: $wixUrl" -ForegroundColor Yellow
        exit 1
    }
}

# Étape 1: Vérifier les prérequis
Write-Host "[1] Vérification des prérequis..." -ForegroundColor Cyan

if (-not (Test-Path "Code.py")) {
    Write-Host "Erreur: Code.py non trouvé" -ForegroundColor Red
    exit 1
}

if (-not (Test-Path "icon.ico")) {
    Write-Host "Avertissement: icon.ico non trouvé. L'ICO par défaut sera utilisé." -ForegroundColor Yellow
}

# Vérifier WiX
if (-not (Test-WiXInstalled)) {
    Write-Host "WiX Toolset n'est pas installé" -ForegroundColor Yellow
    if ($InstallWiX) {
        Install-WiX
    }
    else {
        Write-Host "Utilisez: .\build_msi.ps1 -InstallWiX" -ForegroundColor Yellow
        exit 1
    }
}

# Trouver le chemin de WiX
$wixPath = Get-Command light.exe -ErrorAction SilentlyContinue
if ($null -eq $wixPath) {
    # Chercher manuellement
    $wixDirs = @(
        "C:\Program Files\WiX Toolset v3.14\bin",
        "C:\Program Files\WiX Toolset v3.13\bin",
        "C:\Program Files\WiX Toolset v3.12\bin",
        "C:\Program Files\WiX Toolset v3.11\bin",
        "C:\Program Files (x86)\WiX Toolset v3.14\bin",
        "C:\Program Files (x86)\WiX Toolset v3.13\bin",
        "C:\Program Files (x86)\WiX Toolset v3.12\bin",
        "C:\Program Files (x86)\WiX Toolset v3.11\bin"
    )
    
    $wixFound = $false
    foreach ($dir in $wixDirs) {
        if (Test-Path $dir) {
            $env:Path += ";$dir"
            $wixFound = $true
            Write-Host "WiX Toolset trouvé: $dir" -ForegroundColor Green
            break
        }
    }
    
    if (-not $wixFound) {
        Write-Host "WiX Toolset n'a pas pu être localisé automatiquement" -ForegroundColor Red
        Write-Host "Essayez: .\build_msi.ps1 -InstallWiX" -ForegroundColor Yellow
        exit 1
    }
}

# Étape 2: Installer les dépendances Python
Write-Host "[2] Installation des dépendances Python..." -ForegroundColor Cyan
pip install -r requirements.txt

# Étape 3: Créer l'exécutable EXE
Write-Host "[3] Création de l'exécutable avec PyInstaller..." -ForegroundColor Cyan
pyinstaller --onefile --windowed --icon=icon.ico --add-data "victory.gif;." --name "Countdown Timer" Code.py --distpath "./dist" --specpath "./build" --workpath "./build"

if (-not (Test-Path "dist\Countdown Timer.exe")) {
    Write-Host "Erreur: Impossible de créer l'exécutable" -ForegroundColor Red
    exit 1
}

Write-Host "Exécutable créé avec succès!" -ForegroundColor Green

# Étape 4: Créer le dossier pour le MSI
Write-Host "[4] Préparation des fichiers pour le MSI..." -ForegroundColor Cyan
$msiDir = "msi_build"
if (Test-Path $msiDir) {
    Remove-Item $msiDir -Recurse -Force
}
New-Item -ItemType Directory -Path $msiDir | Out-Null

# Étape 5: Compiler le fichier WiX
Write-Host "[5] Compilation du fichier WiX..." -ForegroundColor Cyan

# Générer un GUID unique pour le produit
$guid = [System.Guid]::NewGuid().ToString()

# Remplacer le GUID dans le fichier WiX
$wxsContent = Get-Content "Countdown Timer.wxs"
$wxsContent = $wxsContent -replace "PUT-GUID-HERE", $guid
Set-Content "$msiDir\Countdown Timer.wxs" $wxsContent

# Compiler le WiX
$wixObjFile = "$msiDir\obj.wixobj"
$wixPdbFile = "$msiDir\Countdown Timer.wixpdb"
$msiFile = "Countdown Timer.msi"

# Étape compilation
Write-Host "Compilation du fichier object WiX..." -ForegroundColor Gray
candle.exe -o "$wixObjFile" "$msiDir\Countdown Timer.wxs"

if (-not (Test-Path $wixObjFile)) {
    Write-Host "Erreur: Impossible de compiler le fichier WiX" -ForegroundColor Red
    exit 1
}

# Lier les fichiers
Write-Host "Liaison des fichiers WiX..." -ForegroundColor Gray
light.exe -o "$msiFile" -pdbout "$wixPdbFile" "$wixObjFile"

if (-not (Test-Path $msiFile)) {
    Write-Host "Erreur: Impossible de créer le MSI" -ForegroundColor Red
    exit 1
}

# Étape 6: Résumé
Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "MSI créé avec succès!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Fichier MSI: $msiFile" -ForegroundColor Cyan
Write-Host "Dossier EXE: dist\" -ForegroundColor Cyan
Write-Host ""
Write-Host "Pour soumettre à Microsoft Store:" -ForegroundColor Yellow
Write-Host "1. Ouvrez Microsoft Partner Center"
Write-Host "2. Créez une nouvelle soumission"
Write-Host "3. Téléchargez le fichier MSI"
Write-Host "4. Complétez les détails de l'application"
Write-Host ""
Write-Host "Informations du package:" -ForegroundColor Yellow
Write-Host "  - GUID de produit: $guid"
Write-Host "  - Chemin du fichier: $(Get-Item $msiFile | Select-Object -ExpandProperty FullName)"
Write-Host ""
