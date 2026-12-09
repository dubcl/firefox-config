#!/usr/bin/env bash
# Enlaza la configuración del repo al perfil de Firefox. Respalda lo existente.
set -euo pipefail

PROFILE="${FIREFOX_PROFILE:-$HOME/Library/Application Support/Firefox/Profiles/i026w4c0.default-release}"
REPO="$(cd "$(dirname "$0")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"

pgrep -x firefox >/dev/null && { echo "Cierra Firefox antes de continuar."; exit 1; }
[ -d "$PROFILE" ] || { echo "No existe el perfil: $PROFILE"; exit 1; }

link() {
  local name="$1" target="$PROFILE/$1"
  if [ -L "$target" ]; then rm "$target"
  elif [ -e "$target" ]; then mv "$target" "$target.bak-$STAMP"; echo "Respaldo: $name.bak-$STAMP"; fi
  ln -s "$REPO/$name" "$target"
  echo "Enlazado: $name"
}

link user.js
link chrome
[ -f "$REPO/containers.json" ] && link containers.json
echo "Listo. Abre Firefox."
