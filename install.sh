#!/usr/bin/env bash
# Links the repo configuration into the Firefox profile. Backs up existing files.
set -euo pipefail

PROFILE="${FIREFOX_PROFILE:-$HOME/Library/Application Support/Firefox/Profiles/i026w4c0.default-release}"
REPO="$(cd "$(dirname "$0")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"

pgrep -x firefox >/dev/null && { echo "Close Firefox before continuing."; exit 1; }
[ -d "$PROFILE" ] || { echo "Profile not found: $PROFILE"; exit 1; }

link() {
  local name="$1" target="$PROFILE/$1"
  if [ -L "$target" ]; then rm "$target"
  elif [ -e "$target" ]; then mv "$target" "$target.bak-$STAMP"; echo "Backed up: $name.bak-$STAMP"; fi
  ln -s "$REPO/$name" "$target"
  echo "Linked: $name"
}

link user.js
link chrome
[ -f "$REPO/containers.json" ] && link containers.json
echo "Done. Open Firefox."
