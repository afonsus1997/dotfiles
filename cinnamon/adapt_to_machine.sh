#!/usr/bin/env bash
# Adjusts the settings loaded from cinnamon.dconf to the machine they landed on.
# Run by install_cinnamon.sh / install_cinnamon_arch.sh after "dconf load"; it's
# also safe to run on its own after changing monitors.
#
#   - drops panels pinned to a monitor this machine doesn't have
#   - repoints the wallpaper if the file in the dump isn't there
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

info() { printf '\n\033[1;32m==> %s\033[0m\n' "$*"; }
warn() { printf '\033[1;33m[!] %s\033[0m\n' "$*"; }

############# PANELS #############
# cinnamon.dconf has three panels, the third pinned to monitor 1 (a second
# screen). On a machine with fewer monitors that panel never appears, and the
# applets assigned to it are invisible too - so drop both.
info "Checking panels against the monitors on this machine"

MONITORS="$(xrandr --listmonitors 2>/dev/null | sed -n '1s/^Monitors: //p' || true)"
case "$MONITORS" in
  ''|*[!0-9]*) MONITORS=1; warn "Could not ask xrandr how many monitors there are; assuming 1" ;;
esac
echo "$MONITORS monitor(s) detected"

# dconf lists look like ['1:0:bottom', '2:0:top', '3:1:left']
read_list() { dconf read "$1" | tr -d "[]' " ; }
write_list() {
  local key="$1" items="$2" out=""
  for i in ${items//,/ }; do out="$out, '$i'"; done
  dconf write "$key" "[${out#, }]"
}

PANELS="$(read_list /org/cinnamon/panels-enabled)"
KEEP=""
DROPPED=""
for p in ${PANELS//,/ }; do
  rest="${p#*:}"
  mon="${rest%%:*}"
  if [ "$mon" -lt "$MONITORS" ]; then
    KEEP="$KEEP,$p"
  else
    DROPPED="$DROPPED ${p%%:*}"
  fi
done

if [ -z "$DROPPED" ]; then
  echo "All panels have a monitor; nothing to drop"
else
  warn "Dropping panel(s)$DROPPED - no monitor to put them on"
  write_list /org/cinnamon/panels-enabled "${KEEP#,}"
  # The per-panel settings are "<panel id>:<value>" lists, and applets are
  # "panel<panel id>:<zone>:...". Strip the entries for the dropped panels.
  for id in $DROPPED; do
    for key in panels-autohide panels-height panels-hide-delay panels-show-delay; do
      kept=""
      for e in $(read_list "/org/cinnamon/$key" | tr ',' ' '); do
        case "$e" in "$id":*) ;; *) kept="$kept,$e" ;; esac
      done
      write_list "/org/cinnamon/$key" "${kept#,}"
    done
    kept=""
    for a in $(read_list /org/cinnamon/enabled-applets | tr ',' ' '); do
      case "$a" in "panel$id":*) ;; *) kept="$kept,$a" ;; esac
    done
    write_list /org/cinnamon/enabled-applets "${kept#,}"
  done
fi

############# WALLPAPER #############
# The dump points at a Linux Mint wallpaper, which doesn't exist on other
# distros - you get a blank desktop with no hint why.
info "Checking the wallpaper"

set_wallpaper() {
  dconf write /org/cinnamon/desktop/background/picture-uri "'file://$1'"
  echo "Wallpaper set to $1"
}

# Drop a wallpaper in cinnamon/wallpaper.<ext> and it gets used everywhere.
# "|| true": find exits non-zero when a directory is missing, and under
# "set -o pipefail" that would end the script mid-way without a word.
REPO_WP="$(find "$DOTFILES/cinnamon" -maxdepth 1 -name 'wallpaper.*' 2>/dev/null | sort | head -1 || true)"
CURRENT="$(dconf read /org/cinnamon/desktop/background/picture-uri | tr -d "'")"
CURRENT="${CURRENT#file://}"

if [ -n "$REPO_WP" ]; then
  mkdir -p "$HOME/.local/share/backgrounds"
  cp "$REPO_WP" "$HOME/.local/share/backgrounds/"
  set_wallpaper "$HOME/.local/share/backgrounds/$(basename "$REPO_WP")"
elif [ -n "$CURRENT" ] && [ -f "$CURRENT" ]; then
  echo "Wallpaper $CURRENT is there, leaving it alone"
else
  warn "Wallpaper $CURRENT doesn't exist on this machine"
  FALLBACK="$(find /usr/share/backgrounds /usr/share/wallpapers -maxdepth 3 \
    \( -name '*.jpg' -o -name '*.png' \) 2>/dev/null | sort | head -1 || true)"
  if [ -n "$FALLBACK" ]; then
    set_wallpaper "$FALLBACK"
    echo "Put your own in cinnamon/wallpaper.jpg to have this script install it"
  else
    warn "No wallpaper found in /usr/share; pick one in System Settings"
  fi
fi

# The slideshow source is Mint-only too, but slideshow-enabled is off, so it
# only matters if you turn it on.
SLIDESHOW="$(dconf read /org/cinnamon/desktop/background/slideshow/image-source | tr -d "'")"
case "$SLIDESHOW" in
  xml://*) [ -f "${SLIDESHOW#xml://}" ] || warn "Background slideshow source ${SLIDESHOW#xml://} is missing (harmless while the slideshow is off)" ;;
esac
