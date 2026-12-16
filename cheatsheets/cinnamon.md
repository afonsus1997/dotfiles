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
