#!/usr/bin/env bash
# Arch version of install_utilities_ubuntu.sh: extra desktop utilities.
set -euo pipefail

command -v pacman >/dev/null || { echo "This script is for Arch-based distros; use install_utilities_ubuntu.sh on Debian/Ubuntu."; exit 1; }

# polkit-gnome replaces policykit-1-gnome; openssl replaces libssl-dev (Arch
# ships headers with the library). i3blocks-contrib scripts need the rest.
sudo pacman -Syu --needed --noconfirm \
  polkit polkit-gnome flameshot bat zsh fzf ranger openssl tmux git i3blocks lsd

#sudo pacman -S --needed wezterm
# sudo pacman -S --needed kitty
# sudo pacman -S --needed alacritty
