# --- 1. Oh My Posh (Ton thème) ---
oh-my-posh init pwsh --config 'C:/Users/Nando/AppData/Roaming/OhMyPosh/craver.omp.json' | Invoke-Expression

# --- 2. Imports des pouvoirs ---
Import-Module Terminal-Icons
# Import-Module z  # Décommente si tu l'as installé (via Install-Module -Name z)

# --- 3. Configuration des prédictions (Le plus important) ---
# Active la complétion automatique basée sur ton historique
Set-PSReadLineOption -PredictionSource History
# Style 'Inline' pour le texte en gris, 'ListView' pour une liste (F2 pour basculer)
Set-PSReadLineOption -PredictionViewStyle Inline 
# Flèche de DROITE pour accepter la suggestion
Set-PSReadLineKeyHandler -Key RightArrow -Function ForwardChar

# --- 4. Ton message de bienvenue ---
Clear-Host
$moment = if ((Get-Date).Hour -ge 18) { "Bonsoir" } else { "Bonjour" }
Write-Host "`n  $moment Nando," -ForegroundColor Cyan
Write-Host "  Que faisons-nous aujourd'hui ?`n" -ForegroundColor Gray

# --- 5. Tes alias et fonctions (Version EZA Stabilisée) ---

# 1. THEMES ET COULEURS
$env:LS_COLORS = $(vivid generate tokyonight-night)

# Réglage manuel ultra-précis :
# hd=1;4;38;5;66 -> Header : Gras (1) + Souligné (4) + Bleu Smooth (66)
# da=38;5;66     -> Date : Bleu Smooth (sans gras pour rester discret)
# sn=1;38;5;244  -> Size Number : Gras (1) + Gris (244)
# sb=38;5;244    -> Size Unit : Gris (sans gras pour ne pas encombrer)
$env:EZA_COLORS = "hd=1;4;38;5;66:da=38;5;66:sn=1;38;5;244:sb=38;5;244:ur=38;5;242:uw=38;5;242:ux=38;5;242:ue=38;5;242"

# 2. NETTOYAGE ALIAS
if (Test-Path Alias:ls) { Remove-Item Alias:ls -Force }

# 3. LES FONCTIONS
# On retire --color-scale pour éviter que le blanc revienne
function l { 
    eza --icons --color=always --group-directories-first -l --header --binary $args 
}
function ls { l @args }

# 'll' : Liste simple
function ll { eza --icons --color=always --group-directories-first -1 $args }

# 'lt' : Arborescence
function lt { eza --icons --tree --level=2 $args }

# 'la' : Cachés inclus
function la { eza --icons --color=always --group-directories-first -la --header --binary $args }

# 4. ALIAS RAPIDES
function touch { $args | ForEach-Object { New-Item -ItemType File -Path $_ -Force | Out-Null } }
Set-Alias -Name c -Value Clear-Host
Set-Alias -Name q -Value Exit

# 5. CONFIG & RELOAD
function config { notepad $PROFILE }
function restart { . $PROFILE }