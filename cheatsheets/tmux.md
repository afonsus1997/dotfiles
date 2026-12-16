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

Windows renumber themselves, so closing window 2 of 4 leaves 1-2-3, not a gap.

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

## Finding things

| Key | Does |
| --- | --- |
| `Ctrl+k` then `F` | tmux-fzf: fuzzy-pick a session, window, pane, command or keybinding |
| `Ctrl+k` then `Tab` | sidebar: a directory tree of the pane's path, in a side pane |

## Sessions survive a reboot

`tmux-resurrect` + `tmux-continuum` save every session, window, pane, working
directory and pane's contents every 15 minutes, and restore them automatically
the next time a tmux server starts. Nothing to press.

| Key | Does |
| --- | --- |
| `Ctrl+k` then `Ctrl+s` | save now |
| `Ctrl+k` then `Ctrl+r` | restore the last save |

Saves live in `~/.local/share/tmux/resurrect/`. The restore brings back the
programs that were running in each pane, not just the shells - `@resurrect-strategy-nvim`
restores an nvim session if there's a `Session.vim`.

## Config

| Key | Does |
| --- | --- |
| `Ctrl+k` then `F5` | reload `~/.tmux.conf` |

`escape-time` is 0, so `Esc` in vim doesn't lag. `default-terminal` is
`tmux-256color` with `terminal-features *:RGB`, which is what gets 24-bit colour
and italics through to programs - tmux can't work that out by itself because
`alacritty.toml` sets `TERM=xterm-256color`. Scrollback is 50k lines (the
default 2k runs out inside one build log), `focus-events` are on for editors,
and `set-clipboard on` means a copy inside tmux reaches the system clipboard
even over SSH. `allow-passthrough on` lets a program talk directly to the
terminal underneath tmux - without it tmux swallows kitty's graphics protocol
and yazi's image previews come out blank.

## Plugins (tpm)

`tpm`, `tmux-sensible`, `tmux-better-mouse-mode`, `tmux-yank`,
`tmux-resurrect`, `tmux-continuum`, `tmux-sidebar` and `tmux-fzf`, loaded from
`~/.tmux/plugins/tpm`.

| Key | Does |
| --- | --- |
| `Ctrl+k` then `I` | install the plugins listed in the config |
| `Ctrl+k` then `U` | update them |
| `Ctrl+k` then `Alt+u` | remove plugins no longer listed |

One gotcha when adding plugins: a plugin's settings are tmux *options*, but a
few are environment variables - `TMUX_FZF_LAUNCH_KEY` is one, and `set -g` on it
fails the whole config with `invalid option`. Use `set-environment -g`.

First-time setup, if `~/.tmux/plugins/tpm` is missing:

```sh
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```
