# dotfiles

My shell, terminal and desktop configs (zsh + oh-my-zsh, starship, tmux,
kitty, i3, Cinnamon), plus scripts to install them on a fresh Ubuntu /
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

Keybindings and aliases are in [`cheatsheets/`](cheatsheets/) - one page each
for [Cinnamon](cheatsheets/cinnamon.md), [i3](cheatsheets/i3.md),
[zsh](cheatsheets/zsh.md), [tmux](cheatsheets/tmux.md) and
[kitty](cheatsheets/kitty.md).

## What's in here

| Path | What it is |
| --- | --- |
| `home/` | Files that get copied into `$HOME` (`.zshrc`, `.tmux.conf`, `.wezterm.lua`, `.config/…`, the `AM` oh-my-zsh theme) |
| `cheatsheets/` | Keybinding and alias reference for each tool, written from these configs |
| `cinnamon/` | Cinnamon settings (`cinnamon.dconf`, `nemo.dconf`), the list of applets/extensions/themes to download (`spices.txt`), `adapt_to_machine.sh` and `toggle-panels.sh` |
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
  (`apt` on Ubuntu, `pacman` on Arch - where starship, the terminals and the Nerd
  Font come from the repos too, so nothing is fetched with `curl | sh`)
- **oh-my-zsh** (unattended), with the `AM` theme from this repo
- **zsh plugins:** zsh-autosuggestions (`~/.oh-my-zsh/custom/plugins/`) and
  zsh-autocomplete (`~/.oh-my-zsh/others/`)
- **`~/.zshrc`** from this repo
- **starship** prompt + `~/.config/starship.toml`
- **tmux** config + TPM and its plugins (prefix is `Ctrl+k`)
- **kitty** (what `Super+Return` opens) and **alacritty** + Hack Nerd Font + alacritty-theme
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

Run `install_shell.sh` first - the Super+Return keybinding and the Cinnamon
"open terminal" action both point at kitty.

#### i3-style keybindings

`cinnamon.dconf` mirrors the i3 config where Cinnamon has an equivalent, so the
same keys work in both sessions:

| Key | Does |
| --- | --- |
| `Super+Return` / `Super+Shift+Return` | kitty + tmux / nemo |
| `Super+d` / `Super+w` | `rofi -show run` / `rofi -show` |
| `Super+1…9` / `Super+Shift+1…9` | switch to / move window to workspace |
| `Super+Left/Right` | snap window to the left/right half |
| `Super+Up` / `Super+Down` | maximize / unmaximize (or snap to the bottom half) |
| `Super+Ctrl+Left/Right`, `Super+Tab` / `Super+Shift+Tab` | previous/next workspace |
| `Super+p` / `Super+Shift+p`, `Super+Shift+Left/Right` | move window to the other monitor |
| `Super+f` / `Super+Ctrl+space` | fullscreen / sticky |
| `Super+Shift+q` / `Super+Escape` | close window / `xkill` |
| `Super+b` | hide/show the panels (i3's `bar mode toggle`) |
| `Print` / `Ctrl+Print` | `flameshot gui` / `flameshot full` |
| `Super+Shift+x` / `Super+Ctrl+u` | cinnamon-settings / pavucontrol |
| `Alt+Shift` (or `Super+space`) | switch between the pt and us(intl) layouts |

The workspace bindings are listed twice, as `<Shift><Super>1` and
`<Shift><Super>exclam`: the digit is matched by keycode and keeps working after
a layout switch, while the shifted symbol is what Cinnamon's keyboard GUI
writes. `Super+b` needs `cinnamon/toggle-panels.sh`, which the installers copy
to `~/.local/bin/cinnamon-toggle-panels`.

Muffin is a floating window manager, so the tiling half of i3 doesn't carry
over: no gaps (muffin has no setting for them), no splits or stacked/tabbed
layouts, and no focus-by-direction - Cinnamon's schema has no such keybinding.
What you get instead is edge tiling, the tile HUD, Windows-style snapping on
the Super arrows, the `gTile` extension for grid tiling, and `cinnamon-maximus`,
which strips the titlebar off maximized windows. Snapping is `push-tile-*`, and
because `tile-maximize` is on under `[muffin]`, `Super+Up` maximizes rather than
tiling the top half. That costs the plain `Super+Left/Right` workspace switch -
i3's `$mod+Ctrl+Left/Right` and `$mod+Tab` forms are still there.

Don't port the i3 autostart lines: Cinnamon's panel applets already cover
`nm-applet`, `blueman-applet`, `volumeicon` and friends, it starts its own
polkit agent, and `numlock-state` in the dump replaces `numlockx on`.

#### `cinnamon/adapt_to_machine.sh`

A dconf dump hardcodes the machine it came from, so both installers run this
afterwards (it's safe to run on its own, e.g. after plugging in a monitor):

- **Panels.** `cinnamon.dconf` pins panel 3 to monitor 1. On a machine with
  fewer monitors that panel - and every applet on it - would silently not
  appear, so panels without a monitor are dropped.
- **Wallpaper.** The dump points at a Linux Mint wallpaper that doesn't exist
  elsewhere. Put yours in `cinnamon/wallpaper.jpg` (any extension) and it gets
  copied to `~/.local/share/backgrounds/` and used; otherwise the current one
  is kept if the file is there, or the first wallpaper in `/usr/share` is used
  as a fallback.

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

`backup_cinnamon.sh` records only the spices that are actually enabled - it
warns about installed-but-disabled ones instead of adding them to
`spices.txt`, so a fresh install doesn't download spices that never show up.
It also drops the night-light coordinates and the weather applet's location
before writing, since both are personal to one machine.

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

**Super+Left/Right switch workspaces instead of snapping, or Shift+Alt+Tab or
Super+Shift+6 do nothing.** You're on an older `cinnamon.dconf`. The Super
arrows are `push-tile-*` now, with workspace switching left on
`<Super><Control>Left`/`Right` and `<Super>Tab`; Cinnamon arranges workspaces in
a single row, so `switch-to-workspace-up`/`down` are no-ops; `<Super>Right` used
to sit on `switch-windows-backward`, which took `<Shift><Alt>Tab`'s place; and
`move-to-workspace-6` used `dead_circumflex`, which isn't on the `us` layout
(`Shift+6` is `asciicircum`). Re-run `./install_cinnamon.sh`.

**Only 9 workspaces, so `<Super>0` is unbound.** The workspace-10 bindings are
cleared on purpose. If you want a 10th, set `num-workspaces=10` under
`[desktop/wm/preferences]` and restore
`switch-to-workspace-10=['<Super>0']`.

**Machine-specific bits in `.zshrc`.** Some aliases and `PATH` entries point
at tools that only exist on my main machine (Vivado, Libero, `/media/Dados/…`,
`athena_login`). They're harmless elsewhere but won't work.
