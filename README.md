# ⏱️ Countdown Timer
![alt text]([chrome-capture-2023-6-4.png](https://github.com/Otmane-debug/Count-down/blob/main/images/App.png))
Une application de compte à rebours moderne avec interface graphique et reprise automatique après redémarrage.

## 📋 Caractéristiques

- **Compte à rebours personnalisable** : Jours, heures, minutes et secondes
- **Interface élégante** : Design moderne avec thème sombre
- **Pause/Reprendre** : Mettez en pause et reprenez le countdown à volonté
- **Sauvegarde automatique** : L'état du countdown est sauvegardé chaque seconde
- **Reprise après redémarrage** : Le countdown continue automatiquement même après fermeture/redémarrage
- **Compensation de temps** : Le temps écoulé pendant l'arrêt est automatiquement compensé
- **Victoire animée** : Affiche un GIF de célébration à la fin du compte à rebours
- **Affichage de l'heure actuelle** : L'heure et la date du système sont affichées en temps réel

## 🚀 Installation

### Prérequis

- **Windows 10/11**
- Aucun prérequis manuel : Python est détecté et installé automatiquement si nécessaire.

### Étapes d'installation

1. **Double-cliquer sur `build_exe.bat`** (ou directement sur `build_exe.vbs` pour un lancement sans le moindre flash de terminal)

   Une fenêtre graphique s'ouvre et effectue automatiquement, avec une barre de progression :
   - ✅ Vérification / installation silencieuse de Python si absent
   - ✅ Installation des dépendances Python (`requirements.txt`)
   - ✅ Création de l'exécutable standalone (`dist/Countdown Timer.exe`)
   - ✅ Création d'un raccourci **"Countdown Timer"** sur le Bureau

2. **Une fois terminé**, cliquez sur "Lancer l'application" dans la fenêtre d'installation, ou utilisez le raccourci créé sur le Bureau.

En cas d'erreur à n'importe quelle étape, une fenêtre de message s'affiche avec la cause et, si besoin, le chemin d'un fichier log détaillé (`build_logs/`).

### Désinstallation

Exécutez `uninstall.bat` : il ferme l'application si elle tourne, supprime le raccourci Bureau et le dossier `dist/` (après confirmation).

## 📁 Structure du projet

```
Count-down-main/
├── Code.py                    # Code source Python principal
├── build_exe.bat              # Point d'entree : lance l'installeur GUI
├── build_exe.vbs              # Lance build_gui.ps1 sans aucune fenetre console
├── build_gui.ps1              # Logique d'installation (Python, pip, PyInstaller, raccourci)
├── uninstall.bat              # Desinstallation (raccourci + dossier dist)
├── countdown_config.json      # Fichier de configuration (généré automatiquement)
├── requirements.txt           # Dépendances Python
├── README.md                  # Ce fichier
├── icon.ico                   # Icône de l'application
├── victory.gif                # GIF de victoire
└── dist/                      # Executable genere (build_exe.bat)
```

## 🎮 Utilisation

### Au démarrage
L'application se lance automatiquement au démarrage de Windows (si installée via `build_exe.bat`)

### Interface principale

1. **Saisie du temps** (Jour, Heure, Minute, Seconde)
   - Utilisez les champs de saisie pour définir la durée du compte à rebours

2. **Boutons**
   - **Commencer** : Lance le countdown
   - **Pause** : Met en pause / reprend le countdown
   - **Réinitialiser** : Réinitialise le compteur à zéro

3. **Affichage**
   - Format : `JJ:HH:MM:SS`
   - Exemple : `00:05:30:45` = 5 heures, 30 minutes, 45 secondes

## 📦 Dépendances

Les dépendances sont listées dans `requirements.txt` :

```
Pillow>=10.0.0          # Traitement d'images et GIF
pyinstaller>=6.0.0      # Création d'exécutable
```

## ⚙️ Configuration

### Fichier de configuration (`countdown_config.json`)

Ce fichier est généré automatiquement et contient :
```json
{
  "remaining_seconds": 8639871,
  "countdown_running": true,
  "last_saved": "2026-02-23T18:20:25.868251"
}
```

- **remaining_seconds** : Nombre de secondes restantes
- **countdown_running** : Statut du countdown (true/false)
- **last_saved** : Timestamp du dernier enregistrement

## 🐛 Dépannage

### Une fenêtre d'erreur apparaît pendant l'installation

- Le message indique la cause et, si disponible, le chemin d'un log détaillé dans `build_logs/`
- Relancez `build_exe.bat` après avoir corrigé le problème (ex. connexion internet pour le téléchargement de Python)

### Le raccourci Bureau ne fonctionne pas

- Vérifiez que le fichier `Countdown Timer.exe` existe dans le dossier `dist/`
- Relancez `build_exe.bat` pour régénérer le raccourci

### Le GIF de victoire n'apparaît pas

- Assurez-vous que le fichier `victory.gif` est présent dans le dossier du projet
- L'application téléchargera automatiquement un GIF depuis Internet en cas d'absence

### Le countdown reprend avec du retard

- Cela ne devrait plus se produire (corrigé)
- Le temps d'arrêt est maintenant automatiquement compensé

## 📝 Fichiers importants

| Fichier | Description |
|---------|-------------|
| `Code.py` | Code source Python |
| `build_exe.bat` / `build_exe.vbs` / `build_gui.ps1` | Installation (GUI) et compilation |
| `uninstall.bat` | Désinstallation |
| `requirements.txt` | Dépendances Python |
| `countdown_config.json` | Configuration sauvegardée |
| `victory.gif` | Animation victoire |
| `icon.ico` | Icône application |

## 🔄 Mise à jour

Pour mettre à jour l'application :

1. Modifiez le fichier `Code.py` selon vos besoins
2. Relancez `build_exe.bat` pour recréer l'exécutable

## 📄 Licence

Utilisation personnelle

## 🙋 Support

Si vous rencontrez un problème :

1. Vérifiez votre connexion internet (nécessaire si Python doit être installé)
2. Assurez-vous que tous les fichiers du projet sont présents
3. Relancez `build_exe.bat` pour réinstaller complètement

---

**Créé le** : 24/02/2026
**Par**: Otmane Sajid
**Dernière mise à jour** : 23/08/2026
**Version** : 2.0
