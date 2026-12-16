

sudo apt install policykit-desktop-privileges policykit-1-gnome flameshot bat zsh fzf ranger libssl-dev tmux git i3blocks -y

# Desktop extras, same set as install_utilities_arch.sh.
# copyq: clipboard history (Cinnamon has none; clipit is unmaintained).
# nemo-preview: spacebar quick-look. fastfetch: maintained neofetch.
sudo apt install -y copyq nemo-image-converter nemo-share nemo-seahorse nemo-preview || true
sudo apt install -y fastfetch || echo "[!] fastfetch isn't in apt on this release"






sudo snap install lsd
#sudo apt install wezterm -y
# sudo apt install kitty -y
# sudo apt install alacrity -y