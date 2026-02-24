# 📦 Guide de création du MSI pour Microsoft Store

## 🚀 Démarrage rapide

### Option 1: PowerShell (Recommandée - Automatique)

```powershell
# Première fois uniquement (installe WiX Toolset)
.\build_msi.ps1 -InstallWiX

# Les fois suivantes
.\build_msi.ps1
```

### Option 2: Batch (Simple)

```batch
build_msi.bat
```

## 📋 Ce qui est inclus

### Fichiers créés:

1. **build_msi.ps1** - Script PowerShell complet pour créer le MSI
   - Vérifie les prérequis
   - Installe les dépendances
   - Crée l'EXE avec PyInstaller
   - Compile le MSI avec WiX

2. **build_msi.bat** - Version Batch simplifiée du script
   - Idéale si vous préférez un fichier .bat
   - Même flux que PowerShell

3. **Countdown Timer.wxs** - Configuration WiX pour le MSI
   - Définit la structure du package
   - Configure les raccourcis et installations
   - Gère la licence et les fichiers

4. **msi_config.json** - Configuration de l'application
   - Métadonnées pour Microsoft Store
   - Informations sur les fonctionnalités
   - Exigences système

5. **LICENSE.txt** - Accord de licence
   - Requis pour Microsoft Store
   - Conditions d'utilisation standard

6. **MICROSOFT_STORE_GUIDE.md** - Guide complet de soumission
   - Instructions pas à pas
   - Conseils et astuces
   - Checklist de soumission

## ⚙️ Installation de WiX Toolset

WiX Toolset est requis pour créer le MSI. Il existe plusieurs façons de l'installer:

### Mode 1: Automatique (PowerShell)
```powershell
.\build_msi.ps1 -InstallWiX
```

### Mode 2: Manuel
1. Allez sur: https://github.com/wixtoolset/wix3/releases
2. Téléchargez le dernier `wix3xx.exe`
3. Lancez l'installeur et suivez les instructions
4. Redémarrez votre terminal

### Mode 3: Chocolatey
```powershell
choco install wix
```

## 🔧 Configuration avant la création du MSI

Avant de créer votre MSI pour Microsoft Store, modifiez:

### 1. msi_config.json
```json
{
  "application": {
    "publisher": "Votre nom ou entreprise",
    "homepage": "Votre site web",
    "supportUrl": "Votre email de support"
  }
}
```

### 2. Countdown Timer.wxs (optionnel)
```xml
<Product ... Manufacturer="YourCompany" ...>
<!-- Remplacez YourCompany par votre nom -->
</Product>
```

### 3. Présentez un icon.ico professionnel
- Taille: 256x256 ou plus
- Format: ICO
- Nommez-le: `icon.ico`

## 📦 Création du MSI

### Étape 1: Ouvrez PowerShell
```powershell
cd "C:\Users\otman\Documents\Count down"
```

### Étape 2: Lancez le build
```powershell
.\build_msi.ps1
```

### Étape 3: Attendez la création
Le script va:
- ✅ Installer les dépendances Python
- ✅ Créer l'EXE avec PyInstaller
- ✅ Compiler les fichiers WiX
- ✅ Générer le MSI

### Étape 4: Résultat
Vous aurez:
- `Countdown Timer.msi` - Votre installeur Microsoft Store
- `dist/Countdown Timer.exe` - L'exécutable standalone
- `msi_build/` - Fichiers intermédiaires

## ✅ Test de l'installeur

Avant de soumettre à Microsoft:

```powershell
# Installation
msiexec /i "Countdown Timer.msi"

# Vérifiez:
# ✓ L'application s'installe correctement
# ✓ Les raccourcis apparaissent
# ✓ L'application se lance
# ✓ Les fonctionnalités marchent

# Désinstallation
msiexec /x "Countdown Timer.msi"

# Vérifiez:
# ✓ L'application est complètement supprimée
# ✓ Les fichiers sont nettoyés
```

## 📤 Soumission à Microsoft Store

### 1. Créez un compte Partner Center
- https://partner.microsoft.com/
- Frais: $19 (une fois)

### 2. Préparez les informations
- ✅ Description de l'app
- ✅ Screenshots (1920x1080)
- ✅ Politique de confidentialité
- ✅ Conditions d'utilisation

### 3. Téléchargez le MSI
- Allez à "Créer un produit"
- Type: Application Desktop  
- Sélectionnez votre MSI
- Complétez les métadonnées

### 4. Soumettez pour révision
- Démarrez le test Microsoft
- Durée: 2-10 jours
- Vous recevrez une notification

### 5. Publication
Une fois approuvé, votre application sera visible dans Microsoft Store!

## 🔒 Signature de code (Optionnel)

Pour une sécurité accrue, signez votre MSI:

```powershell
# Téléchargez un certificat Authenticode
# Ensuite, signez:
signtool.exe sign /f "certificate.pfx" /p "password" `
  /t "http://timestamp.digicert.com" "Countdown Timer.msi"
```

## 📝 Fichiers de documentation

- **PRIVACY_POLICY.md** - Politique de confidentialité
- **LICENSE.txt** - Accord de licence
- **MICROSOFT_STORE_GUIDE.md** - Guide détaillé de soumission
- **msi_config.json** - Configuration de l'app
- **README.md** - Documentation générale de l'app

## 🆘 Dépannage

### "candle.exe not found"
WiX Toolset n'est pas installé ou n'est pas dans le PATH.
```powershell
.\build_msi.ps1 -InstallWiX
```

### "PyInstaller not found"
Installez PyInstaller:
```powershell
pip install PyInstaller
```

### "Victory.gif not found"
Le fichier `victory.gif` doit être dans le répertoire courant.

### Erreur de compilation WiX
Vérifiez que `Countdown Timer.wxs` existe et est valide.

## 📞 Besoin d'aide?

- Microsoft Store Partner Center: https://partner.microsoft.com/support
- WiX Documentation: https://wixtoolset.org/docs/
- PyInstaller Docs: https://pyinstaller.org/

## 🎉 Succès!

Une fois publié sur Microsoft Store, votre app sera:
- ✅ Disponible pour 3 milliards d'utilisateurs Windows
- ✅ Listée dans Microsoft Store
- ✅ Facile à installer et mettre à jour
- ✅ Vérifiée par Microsoft

Félicitations! 🚀
