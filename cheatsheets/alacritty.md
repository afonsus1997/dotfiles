# Alacritty cheat sheet

From `home/.config/alacritty/alacritty.toml`. Tested on Alacritty 0.17.
`Super+Return` in both i3 and Cinnamon opens `alacritty -e tmux`, so the
[tmux bindings](tmux.md) sit on top of these.

## Custom bindings

| Key | Does |
| --- | --- |
| `Ctrl+Shift+U` | hint mode: labels every URL on screen, type the label to open it |
| `Ctrl+Shift+H` | opens `btop` in a new Alacritty window |

Hint labels come from the `jfkdls;ahgurieowpq` alphabet. `Ctrl+Shift+H` goes
through `i3-msg`, so it only works in an i3 session.

## Stock bindings worth knowing

| Key | Does |
| --- | --- |
| `Ctrl+Shift+C` / `Ctrl+Shift+V` | copy / paste |
| `Shift+Insert` | paste the primary selection |
| `Ctrl+Shift+F` / `Ctrl+Shift+B` | search forward / backward |
| `Ctrl+Shift+Space` | vi mode - `hjkl` to move, `v` select, `y` copy, `/` search, `Esc` out |
| `Shift+PageUp` / `Shift+PageDown` | scroll a page |
| `Shift+Home` / `Shift+End` | scroll to the top / bottom of the scrollback |
| `Ctrl+=` / `Ctrl+-` / `Ctrl+0` | font bigger / smaller / reset |
| `Ctrl+L` | clear the screen |

`man 5 alacritty-bindings` lists every default.

## What the config sets

- **Theme** - imported from `themes/themes/hyper.toml`, with the background
  forced to pure black. `themes/` is the
  [alacritty-theme](https://github.com/alacritty/alacritty-theme) submodule, so
  `git submodule update --init` has to have run; to try another one, point the
  `import` at a different file in `themes/themes/`.
- **Font** - Hack Nerd Font 13, with `builtin_box_drawing` on so box-drawing
  characters line up.
- **Window** - no decorations, dynamic padding and title, opacity 1.0.
- **Scrollback** - 10000 lines, 3 lines per scroll step.
- **Cursor** - blinking block.
- **`TERM`** - `xterm-256color`.

The `import` key lives under `[general]`. At the top level it still parses, but
0.13 deprecated it and Alacritty warns on every start:

```
[WARN] Config warning: import has been deprecated
```

## Editing it

The config reloads on save - no restart. To check a file before trusting it:

```sh
alacritty migrate --dry-run         # prints the parsed config, warns on deprecated keys
alacritty msg config -w -1 window.opacity=0.8   # try a value in the running window
```

## The other two terminals

Both are kept in the repo but neither is the one bound to `Super+Return`:

- `home/.config/kitty/kitty.conf` - Hack Nerd Font 16, block cursor, 2000 lines
  of scrollback, no audio bell. Kitty's own bindings are all stock
  (`Ctrl+Shift+Enter` new window, `Ctrl+Shift+T` new tab, `Ctrl+Shift+C/V`).
- `home/.wezterm.lua` - Abernathy scheme on a black background, font size 15,
  50% window opacity, tab bar hidden when there's a single tab, and `Alt+Enter`
  freed up (it's a tmux binding) by disabling WezTerm's default assignment.
