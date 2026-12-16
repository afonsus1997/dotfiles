# Cheat sheets

One page per tool in this repo, written from the configs themselves rather than
from upstream defaults - so if a key is listed here, it's bound here.

| Sheet | Covers |
| --- | --- |
| [cinnamon.md](cinnamon.md) | `cinnamon/cinnamon.dconf` - window snapping, workspaces, launchers, gestures |
| [i3.md](i3.md) | `home/.config/i3/config` - focus/move, layouts, modes, workspace groups |
| [zsh.md](zsh.md) | `home/.zshrc` - keys, aliases, functions, starship prompt, plugin load order |
| [tmux.md](tmux.md) | `home/.tmux.conf` - the `Ctrl+k` prefix and the Alt bindings |
| [kitty.md](kitty.md) | `home/.config/kitty/kitty.conf` - the terminal `Super+Return` opens, plus the alacritty and WezTerm configs |

Installing any of it is in the [top-level README](../README.md).

## The ones that catch people out

| Key | Why |
| --- | --- |
| `Ctrl+k` | the tmux prefix - **not** `Ctrl+b`. Twice to send a literal `Ctrl+k` |
| `j` `k` `l` `;` | i3's direction keys, one to the right of vim's |
| `Super+Arrow` | snaps the window in Cinnamon, moves focus in i3 |
| `Super+p` | moves the *window* in Cinnamon, the whole *workspace* in i3 |
| `cd`, `cat`, `ls` | aliased to `z`, `batcat`, `lsd` - `ccd`, `ccat`, `/bin/ls` for the originals |
| `Esc` `Esc` | prepends `sudo` to the command you just ran |
| `Ctrl+k` then `Ctrl+r` | restore the saved tmux sessions by hand (it's automatic on server start) |

## Same key, both sessions

`cinnamon.dconf` mirrors the i3 config wherever Cinnamon has an equivalent:

| Key | Does |
| --- | --- |
| `Super+Return` / `Super+Shift+Return` | kitty + tmux / nemo |
| `Super+d` / `Super+w` | `rofi -show run` / `rofi -show` |
| `Super+1…9` / `Super+Shift+1…9` | switch to / move window to workspace |
| `Super+f` / `Super+Ctrl+space` | fullscreen / sticky |
| `Super+Shift+q` / `Super+Escape` | close window / `xkill` |
| `Super+b` | toggle the bar / the panels |
| `Print` / `Ctrl+Print` | `flameshot gui` / `flameshot full` |
| `Super+Shift+x` / `Super+Ctrl+u` | cinnamon-settings / pavucontrol |
| `Alt+Shift` | switch between the pt and us(intl) layouts |

What doesn't carry over is the tiling half of i3 - muffin has no gaps, splits,
stacked/tabbed layouts or focus-by-direction. See the
[i3-style keybindings](../README.md#i3-style-keybindings) section of the README.
