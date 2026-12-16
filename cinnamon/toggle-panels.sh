#!/usr/bin/env bash
# Hide/show the Cinnamon panels, like i3's "$mod+b bar mode toggle".
# Installed to ~/.local/bin/cinnamon-toggle-panels by install_cinnamon*.sh and
# bound to Super+b in cinnamon.dconf.
set -euo pipefail

KEY=/org/cinnamon/panels-autohide
CURRENT="$(dconf read "$KEY")"          # e.g. ['1:false', '2:false', '3:false']

case "$CURRENT" in
  '')          echo "No panels to toggle"; exit 0 ;;
  *"'1:true'"*|*":true'"*) WANT=false ;; # any panel hidden -> show them all
  *)           WANT=true ;;
esac

NEW=""
for e in $(printf '%s' "$CURRENT" | tr -d "[]' " | tr ',' ' '); do
  NEW="$NEW, '${e%%:*}:$WANT'"
done
dconf write "$KEY" "[${NEW#, }]"
