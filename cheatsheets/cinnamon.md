# Cinnamon cheat sheet

Everything here comes from `cinnamon/cinnamon.dconf`, loaded by
`install_cinnamon.sh` / `install_cinnamon_arch.sh`. The bindings mirror the i3
config wherever Cinnamon has an equivalent, so see [i3.md](i3.md) for the other
half. Tested on Cinnamon 6.8.

## Windows

| Key | Does |
| --- | --- |
| `Super+Left` / `Super+Right` | snap to the left / right half |
| `Super+Up` | maximize (`tile-maximize` is on, so it doesn't tile the top half) |
| `Super+Down` | unmaximize, or snap to the bottom half if not maximized |
| `Super+f` | fullscreen |
| `Super+Ctrl+space` | sticky (show on all workspaces) |
| `Super+Shift+q` / `Alt+F4` | close |
| `Super+Escape` | `xkill` (click a window to kill it) |
| `Alt+Tab` / `Shift+Alt+Tab` | next / previous window |
| `Alt+F10` / `Alt+F5` | toggle maximized / unmaximize (Cinnamon stock) |

Drag a window to a screen edge for the same snapping with the tile HUD. The
`gTile` extension does grid tiling; `cinnamon-maximus` strips the titlebar off
maximized windows.

## Workspaces

Nine of them, in a single row - `switch-to-workspace-up`/`down` are no-ops and
are left unbound on purpose, as are the workspace-10 bindings.

| Key | Does |
| --- | --- |
| `Super+1`…`Super+9` | switch to workspace |
| `Super+Shift+1`…`Super+Shift+9` | move window to workspace |
| `Super+Ctrl+Left` / `Super+Ctrl+Right` | previous / next workspace |
| `Super+Tab` / `Super+Shift+Tab` | next / previous workspace |

The numbered bindings are each listed twice in the dump, as `<Shift><Super>1`
and `<Shift><Super>exclam`: the digit is matched by keycode and survives a
layout switch, the shifted symbol is what Cinnamon's keyboard GUI writes.

## Monitors

| Key | Does |
| --- | --- |
| `Super+p` / `Super+Shift+p` | move window to the monitor on the left / right |
| `Super+Shift+Left` / `Super+Shift+Right` | same (Cinnamon's stock pair) |

`Super+p` moves the *window* here; in i3 the same key moves the whole
*workspace* to the other output.

## Launchers and tools

| Key | Runs |
| --- | --- |
| `Super+Return` | `alacritty -e tmux` |
| `Super+Shift+Return` | `nemo` |
| `Super+d` | `rofi -show run` |
| `Super+w` | `rofi -show` (window switcher) |
| `Print` / `Ctrl+Print` | `flameshot gui` / `flameshot full` |
| `Super+b` | `cinnamon-toggle-panels` (i3's `bar mode toggle`) |
| `Super+Shift+x` | `cinnamon-settings` |
| `Super+Ctrl+u` | `pavucontrol` |

`Super+b` needs `cinnamon/toggle-panels.sh`, which the installers copy to
`~/.local/bin/cinnamon-toggle-panels`. Cinnamon's own screenshot bindings are
cleared so `Print` reaches flameshot; `Shift+Print` and `Alt+Print` still work.

## Nemo

Preferences live in `cinnamon/nemo.dconf`, loaded by the same installer as
`cinnamon.dconf`. Only a handful of keys are tracked; everything else is left at
Cinnamon's defaults.

| Key | Why |
| --- | --- |
| `show-hidden-files=true` | `Ctrl+H` toggles it per-window anyway |
| `thumbnail-limit=64 MiB` | the default is **1 MiB**, so anything off a phone or camera showed no thumbnail |

Plugins are all enabled - `disabled-extensions`, `disabled-actions` and
`disabled-scripts` under `org.nemo.plugins` are empty lists, which is the
default. The extensions come from distro packages, not from this repo:

| Package | Adds |
| --- | --- |
| `nemo-fileroller` | compress / extract in the context menu |
| `nemo-image-converter` | resize and rotate images in place |
| `nemo-share` | Samba sharing on a folder's context menu |
| `nemo-preview` | **spacebar quick-look**, the way macOS does it |
| `nemo-seahorse` | GPG sign / encrypt / decrypt / verify / import |
| `nemo-terminal` | a terminal pane inside the window that follows the folder |

### nemo-terminal

`F4` toggles a terminal pane in the Nemo window. Browse to a folder and the
shell `cd`s there with you - and it works the other way too, configurably.

| Setting | Default | Note |
| --- | --- | --- |
| `terminal-hotkey` | `F4` | |
| `default-follow-mode` | `Terminal follows Nemo` | the other way is `Nemo follows terminal` |
| `default-visible` | `true` | the pane is open in every new window; set false to make F4 opt-in |
| `terminal-position` | `top` | or `bottom` |
| `default-terminal-height` | `5` | lines - worth raising |
| `terminal-shell` | `''` | empty means `$SHELL`, so zsh with your prompt and aliases |

`nemo-terminal-prefs` opens a GUI for these, or set them under
`org.nemo.extensions.nemo-terminal`. They're inside `/org/nemo/`, so
`backup_cinnamon.sh` picks them up once you change one.

It's a Python extension (`/usr/share/nemo-python/extensions/`), so it needs
`nemo-python` - which is also the dependency for `nemo-media-columns`,
`nemo-emblems`, `nemo-audio-tab`, `nemo-compare` and `nemo-repairer`, all in
`extra` if you want them.

`nemo-preview` isn't a Nemo extension - it registers the D-Bus service
`org.nemo.Preview` and Nemo calls it when you press space. The others are
`.so`s in `/usr/lib/nemo/extensions-3.0/`, and nemo-seahorse drops five
`.nemo_action` files in `/usr/share/nemo/actions/`. A newly installed extension
needs `nemo -q` (or a logout) before a running Nemo picks it up.

Toggle any of them in **Nemo → Edit → Plugins**.

## Clipboard history

Cinnamon has none built in, so `copyq` is installed and autostarted (its tray
icon opens the history; `copyq toggle` does it from a terminal or a keybinding).
It replaces the `clipit` the i3 autostart used to call, which isn't packaged on
Arch.

## Keyboard layouts

`Alt+Shift` switches between `pt` and `us(intl)`, same as the i3 config's
`setxkbmap`. `Super+space` is bound to the same action as a fallback, in case
the modifier-only accelerator doesn't register.

## Touchpad gestures

| Gesture | Does |
| --- | --- |
| 2-finger swipe ←/→/↑/↓ | tile the window that way |
| 3-finger swipe ←/→ | next / previous workspace |
| 3-finger swipe ↑ / ↓ | Expo / overview |
| 4-finger swipe ↑ / ↓ | volume up / down |
| 4-finger swipe ←/→ | move window to the previous / next workspace |
| 3-finger tap | play/pause |

## Changing a binding

Edit it in Cinnamon's keyboard settings, then re-dump so the repo keeps it:

```sh
./backup_cinnamon.sh          # rewrites cinnamon/cinnamon.dconf
```

Or edit `cinnamon/cinnamon.dconf` and push it out:

```sh
dconf load /org/cinnamon/ < cinnamon/cinnamon.dconf
```

A single key, without touching the file:

```sh
gsettings set org.cinnamon.desktop.keybindings.wm push-tile-left "['<Super>Left']"
gsettings get org.cinnamon.desktop.keybindings.wm push-tile-left
```

`dconf load` only writes the keys present in the file - it doesn't reset the
ones left out. That's why keys meant to be empty are written as `@as []`.

Restart Cinnamon with `Ctrl+Alt+Esc` after bigger changes; keybindings apply
immediately.
