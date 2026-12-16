#!/usr/bin/env bash
# Arch version of install_utilities_ubuntu.sh: extra desktop utilities.
set -euo pipefail

command -v pacman >/dev/null || { echo "This script is for Arch-based distros; use install_utilities_ubuntu.sh on Debian/Ubuntu."; exit 1; }

# polkit-gnome replaces policykit-1-gnome; openssl replaces libssl-dev (Arch
# ships headers with the library). i3blocks-contrib scripts need the rest.
sudo pacman -Syu --needed --noconfirm \
  polkit polkit-gnome flameshot bat zsh fzf ranger openssl tmux git i3blocks lsd \
  copyq nemo-image-converter nemo-share nemo-terminal fastfetch
# copyq                 clipboard history - Cinnamon has none of its own, and
#                       the i3 config's clipit autostart isn't packaged on Arch
# nemo-image-converter  resize/rotate from Nemo's context menu
# nemo-share            Samba sharing from Nemo's context menu (needs samba
#                       configured - without an /etc/samba/smb.conf Nemo just
#                       logs "usershares are currently disabled")
# nemo-terminal         F4 opens a terminal pane inside the Nemo window that
#                       cd's along with the folder you browse to. Pulls in
#                       nemo-python, which the other python extensions need too
# fastfetch             neofetch is unmaintained upstream; same output, maintained

# AUR, so pacman can't do it: nemo-preview is spacebar quick-look for Nemo and
# nemo-seahorse adds GPG sign/encrypt to its context menu.
if command -v yay >/dev/null; then
  yay -S --needed --noconfirm nemo-preview nemo-seahorse \
    || echo "[!] AUR build failed; skip or build nemo-preview/nemo-seahorse by hand"
else
  echo "[!] No AUR helper; skipping nemo-preview and nemo-seahorse"
fi

#sudo pacman -S --needed wezterm
# sudo pacman -S --needed kitty
# sudo pacman -S --needed alacritty
