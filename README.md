# 🚀 Mon Setup PowerShell (Style Tokyo Night)

Configuration optimisée pour le développement sous Windows, avec un focus sur la lisibilité, l'esthétique et la productivité.

---

## 🛠️ Guide d'Installation Rapide

### 1. Installer Winget (Méthode de secours GitHub)
Si `winget` ne fonctionne pas dans votre terminal, téléchargez manuellement le dernier package `.msixbundle` :
👉 [Lien GitHub Winget (Releases)](https://github.com/microsoft/winget-cli/releases/latest)
*Descendez dans "Assets" et installez le fichier qui se termine par `.msixbundle`.*

### 2. Installer les outils de base
Une fois `winget` prêt, exécutez ces commandes :

```powershell
# Interface du Prompt (Thème Craver)
winget install JanDeDobbeleer.OhMyPosh -s winget

# Remplaçant de 'ls' (Eza)
winget install eza-community.eza

# Générateur de thèmes de couleurs (Vivid)
winget install sharkdp.vivid

# Modules PowerShell indispensables
Install-Module -Name Terminal-Icons -Repository PSGallery -Force
Install-Module -Name PSReadLine -Force