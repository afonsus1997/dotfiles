#!/usr/bin/env bash
# Exports the current Cinnamon settings into this repo (run before committing).
#   cinnamon/cinnamon.dconf         - dconf dump of /org/cinnamon/
#   cinnamon/nemo.dconf             - dconf dump of /org/nemo/ (file manager prefs)
#   cinnamon/spices.txt             - enabled applets/desklets/extensions + active themes
#   home/.config/cinnamon/spices/   - per-applet/extension settings (JSON)
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT="$DOTFILES/cinnamon"
mkdir -p "$OUT"

warn() { printf '\033[1;33m[!] %s\033[0m\n' "$*"; }

# `dconf dump` cannot round-trip comments, so writing straight over a dump that
# has been commented by hand silently deletes the explanations. Write to
# <file>.new instead and leave the merge to a human.
write_dump() {
  local dest="$1" tmp="$2"
  if [ -s "$dest" ] && grep -q '^#' "$dest"; then
    mv "$tmp" "$dest.new"
    warn "$(basename "$dest") has hand-written comments; wrote $(basename "$dest").new instead"
    warn "  merge it with:  diff -u $dest $dest.new"
  else
    mv "$tmp" "$dest"
    echo "Wrote cinnamon/$(basename "$dest")"
  fi
}

# Drop the auto-detected night-light location; it's machine/location specific.
# sed, not grep -v: grep exits 1 when it filters everything, which under
# "set -o pipefail" would abort the whole backup without a word.
dconf dump /org/cinnamon/ | sed '/^night-light-last-coordinates=/d' > "$OUT/.cinnamon.dconf.tmp"
write_dump "$OUT/cinnamon.dconf" "$OUT/.cinnamon.dconf.tmp"

# [window-state] is the last window's geometry, which tabs were open and which
# sidebar sections were expanded. Restoring that on another machine puts a Nemo
# window at coordinates for a monitor that may not exist, so drop the section.
dconf dump /org/nemo/ \
  | awk '/^\[/ { skip = ($0 == "[window-state]") } !skip' \
  | awk 'NF || p { print; p = NF }' > "$OUT/.nemo.dconf.tmp"
write_dump "$OUT/nemo.dconf" "$OUT/.nemo.dconf.tmp"

# Spices are downloaded at install time, so only record their names - and only
# the ones actually on a panel/desktop, because recording everything installed
# makes install_cinnamon.sh download spices that are never shown.
ENABLED="$(gsettings get org.cinnamon enabled-applets
           gsettings get org.cinnamon enabled-desklets
           gsettings get org.cinnamon enabled-extensions)"
SKIPPED=""
{
  echo "# <type> <uuid>, downloaded from cinnamon-spices.linuxmint.com by install_cinnamon.sh"
  for type in applets desklets extensions; do
    dir="$HOME/.local/share/cinnamon/$type"
    [ -d "$dir" ] || continue
    for d in "$dir"/*/; do
      [ -d "$d" ] || continue
      uuid="$(basename "$d")"
      case "$ENABLED" in
        *"$uuid"*) echo "$type $uuid" ;;
        *)         SKIPPED="$SKIPPED $type/$uuid" ;;
      esac
    done
  done
  # Only the themes currently in use, not everything in ~/.themes. The "if"
  # matters: a bare "[ -d ] && echo" leaves the loop with status 1 when neither
  # theme is a spice, which "set -o pipefail" turns into an aborted backup.
  for t in "$(gsettings get org.cinnamon.theme name | tr -d "'")" \
           "$(gsettings get org.cinnamon.desktop.interface gtk-theme | tr -d "'")"; do
    if [ -d "$HOME/.themes/$t" ]; then echo "themes $t"; fi
  done | sort -u
} > "$OUT/spices.txt"
echo "Wrote cinnamon/spices.txt"
[ -n "$SKIPPED" ] && warn "Installed but not enabled, so not recorded:$SKIPPED"

# Applet/extension settings, skipping empty folders.
SPICES_CFG="$DOTFILES/home/.config/cinnamon/spices"
rm -rf "$SPICES_CFG"
mkdir -p "$SPICES_CFG"
(cd "$HOME/.config/cinnamon/spices" && find . -name '*.json' -exec cp --parents {} "$SPICES_CFG/" \;)
echo "Wrote home/.config/cinnamon/spices/"

# Don't commit the weather applet's location; it's personal, and with
# manualLocation off the applet detects it by IP on the new machine anyway.
for f in "$SPICES_CFG"/weather@mockturtl/*.json; do
  [ -f "$f" ] || continue
  python3 -c "
import collections, json, sys
p = sys.argv[1]
d = json.load(open(p), object_pairs_hook=collections.OrderedDict)
if d.get(\"location\", {}).get(\"value\") or d.get(\"manualLocation\", {}).get(\"value\"):
    d[\"location\"][\"value\"] = \"\"
    d[\"manualLocation\"][\"value\"] = False
    json.dump(d, open(p, \"w\"), indent=4)
    open(p, \"a\").write(chr(10))
    print(\"Scrubbed location from \" + p)
" "$f"
done

# Default cursor theme for X apps
if [ -f "$HOME/.icons/default/index.theme" ]; then
  mkdir -p "$DOTFILES/home/.icons/default"
  cp "$HOME/.icons/default/index.theme" "$DOTFILES/home/.icons/default/"
fi
