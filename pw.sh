#!/usr/bin/env bash
set -e

if [ $# -eq 0 ]; then
  echo "Usage : ./pw.sh <commande packwiz...>"
  echo "Exemple : ./pw.sh modrinth add sodium"
  echo "Exemple : ./pw.sh remove blood-n-particles-mod"
  exit 1
fi

# Exécute la commande packwiz avec tous les arguments passés
packwiz "$@"

# Rafraîchit l'index automatiquement (sauf si tu as déjà tapé "refresh" ou "list")
if [ "$1" != "refresh" ] && [ "$1" != "list" ] && [ "$1" != "--help" ] && [ "$1" != "-h" ]; then
  echo "→ Rafraîchissement de index.toml..."
  packwiz refresh
fi
EOFcat << 'EOF' > ~/projects/nadoin-city/pw.sh
#!/usr/bin/env bash
set -e

if [ $# -eq 0 ]; then
  echo "Usage : ./pw.sh <commande packwiz...>"
  echo "Exemple : ./pw.sh modrinth add sodium"
  echo "Exemple : ./pw.sh remove blood-n-particles-mod"
  exit 1
fi

# Exécute la commande packwiz avec tous les arguments passés
packwiz "$@"

# Rafraîchit l'index automatiquement (sauf si tu as déjà tapé "refresh" ou "list")
if [ "$1" != "refresh" ] && [ "$1" != "list" ] && [ "$1" != "--help" ] && [ "$1" != "-h" ]; then
  echo "→ Rafraîchissement de index.toml..."
  packwiz refresh
fi
