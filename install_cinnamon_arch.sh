#!/usr/bin/env bash
# Arch version of install_cinnamon.sh.
# Restores the Cinnamon setup saved by backup_cinnamon.sh:
#   - installs the cursor/icon themes the settings use (from the AUR)
#   - downloads the applets, extensions and themes listed in cinnamon/spices.txt
#   - copies applet/extension settings and loads cinnamon/cinnamon.dconf
# The current dconf settings are backed up first, so this can be undone with:
#   dconf load /org/cinnamon/ < ~/.dotfiles_backup/<timestamp>/cinnamon.dconf
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SPICES_URL="https://cinnamon-spices.linuxmint.com/files"
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"

info() { printf '\n\033[1;32m==> %s\033[0m\n' "$*"; }
warn() { printf '\033[1;33m[!] %s\033[0m\n' "$*"; }

command -v pacman >/dev/null || { echo "This script is for Arch-based distros; use install_cinnamon.sh on Debian/Ubuntu."; exit 1; }
command -v cinnamon >/dev/null || { echo "Cinnamon isn't installed; aborting."; exit 1; }

############# PACKAGES #############
info "Installing packages (pacman) - this also upgrades the system"
# rofi: used by the custom keybindings. nemo: the file manager the keybindings
# open. gnome-calculator: what the calculator key launches. flameshot (Print),
# xorg-xkill and pavucontrol back the i3-style keybindings in cinnamon.dconf.
sudo pacman -Syu --needed --noconfirm curl unzip dconf rofi nemo gnome-calculator \
  flameshot xorg-xkill pavucontrol

# The themes the settings reference only live in the AUR. Use whatever helper is
# around, otherwise build them with makepkg.
aur_install() {
  local pkg="$1" helper tmp
  if pacman -Qq "$pkg" >/dev/null 2>&1; then
    echo "$pkg already installed"
    return
  fi
  for helper in yay paru pikaur; do
    if command -v "$helper" >/dev/null; then
      "$helper" -S --needed --noconfirm "$pkg" || warn "$helper could not install $pkg"
      return
    fi
  done
  if ! command -v makepkg >/dev/null; then
    warn "No AUR helper and no base-devel; install $pkg manually"
    return
  fi
  tmp="$(mktemp -d)"
  if git clone --depth=1 "https://aur.archlinux.org/$pkg.git" "$tmp/$pkg" >/dev/null 2>&1; then
    ( cd "$tmp/$pkg" && makepkg -si --noconfirm ) || warn "Could not build $pkg"
  else
    warn "Could not clone $pkg from the AUR"
  fi
  rm -rf "$tmp"
}

info "Installing icon and cursor themes (AUR)"
# icon-theme='Yaru', cursor-theme='Bibata-Original-Classic' in cinnamon.dconf
aur_install yaru-icon-theme
aur_install bibata-cursor-theme-bin

############# SPICES #############
# Spices are zips with the uuid as top-level folder.
install_spice() {
  local type="$1" uuid="$2" dest tmp
  case "$type" in
    themes) dest="$HOME/.themes" ;;
    *)      dest="$HOME/.local/share/cinnamon/$type" ;;
  esac
  if [ -d "$dest/$uuid" ]; then
    echo "$type/$uuid already installed"
    return
  fi
  mkdir -p "$dest"
  tmp="$(mktemp -d)"
  if curl -fsSL -o "$tmp/spice.zip" "$SPICES_URL/$type/$uuid.zip"; then
    unzip -q "$tmp/spice.zip" -d "$dest"
    echo "Installed $type/$uuid"
  else
    warn "Could not download $type/$uuid"
  fi
  rm -rf "$tmp"
}

info "Installing applets, extensions and themes"
while read -r type uuid; do
  case "$type" in ''|\#*) continue ;; esac
  install_spice "$type" "$uuid"
done < "$DOTFILES/cinnamon/spices.txt"

############# SETTINGS #############
info "Copying applet/extension settings"
SPICES_CFG="$HOME/.config/cinnamon/spices"
if [ -d "$SPICES_CFG" ]; then
  mkdir -p "$BACKUP_DIR"
  cp -a "$SPICES_CFG" "$BACKUP_DIR/spices"
  warn "Backed up $SPICES_CFG -> $BACKUP_DIR/spices"
fi
mkdir -p "$SPICES_CFG"
cp -r "$DOTFILES/home/.config/cinnamon/spices/." "$SPICES_CFG/"

mkdir -p "$HOME/.icons/default"
cp "$DOTFILES/home/.icons/default/index.theme" "$HOME/.icons/default/"

# Super+b in cinnamon.dconf calls this (i3's "bar mode toggle")
mkdir -p "$HOME/.local/bin"
cp "$DOTFILES/cinnamon/toggle-panels.sh" "$HOME/.local/bin/cinnamon-toggle-panels"
chmod +x "$HOME/.local/bin/cinnamon-toggle-panels"

info "Loading Cinnamon settings (dconf)"
mkdir -p "$BACKUP_DIR"
dconf dump /org/cinnamon/ > "$BACKUP_DIR/cinnamon.dconf"
warn "Backed up current settings -> $BACKUP_DIR/cinnamon.dconf"
dconf load /org/cinnamon/ < "$DOTFILES/cinnamon/cinnamon.dconf"

# Nemo preferences, if backup_cinnamon.sh has recorded them yet.
if [ -f "$DOTFILES/cinnamon/nemo.dconf" ]; then
  dconf dump /org/nemo/ > "$BACKUP_DIR/nemo.dconf"
  dconf load /org/nemo/ < "$DOTFILES/cinnamon/nemo.dconf"
  echo "Loaded Nemo preferences"
fi

# The dump hardcodes this machine's monitors and wallpaper; fix those up.
bash "$DOTFILES/cinnamon/adapt_to_machine.sh"

info "Done! Restart Cinnamon (Ctrl+Alt+Esc) or log out and back in to apply everything."
