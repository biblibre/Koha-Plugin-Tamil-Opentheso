#!/bin/bash
# Construit l'archive .kpz du plugin Tamil Opentheso :
#   1. convertit README.md en home.html (page d'accueil du plugin) avec pandoc
#   2. zippe l'arborescence Koha/ dans releases/koha-plugin-tamil-opentheso-<version>.kpz
# Prérequis : pandoc, zip
set -euo pipefail

cd "$(dirname "$0")"

PLUGIN_DIR="Koha/Plugin/Tamil/Opentheso"
PM_FILE="Koha/Plugin/Tamil/Opentheso.pm"

for tool in pandoc zip; do
    command -v "$tool" >/dev/null 2>&1 || { echo "Erreur : '$tool' est requis (ex. apt install $tool)" >&2; exit 1; }
done

VERSION=$(sed -n "s/^[[:space:]]*version[[:space:]]*=>[[:space:]]*'\([^']*\)'.*/\1/p" "$PM_FILE" | head -1)
[ -n "$VERSION" ] || { echo "Erreur : version introuvable dans $PM_FILE" >&2; exit 1; }

RELEASES_DIR="releases"
KPZ="$RELEASES_DIR/koha-plugin-tamil-opentheso-${VERSION}.kpz"

echo "Conversion de README.md en home.html (pandoc)..."
pandoc --from markdown --to html --wrap=none README.md -o "$PLUGIN_DIR/home.html"

echo "Construction de $KPZ..."
mkdir -p "$RELEASES_DIR"
rm -f "$KPZ"
zip -r -q "$KPZ" Koha

echo "Archive générée : $KPZ"
