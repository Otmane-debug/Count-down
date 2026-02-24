# Guide de Soumission à Microsoft Store Partner Center

## 📋 Prérequis

Avant de soumettre votre application MSI à Microsoft Store, assurez-vous d'avoir:

1. **Compte Microsoft Store Partner Center**
   - Créez un compte sur https://partner.microsoft.com/en-us/dashboard/microsoftstore/overview
   - Frais d'inscription: $19 (une fois)

2. **Certificat de signature de code**
   - Certificat Authenticode de Microsoft ou d'une autorité de signature reconnue
   - Recommandé pour les applications distribuées publiquement

3. **Documentation obligatoire**
   - ✅ Privacy Policy (PRIVACY_POLICY.md)
   - ✅ License Agreement (LICENSE.txt)
   - ✅ Support/Contact information

## 🔨 Générer le fichier MSI

### Option 1: Utiliser PowerShell (Recommandé)

```powershell
# Première fois: installer WiX Toolset
.\build_msi.ps1 -InstallWiX

# Compilations ultérieures
.\build_msi.ps1
```

### Option 2: Build manuel avec WiX Toolset

```powershell
# 1. Créer l'exécutable
pyinstaller --onefile --windowed --icon=icon.ico --add-data "victory.gif;." --name "Countdown Timer" Code.py

# 2. Compiler le WiX
candle.exe "Countdown Timer.wxs" -o obj.wixobj

# 3. Lier les fichiers
light.exe -o "Countdown Timer.msi" -ext WixUIExtension obj.wixobj
```

## 📤 Soumettre à Microsoft Store

### Étapes dans Partner Center:

1. **Allez à Microsoft Store > Voir tous les produits**
2. **Cliquez sur "Créer un produit"**
3. **Sélectionnez le type: "Application Desktop"**

### Informations requises:

#### 1. Informations de base
- **Nom du produit**: Countdown Timer
- **Description**: Une application de compte à rebours moderne avec interface graphique
- **Catégorie**: Productivité ou Utilitaires

#### 2. Properties
- **Version**: 1.0.0.0
- **Architecture**: x64 (ou x86 selon votre build)
- **Langue**: Français/English selon vos besoins

#### 3. Classifications de contenu
- Sélectionnez les classificateurs appropriés
- Pour Countdown Timer: Généralement "General"

#### 4. Informations de système d'exploitation
- **Versions Windows supportées**: Windows 10/11 (version 1909 ou ultérieure)
- **Architectures**: x64, x86

#### 5. Fichiers du package
- **Téléchargez**: Countdown Timer.msi
- **Fichier de certificat** (optionnel si déjà signé)

#### 6. Détails de l'application

**Description de la liste**:
```
Une application de compte à rebours personnalisable avec une interface moderne 
et élégante. Parfait pour les projets, les tâches ou tout ce qui nécessite 
un décompte du temps.

Caractéristiques:
- Compte à rebours personnalisable (jours, heures, minutes, secondes)
- Interface élégante avec thème sombre
- Pause et reprise du compte à rebours
- Sauvegarde automatique
- Reprise après redémarrage
- Affichage de l'heure actuelle en temps réel
```

**Notes de publication**:
```
Version 1.0.0
- Lancement initial
- Application complète avec interface GUI
- Sauvegarde et récupération automatiques
```

#### 7. Captures d'écran et images

Téléchargez:
- **Logo d'application**: 300x300 px (PNG optionnel)
- **Capture d'écran**: Minimum 1, maximum 9 (1920x1080 recommandé)

#### 8. Politique de confidentialité et termes

- **URL de politique de confidentialité**: Lien vers PRIVACY_POLICY.md
- **URL de termes juridiques**: Lien vers LICENSE.txt
- **Site web du support**: Votre GitHub ou autre

#### 9. Informations de contact

- **Support**: Adresse email
- **Développeur**: Votre nom/organisation
- **Site web**: URL optionnelle

## 🔒 Signature de code (Optionnel mais recommandé)

Pour signer votre MSI avec un certificat Authenticode:

```powershell
# Avec un certificat PFX
signtool.exe sign /f "certificate.pfx" /p "password" /t "http://timestamp.digicert.com" "Countdown Timer.msi"

# Ou avec un certificat installé dans le magasin
signtool.exe sign /sha1 "thumbprint" /t "http://timestamp.digicert.com" "Countdown Timer.msi"
```

## ⚠️ Exigences de conformité Microsoft

Votre application doit:

- ✅ Respecter les Politiques d'applications Microsoft Store
- ✅ Ne pas contenir de logiciels malveillants
- ✅ Être performante et stable
- ✅ Avoir une interface utilisateur claire
- ✅ Inclure les informations d'accessibilité
- ✅ Fonction correctement sur Windows 10/11

## 📝 Checklist de soumission

- [ ] Fichier MSI créé et testé
- [ ] Certificat Authenticode obtenu (optionnel)
- [ ] Privacy Policy finalisée
- [ ] License Agreement prêt
- [ ] Captures d'écran prêtes (1920x1080)
- [ ] Application testée sur Windows 10 et 11
- [ ] Pas d'erreurs dans l'installeur
- [ ] Métadonnées complètes
- [ ] Contact de support disponible

## 🧪 Test de l'installeur MSI

Avant soumission, testez:

```powershell
# Install
msiexec /i "Countdown Timer.msi"

# Vérifier l'installation complète
# Vérifier les raccourcis
# Tester la suppression
msiexec /x "Countdown Timer.msi"
```

## 📞 Support Microsoft

- **Aide des développeurs**: https://developer.microsoft.com/en-us/windows/
- **Centre de partenaires**: https://partner.microsoft.com/
- **Forum des développeurs**: https://social.msdn.microsoft.com/Forums/

## 🎉 Après la soumission

1. **Révision**: 2-5 jours habituellement
2. **Certification**: Peut prendre jusqu'à 10 jours
3. **Publication**: Visible dans Microsoft Store une fois approuvé

Good luck! 🚀
