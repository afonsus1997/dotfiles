# tmux cheat sheet

From `home/.tmux.conf`. Tested on tmux 3.8.

**The prefix is `Ctrl+k`, not `Ctrl+b`.** Press it twice to send a literal
`Ctrl+k` through to the program inside.

Most of the day-to-day bindings are prefix-*less* (`bind -n`), on Alt. Windows
and panes are numbered from 1.

## Panes

| Key | Does |
| --- | --- |
| `Alt+\` | split left/right, in the same directory |
| `Alt+-` | split top/bottom, in the same directory |
| `Alt+h/j/k/l` | focus the pane left / down / up / right |
| `Alt+q` | kill the pane |
| `Ctrl+k` then `Ctrl+h/j/k/l` | resize by 15 cells - hold the last key to repeat |

The stock `"` and `%` splits are unbound; use `Alt+\` and `Alt+-`.

## Windows

| Key | Does |
| --- | --- |
| `Alt+Enter` | new window, in the same directory |
| `Alt+1`…`Alt+9` | go to window 1-9 |
| `Ctrl+k` then `c` / `&` / `,` | new / kill / rename window (tmux defaults) |

## Sessions

Nothing custom here, so the defaults apply after the `Ctrl+k` prefix: `d`
detach, `s` session list, `w` window list, `$` rename session, `?` list every
binding.

```sh
tmux new -s name     # new named session
tmux a -t name       # attach (just `tmux a` for the last one)
tmux ls              # list sessions
```

## Mouse and copying

The mouse is on: click to focus a pane, drag a border to resize, scroll to enter
copy mode. Releasing a drag-selection copies it to both the primary selection
and the clipboard through `xclip`, so middle-click and `Ctrl+Shift+V` both work.
`tmux-yank` is installed with `@yank_selection_mouse 'clipboard'`.

Copy mode by keyboard: `Ctrl+k` then `[`, move, `Space` to start the selection,
`Enter` to copy, `q` to leave.

## Config

| Key | Does |
| --- | --- |
| `Ctrl+k` then `F5` | reload `~/.tmux.conf` |

`escape-time` is 0, so `Esc` in vim doesn't lag. `default-terminal` is
`screen-256color`.

## Plugins (tpm)

`tpm`, `tmux-sensible`, `tmux-better-mouse-mode`, `tmux-yank`, loaded from
`~/.tmux/plugins/tpm`.

| Key | Does |
| --- | --- |
| `Ctrl+k` then `I` | install the plugins listed in the config |
| `Ctrl+k` then `U` | update them |
| `Ctrl+k` then `Alt+u` | remove plugins no longer listed |

First-time setup, if `~/.tmux/plugins/tpm` is missing:

```sh
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```
