#!/usr/bin/env bash
set -e

if [ $# -eq 0 ]; then
  echo "Usage : ./script.sh <commande packwiz...>"
  echo "Exemple : ./script.sh modrinth add sodium"
  echo "Exemple : ./script.sh remove blood-n-particles-mod"
  exit 1
fi

packwiz "$@"

if [ "$1" != "refresh" ] && [ "$1" != "list" ] && [ "$1" != "--help" ] && [ "$1" != "-h" ]; then
  echo "→ Rafraîchissement de index.toml..."
  packwiz refresh
fi
