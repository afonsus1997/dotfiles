#!/usr/bin/env bash
# Installs zsh + oh-my-zsh (with the AM theme and plugins), starship, tmux
# (with TPM and its plugins), kitty and alacritty (with Hack Nerd Font and
# themes), then copies the configs from this repo into $HOME.
# Safe to re-run: existing installs are skipped, existing configs are backed up.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$DOTFILES/home"
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"
ZSH_DIR="$HOME/.oh-my-zsh"
ZSH_CUSTOM_DIR="$ZSH_DIR/custom"

info() { printf '\n\033[1;32m==> %s\033[0m\n' "$*"; }
warn() { printf '\033[1;33m[!] %s\033[0m\n' "$*"; }

# Back up an existing file before overwriting it, then copy the repo version.
install_file() {
  local src="$1" dest="$2"
  if [ -e "$dest" ] && ! cmp -s "$src" "$dest"; then
    mkdir -p "$BACKUP_DIR"
    cp -a "$dest" "$BACKUP_DIR/"
    warn "Backed up $dest -> $BACKUP_DIR/"
  fi
  mkdir -p "$(dirname "$dest")"
  cp "$src" "$dest"
  echo "Installed $dest"
}

# Clone a git repo if it isn't there yet, otherwise pull it.
clone_or_update() {
  local url="$1" dest="$2"
  if [ -d "$dest/.git" ]; then
    git -C "$dest" pull --ff-only --quiet || warn "Could not update $dest"
  else
    git clone --depth=1 "$url" "$dest"
  fi
}

############# PACKAGES #############
info "Installing packages (apt)"
sudo apt update
sudo apt install -y zsh git curl tmux xclip fzf bat zsh-syntax-highlighting kitty \
  time direnv git-delta tree ncdu trash-cli
# Same extras as install_shell_arch.sh. git-delta is only in apt on newer
# releases; lazygit and tealdeer aren't packaged at all, hence the fallbacks.
if ! command -v delta >/dev/null; then
  warn "git-delta isn't in apt on this release; get it from github.com/dandavison/delta/releases"
fi
command -v lazygit >/dev/null \
  || warn "lazygit isn't in apt; get it from github.com/jesseduffield/lazygit/releases"
# yazi is on Ctrl+O via the y() wrapper in .zshrc; p7zip/ffmpeg/poppler-utils
# are its preview backends.
sudo apt install -y p7zip-full ffmpeg poppler-utils
command -v yazi >/dev/null \
  || warn "yazi isn't in apt; get it from github.com/sxyazi/yazi/releases (Ctrl+O needs it)"

# zoxide and lsd are only in apt on newer Ubuntu releases; fall back otherwise.
if ! command -v zoxide >/dev/null; then
  sudo apt install -y zoxide 2>/dev/null \
    || curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh
fi
if ! command -v lsd >/dev/null; then
  sudo apt install -y lsd 2>/dev/null || sudo snap install lsd
fi

# Ubuntu ships bat as "batcat"
mkdir -p "$HOME/.local/bin"
if command -v batcat >/dev/null && [ ! -e "$HOME/.local/bin/bat" ]; then
  ln -s "$(command -v batcat)" "$HOME/.local/bin/bat"
fi

# delta is only worth installing if git is told to use it. Left alone if the
# pager has already been set to something.
if command -v delta >/dev/null && [ -z "$(git config --global core.pager || true)" ]; then
  info "Pointing git at delta"
  git config --global core.pager delta
  git config --global interactive.diffFilter 'delta --color-only'
  git config --global delta.navigate true
  git config --global merge.conflictstyle zdiff3
fi

############# OH MY ZSH #############
info "Installing oh-my-zsh"
if [ -f "$ZSH_DIR/oh-my-zsh.sh" ]; then
  echo "oh-my-zsh already installed, skipping"
