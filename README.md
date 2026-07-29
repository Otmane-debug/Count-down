![alt text](https://github.com/Otmane-debug/Count-down/blob/main/App.png)

# ⏱️ Countdown Timer

Une application de compte à rebours moderne avec interface graphique, reprise automatique après redémarrage et lancement au démarrage de Windows.

## 📋 Caractéristiques

- **Compte à rebours personnalisable** : Jours, heures, minutes et secondes
- **Interface élégante** : Design moderne avec thème sombre
- **Pause/Reprendre** : Mettez en pause et reprenez le countdown à volonté
- **Sauvegarde automatique** : L'état du countdown est sauvegardé chaque seconde
- **Reprise après redémarrage** : Le countdown continue automatiquement même après fermeture/redémarrage
- **Compensation de temps** : Le temps écoulé pendant l'arrêt est automatiquement compensé
- **Victoire animée** : Affiche un GIF de célébration à la fin du compte à rebours
- **Lancement automatique** : L'application se lance au démarrage de votre session Windows
- **Affichage de l'heure actuelle** : L'heure et la date du système sont affichées en temps réel

## 🚀 Installation

### Prérequis

- **Python 3.x** (testé avec Python 3.13)
- **Windows 10/11**

### Étapes d'installation

1. **Ouvrir le dossier du projet**
   ```
   cd "Count down"
   ```

2. **Exécuter le fichier d'installation**
   ```
   build_exe.bat
   ```

   Ce script fera automatiquement :
   - ✅ Installation des dépendances Python (requirements.txt)
   - ✅ Création de l'exécutable standalone
   - ✅ Configuration du lancement automatique au démarrage Windows

3. **L'application sera disponible dans le dossier `dist/`**

## 📁 Structure du projet

```
Count down/
├── Code.py                    # Code source Python principal
├── build_exe.bat              # Script d'installation et compilation
├── Countdown Timer.spec       # Configuration PyInstaller
├── countdown_config.json      # Fichier de configuration (généré automatiquement)
├── requirements.txt           # Dépendances Python
├── README.md                  # Ce fichier
├── icon.ico                   # Icône de l'application
├── victory.gif                # GIF de victoire
└── build/                     # Fichiers de compilation (généré)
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

### Lancement automatique

Pour **désactiver** le lancement automatique :
1. Ouvrez les **Paramètres Windows**
2. Allez à **Applications** → **Démarrage**
3. Désactivez **Countdown Timer**

Pour **réactiver** : relancez `build_exe.bat`

## 🐛 Dépannage

### L'application ne se lance pas au démarrage

- Vérifiez que `build_exe.bat` a été exécuté avec succès
- Vérifiez les Paramètres Windows → Applications → Démarrage
- Vérifiez que le fichier `Countdown Timer.exe` existe dans le dossier `dist/`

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
| `build_exe.bat` | Installation et compilation |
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

1. Vérifiez que Python 3.x et les dépendances sont installés
2. Assurez-vous que tous les fichiers sont présents
3. Relancez `build_exe.bat` pour réinstaller complètement

---

**Créé le** : 24/02/2026
**Par**: Otmane Sajid
**Dernière mise à jour** : 24/02/2026  
**Version** : 1.0
