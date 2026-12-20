# MHF Linux & Steam Deck Installer

A lightweight, dependency-free Bash script to configure the official **Monster Hunter Frontier** launcher (`mhf.exe`) and **Erupe private servers** (Renewal, MezeLounge, self-hosted) on Linux and Steam Deck with modern Proton / Wine versions.

Un script Bash léger et sans dépendance pour configurer le launcher officiel de **Monster Hunter Frontier** (`mhf.exe`) et les **serveurs privés Erupe** (Renewal, MezeLounge, auto-hébergés) sur Linux et Steam Deck avec les versions récentes de Proton / Wine.

---

<details>
<summary>🇬🇧 <b>English</b></summary>

### What does this script do?

Getting the official *Monster Hunter Frontier* launcher (`mhf.exe`) running cleanly on Linux usually requires several manual steps—and recent Proton versions (Proton 9, 10, 11 / GE-Proton) often trigger an **HTTP 403 Forbidden** or **blank white launcher screen** because Wine Gecko tries to load `winehq.org` or expired domains before connecting.

This single script automates the entire Linux environment setup:
1. **Network & Server Routing (`/etc/hosts`):** Maps `erupe.custom` and `zerulight.cc` to the server IP (defaults to Renewal's `152.53.209.191`, or any custom server IP passed as an argument) and flushes the DNS cache.
2. **Japanese Locale Setup (`ja_JP.UTF-8`):** Checks and generates the Japanese system locale automatically across Fedora (`dnf`), Ubuntu/Mint (`apt`), and Arch (`pacman`).
3. **Wine / Proton Prefix Patching:** Opens a folder picker to select your game prefix (with automatic `/pfx` detection for Steam and Heroic) and sets the embedded browser `Start Page` in the registry so the official launcher loads cleanly every time.

---

### Quick Start

#### 1. Create your game prefix first
1. Download the pre-patched game client from your Erupe private server (e.g., **Renewal**, **MezeLounge**, or your own server).
2. Add **`mhf.exe`** (not `mhfz.exe`) as a non-Steam game in **Steam**, or sideload it in **Heroic Games Launcher** / **Lutris**.
3. Launch the game **once** (even if it shows HTTP 403 or a blank screen) so your launcher generates the Wine/Proton prefix folder, then close it.

#### 2. Run the setup script
Download `mhf-linux-installer.sh` and run it in your terminal:

```bash
chmod +x mhf-linux-installer.sh
./mhf-linux-installer.sh
```

*(Optional: To configure a custom Erupe server IP instead of the default `152.53.209.191`, pass it as an argument: `./mhf-linux-installer.sh YOUR_SERVER_IP`)*

When the folder picker opens (`kdialog` or `zenity`), select your game's **prefix folder**:

| Launcher | Default Prefix Location | Tip to find it |
| :--- | :--- | :--- |
| **Steam / Steam Deck** | `~/.local/share/Steam/steamapps/compatdata/<10-digit-ID>` | Sort `compatdata` by **Last Modified** (newest folder) or check **Protontricks**. |
| **Heroic Games Launcher** | `~/Games/Heroic/Prefixes/<Game Name>` | Visible in Game Settings → **WinePrefix**. |
| **Lutris** | `~/Games/<Game Name>` | Right-click game → **Configure** → **Game options** → **Wine prefix**. |

*(Press `Ctrl + H` in the file picker to show hidden folders like `.local`)*

#### 3. Add Japanese Launch Options
To prevent garbled text (*mojibake*) in menus and quests, add the Japanese locale environment variables in your launcher:

* **Steam / Steam Deck** *(Properties → Launch Options)*:

```text
HOST_LC_ALL=ja_JP.UTF-8 LANG=ja_JP.UTF-8 %command%
```

* **Heroic / Lutris** *(Game Settings → Environment Variables)*:
  * `HOST_LC_ALL` = `ja_JP.UTF-8`
  * `LANG` = `ja_JP.UTF-8`

Launch the game and enjoy!

---

### Troubleshooting

* **Steam / Heroic installed as Flatpak:** Grant home folder access so the launcher can read portable game files:

```bash
flatpak override --user --filesystem=home com.valvesoftware.Steam
flatpak override --user --filesystem=home com.heroicgameslauncher.hgl
```

* **`error=80` messages in terminal:** Harmless Wine output (`ERROR_FILE_EXISTS`) when verifying existing DLLs in the prefix.

</details>

---

<details>
<summary>🇫🇷 <b>Français</b></summary>

### Ce que fait le script

Faire fonctionner proprement le launcher officiel de *Monster Hunter Frontier* (`mhf.exe`) sous Linux demande habituellement plusieurs manipulations manuelles — et les versions récentes de Proton (Proton 9, 10, 11 / GE-Proton) déclenchent souvent une erreur **HTTP 403 Forbidden** ou un **écran blanc** parce que Wine Gecko tente de charger `winehq.org` ou des domaines expirés avant de se connecter.

Ce script unique automatise toute la configuration de votre environnement Linux :
1. **Configuration réseau (`/etc/hosts`) :** Redirige `erupe.custom` et `zerulight.cc` vers l'IP du serveur (`152.53.209.191` par défaut pour Renewal, ou toute autre IP passée en argument) et vide le cache DNS.
2. **Locale japonaise (`ja_JP.UTF-8`) :** Vérifie et génère automatiquement la locale japonaise sur Fedora (`dnf`), Ubuntu/Mint (`apt`) et Arch (`pacman`).
3. **Patch du préfixe Wine / Proton :** Ouvre une fenêtre de sélection pour choisir votre dossier de préfixe (avec détection automatique du sous-dossier `/pfx` pour Steam et Heroic) et règle la clé `Start Page` du navigateur interne dans le registre afin que le launcher officiel se charge sans erreur.

---

### Installation rapide

#### 1. Créer le préfixe du jeu
1. Téléchargez le client pré-patché de votre serveur privé Erupe (ex. **Renewal**, **MezeLounge**, ou votre serveur auto-hébergé).
2. Ajoutez **`mhf.exe`** (et non `mhfz.exe`) comme jeu non-Steam dans **Steam**, ou ajoutez-le dans **Heroic Games Launcher** / **Lutris**.
3. Lancez le jeu **une première fois** (même s'il affiche une erreur 403 ou un écran blanc) afin que votre launcher génère le dossier de préfixe Wine/Proton, puis fermez-le.

#### 2. Exécuter le script
Téléchargez `mhf-linux-installer.sh` et lancez-le dans votre terminal :

```bash
chmod +x mhf-linux-installer.sh
./mhf-linux-installer.sh
```

*(Optionnel : passez une IP personnalisée en paramètre pour un autre serveur Erupe au lieu de `152.53.209.191` par défaut : `./mhf-linux-installer.sh VOTRE_IP`)*

Lorsque la fenêtre de sélection s'ouvre (`kdialog` ou `zenity`), choisissez le **dossier de préfixe** du jeu :

| Launcher | Emplacement par défaut | Astuce pour le trouver |
| :--- | :--- | :--- |
| **Steam / Steam Deck** | `~/.local/share/Steam/steamapps/compatdata/<ID_à_10_chiffres>` | Triez `compatdata` par **Date de modification** (dossier le plus récent) ou vérifiez dans **Protontricks**. |
| **Heroic Games Launcher** | `~/Games/Heroic/Prefixes/<Nom du jeu>` | Visible dans Paramètres du jeu → **WinePrefix**. |
| **Lutris** | `~/Games/<Nom du jeu>` | Clic droit sur le jeu → **Configurer** → **Options du jeu** → **Préfixe Wine**. |

*(Appuyez sur `Ctrl + H` dans l'explorateur de fichiers pour afficher les dossiers cachés comme `.local`)*

#### 3. Ajouter les options de lancement japonaises
Pour éviter les caractères illisibles (*mojibake*) dans les menus et les quêtes, ajoutez les variables d'environnement de locale japonaise dans votre launcher :

* **Steam / Steam Deck** *(Propriétés → Options de lancement)* :

```text
HOST_LC_ALL=ja_JP.UTF-8 LANG=ja_JP.UTF-8 %command%
```

* **Heroic / Lutris** *(Paramètres du jeu → Variables d'environnement)* :
  * `HOST_LC_ALL` = `ja_JP.UTF-8`
  * `LANG` = `ja_JP.UTF-8`

Lancez le jeu et bonne chasse !

---

### Dépannage

* **Steam / Heroic installés en Flatpak :** Autorisez l'accès au dossier personnel pour que le launcher puisse lire les fichiers portables du jeu :

```bash
flatpak override --user --filesystem=home com.valvesoftware.Steam
flatpak override --user --filesystem=home com.heroicgameslauncher.hgl
```

* **Messages `error=80` dans le terminal :** Messages normaux de Wine (`ERROR_FILE_EXISTS`) lors de la vérification des DLL déjà présentes dans le préfixe.

</details>

---

*Built with the Unix / KISS philosophy: one small, readable script with zero bloat. Tested on Fedora KDE and Linux Mint.*  
*Conçu selon la philosophie Unix / KISS : un petit script lisible et sans surcharge. Testé sur Fedora KDE et Linux Mint.*
