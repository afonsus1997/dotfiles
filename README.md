# dotfiles

My shell, terminal and desktop configs (zsh + oh-my-zsh, starship, tmux,
alacritty, i3, Cinnamon), plus scripts to install them on a fresh Ubuntu /
Linux Mint or Arch machine.

Every installer comes in two flavours: the plain name is the Debian/Ubuntu
(`apt`) version, the `_arch` suffix is the Arch (`pacman`) version. They do the
same thing and are interchangeable - pick the one for your distro.

## Quick start

```sh
git clone --recurse-submodules https://github.com/afonsus1997/dotfiles
cd dotfiles
./install_shell.sh        # Ubuntu / Linux Mint
./install_shell_arch.sh   # Arch / Manjaro / EndeavourOS
```

Then log out and back in (or run `exec zsh`).

Both are safe to re-run: things already installed are skipped and any config
they overwrite is backed up to `~/.dotfiles_backup/<timestamp>/`.

## What's in here

| Path | What it is |
| --- | --- |
| `home/` | Files that get copied into `$HOME` (`.zshrc`, `.tmux.conf`, `.wezterm.lua`, `.config/…`, the `AM` oh-my-zsh theme) |
| `cinnamon/` | Cinnamon settings (`cinnamon.dconf`) and the list of applets/extensions/themes to download (`spices.txt`) |
| `install_shell.sh` / `install_shell_arch.sh` | Main installer for the shell/terminal setup (see below) |
| `install_cinnamon.sh` / `install_cinnamon_arch.sh` | Restores the Cinnamon desktop setup |
| `install_configs.sh` | Older script: copies **everything** in `home/` into `$HOME` (including i3 configs) and installs oh-my-zsh + starship; works on both distros |
| `install_utilities_ubuntu.sh` / `install_utilities_arch.sh` | Extra desktop utilities (flameshot, ranger, i3blocks, …) |
| `backup_dotfiles.sh` | Copies `~/.zshrc`, `~/.tmux.conf`, `~/.wezterm.lua` back into the repo |
| `backup_cinnamon.sh` | Exports the current Cinnamon settings into the repo |

## Install scripts

### Shell & terminal — `install_shell.sh` / `install_shell_arch.sh`

Installs and configures:

- **Packages:** zsh, git, curl, tmux, xclip, fzf, bat, zsh-syntax-highlighting, zoxide, lsd
  (`apt` on Ubuntu, `pacman` on Arch - where starship, alacritty and the Nerd
  Font come from the repos too, so nothing is fetched with `curl | sh`)
- **oh-my-zsh** (unattended), with the `AM` theme from this repo
- **zsh plugins:** zsh-autosuggestions (`~/.oh-my-zsh/custom/plugins/`) and
  zsh-autocomplete (`~/.oh-my-zsh/others/`)
- **`~/.zshrc`** from this repo
- **starship** prompt + `~/.config/starship.toml`
- **tmux** config + TPM and its plugins (prefix is `Ctrl+k`)
- **alacritty** + Hack Nerd Font + alacritty-theme
- Sets zsh as your default shell

Needs `sudo`. It works over SSH on headless machines too; the alacritty/font
steps are harmless there.

Arch notes:

- Packages are installed with `pacman -Syu --needed`, so running it **upgrades
  the system** - pacman doesn't support partial upgrades.
- Arch names the `bat` binary `bat` and Debian names it `batcat`; the script
  symlinks the missing name into `~/.local/bin` so `.zshrc` works either way.
- The `fzf` package ships its key bindings in `/usr/share/fzf/`, so the script
  writes a `~/.fzf.zsh` that sources them (that's the path `.zshrc` expects).

### Cinnamon desktop — `install_cinnamon.sh` / `install_cinnamon_arch.sh`

Only on a machine running Cinnamon. Installs the icon/cursor themes, downloads
the spices listed in `cinnamon/spices.txt`, copies applet settings and loads
`cinnamon/cinnamon.dconf`. Your current settings are backed up first; to undo:

```sh
dconf load /org/cinnamon/ < ~/.dotfiles_backup/<timestamp>/cinnamon.dconf
```

Restart Cinnamon afterwards (`Ctrl+Alt+Esc`) or log out and back in.

On Arch the Yaru icons (`yaru-icon-theme`) and Bibata cursors
(`bibata-cursor-theme-bin`) only exist in the AUR. The script uses `yay`,
`paru` or `pikaur` if one is installed, and otherwise falls back to
`git clone` + `makepkg -si` (which needs `base-devel`).

### Extra utilities — `install_utilities_ubuntu.sh` / `install_utilities_arch.sh`

```sh
bash install_utilities_ubuntu.sh   # Ubuntu / Linux Mint
bash install_utilities_arch.sh     # Arch
```

### i3

`install_shell.sh` doesn't touch i3. To install the i3 configs, copy
`home/.config/i3/` into `~/.config/` (or run `install_configs.sh`, which copies
all of `home/`). Also install:

- [i3blocks-mpris](https://github.com/un-def/i3blocks-mpris)
- [i3-workspace-groups](https://github.com/infokiller/i3-workspace-groups)

`i3blocks-contrib` is a git submodule. If you cloned without
`--recurse-submodules`, run `git submodule update --init`.

> **Order matters:** if you use `install_configs.sh`, run it **after**
> `install_shell.sh`, or let it install oh-my-zsh first. Copying `home/` into
> `$HOME` creates a `~/.oh-my-zsh/` folder that holds only the theme, and that
> blocks the oh-my-zsh installer.

## Saving changes back to the repo

```sh
./backup_dotfiles.sh     # zshrc, tmux, wezterm
./backup_cinnamon.sh     # Cinnamon settings + spices list
git add -A && git commit -m "Update configs"
```

## Troubleshooting

**`no such file or directory: ~/.oh-my-zsh/oh-my-zsh.sh`.** `~/.oh-my-zsh`
exists but oh-my-zsh was never installed into it. Re-run `./install_shell.sh`:
it moves the incomplete folder to `~/.dotfiles_backup/` and installs it fresh.

**`.../zsh-autocomplete.plugin.zsh: no such file` or `theme 'AM' not found`.**
The plugins/theme are missing from `~/.oh-my-zsh`. Re-run `./install_shell.sh`.

**Arch: `command not found: cinnamon` when running `install_cinnamon_arch.sh`.**
Cinnamon itself isn't installed; the script only restores settings. Install it
with `sudo pacman -S cinnamon` first.

**`xset: unable to open display ""` over SSH.** This comes from an older
`.zshrc`. The current one only runs `xset` when `$DISPLAY` is set. Re-run
`./install_shell.sh` to pick it up.

**Machine-specific bits in `.zshrc`.** Some aliases and `PATH` entries point
at tools that only exist on my main machine (Vivado, Libero, `/media/Dados/…`,
`athena_login`). They're harmless elsewhere but won't work.