else
  # A ~/.oh-my-zsh without oh-my-zsh.sh is a leftover (e.g. install_configs.sh
  # copied only the theme into it). The installer refuses to run over it.
  if [ -d "$ZSH_DIR" ]; then
    mkdir -p "$BACKUP_DIR"
    mv "$ZSH_DIR" "$BACKUP_DIR/oh-my-zsh.incomplete"
    warn "Moved incomplete $ZSH_DIR -> $BACKUP_DIR/oh-my-zsh.incomplete"
  fi
  # Download first so a network failure stops the script instead of
  # silently running an empty installer.
  OMZ_INSTALLER="$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
  # Unattended: don't switch shell, don't launch zsh, don't touch .zshrc.
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c "$OMZ_INSTALLER" "" --unattended
fi
if [ ! -f "$ZSH_DIR/oh-my-zsh.sh" ]; then
  warn "oh-my-zsh install failed: $ZSH_DIR/oh-my-zsh.sh not found"
  exit 1
fi

info "Installing zsh extensions"
clone_or_update https://github.com/zsh-users/zsh-autosuggestions \
  "$ZSH_CUSTOM_DIR/plugins/zsh-autosuggestions"
# .zshrc sources zsh-autocomplete from ~/.oh-my-zsh/others/
mkdir -p "$ZSH_DIR/others"
clone_or_update https://github.com/marlonrichert/zsh-autocomplete \
  "$ZSH_DIR/others/zsh-autocomplete"

info "Copying custom theme"
install_file "$SRC/.oh-my-zsh/themes/AM.zsh-theme" "$ZSH_DIR/themes/AM.zsh-theme"

info "Copying .zshrc"
install_file "$SRC/.zshrc" "$HOME/.zshrc"

############# STARSHIP #############
info "Installing starship"
if command -v starship >/dev/null; then
  echo "starship already installed ($(starship --version | head -1))"
else
  curl -sS https://starship.rs/install.sh | sh -s -- -y
fi
install_file "$SRC/.config/starship.toml" "$HOME/.config/starship.toml"

############# TMUX #############
info "Setting up tmux"
install_file "$SRC/.tmux.conf" "$HOME/.tmux.conf"
clone_or_update https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
info "Installing tmux plugins"
"$HOME/.tmux/plugins/tpm/bin/install_plugins" || warn "TPM install failed; press prefix (Ctrl+k) + I inside tmux"

############# TERMINALS #############
# kitty is what Super+Return opens: it implements the graphics protocol that
# yazi needs for image previews, which alacritty does not. alacritty stays
# installed and configured as a fallback.
info "Setting up kitty"
install_file "$SRC/.config/kitty/kitty.conf" "$HOME/.config/kitty/kitty.conf"

info "Setting up alacritty"
if command -v alacritty >/dev/null; then
  echo "alacritty already installed ($(alacritty --version))"
else
  sudo apt install -y alacritty || warn "alacritty isn't in apt on this release; install it manually"
fi

# alacritty.toml uses "Hack Nerd Font"
# Note: no `grep -q` on a pipe here. grep -q exits at the first match, the
# SIGPIPE fails fc-list, and `set -o pipefail` turns the whole check false - it
# warned about a font that was installed all along.
if fc-list : family 2>/dev/null | grep -i "Hack Nerd Font" >/dev/null; then
  echo "Hack Nerd Font already installed"
else
  info "Installing Hack Nerd Font"
  sudo apt install -y fontconfig xz-utils
  FONT_DIR="$HOME/.local/share/fonts/HackNerdFont"
  mkdir -p "$FONT_DIR"
  curl -fsSL https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Hack.tar.xz \
    | tar -xJ -C "$FONT_DIR"
  fc-cache -f "$FONT_DIR"
fi

install_file "$SRC/.config/alacritty/alacritty.toml" "$HOME/.config/alacritty/alacritty.toml"
# alacritty.toml imports ~/.config/alacritty/themes/themes/hyper.toml
clone_or_update https://github.com/alacritty/alacritty-theme "$HOME/.config/alacritty/themes"

############# DEFAULT SHELL #############
ZSH_BIN="$(command -v zsh)"
if [ "${SHELL:-}" != "$ZSH_BIN" ]; then
  info "Setting zsh as default shell"
  chsh -s "$ZSH_BIN" || warn "chsh failed; run: chsh -s $ZSH_BIN"
fi

info "Done! Log out and back in (or run 'exec zsh') to start using it."
[ -d "$BACKUP_DIR" ] && echo "Previous configs were backed up to $BACKUP_DIR"
exit 0
