# kitty cheat sheet

From `home/.config/kitty/kitty.conf`. Tested on kitty 0.51.

kitty is the terminal `Super+Return` opens, in both the i3 and Cinnamon
sessions, running `kitty -e tmux` - so the [tmux bindings](tmux.md) sit on top
of everything here. Alacritty stays installed and configured as a fallback (see
the bottom of this page).

## Why kitty and not alacritty

Alacritty implements no inline image protocol - not kitty's graphics protocol,
not Sixel, not iTerm2's. That's an upstream decision, not a missing setting, and
it means [yazi's](zsh.md) image previews render as nothing. kitty is the
reference implementation of the graphics protocol, so previews are real images
at full resolution.

Because `Super+Return` starts tmux, tmux has to be told to pass those escape
sequences straight through to the terminal, which `.tmux.conf` now does:

```tmux
set -g allow-passthrough on
```

Without it the sequences are swallowed and previews stay blank even on kitty.

## Custom bindings

Both carried over from `alacritty.toml`:

| Key | Does |
| --- | --- |
| `Ctrl+Shift+U` | URL hints, using the `jfkdls;ahgurieowpq` label alphabet |
| `Ctrl+Shift+H` | opens `btop` in a new kitty window |

`Ctrl+Shift+H` used to go through `i3-msg`, so it only worked in an i3 session;
kitty's `launch` does the same thing in any session.

## Stock bindings worth knowing

`kitty_mod` is `Ctrl+Shift`.

| Key | Does |
| --- | --- |
| `Ctrl+Shift+C` / `Ctrl+Shift+V` | copy / paste |
| `Ctrl+Shift+E` | kitty's own hints kitten (URLs) |
| `Ctrl+Shift+P` then `f`/`l`/`w`/`h` | hint a path / line / word / hash |
| `Ctrl+Shift+Enter` / `Ctrl+Shift+T` | new window / new tab (tmux does this better) |
| `Ctrl+Shift+=` / `Ctrl+Shift+-` / `Ctrl+Shift+Backspace` | font bigger / smaller / reset |
| `Ctrl+Shift+F2` | open this config in `$EDITOR` |
| `Ctrl+Shift+Escape` | the kitty shell |
| `Ctrl+Shift+A` then `m`/`l`/`1`/`d` | background opacity up / down / solid / default |
| `Ctrl+Shift+Delete` | clear the terminal and reset |
| `Ctrl+Shift+U` (stock) | unicode input - **overridden here** by the URL hints binding |

`kitty +kitten icat <file>` prints an image straight into the terminal, which is
also the quickest way to check the graphics protocol is alive.

## What the config sets

Everything ported from `alacritty.toml` is in one marked block at the end of
the file; kitty takes the last value for a repeated key, so that block wins over
the defaults written out above it.

- **Colours** - the hyper palette, hand-copied from the alacritty theme
  submodule (pure black background, white foreground, magenta cursor text).
  kitty has no import mechanism pointing at alacritty's TOML, so these are
  literal `color0`…`color15` values. `kitten themes` browses kitty's own.
- **Font** - Hack Nerd Font 13, matching what alacritty rendered.
- **Window** - `hide_window_decorations yes`, 2px padding, opacity 1.0.
- **Scrollback** - 10000 lines.
- **Cursor** - block, blinking.
- **`TERM`** - left at `xterm-kitty`. Don't set it to `xterm-256color` the way
  `alacritty.toml` did: the graphics protocol is discovered through `TERM`, and
  claiming to be another terminal switches image previews back off.

Four keys in the old config (`open_url_modifiers`,
`rectangle_select_modifiers`, `terminal_select_modifiers`,
`resize_draw_strategy`) were from an older kitty and are gone - kitty logged
`Ignoring unknown config key` for each on every start.

## Checking a config edit

kitty reloads on `Ctrl+Shift+F5`, or `SIGUSR1`. There's no offline validator,
but unknown keys are reported at startup:

```sh
kitty --config ~/.config/kitty/kitty.conf sh -c exit 2>&1 | grep -i ignoring
```

## The other two terminals

Still in the repo, still configured, neither bound to `Super+Return`:

- `home/.config/alacritty/alacritty.toml` - Hack Nerd Font 13, hyper theme via
  `[general] import`, no decorations, 10k scrollback, `Ctrl+Shift+U` URL hints
  and `Ctrl+Shift+H` btop. Fine for everything except image previews.
  `man 5 alacritty-bindings` lists its defaults; `alacritty migrate --dry-run`
  validates the file.
- `home/.wezterm.lua` - Abernathy scheme on black, font size 15, 50% window
  opacity, tab bar hidden for a single tab, `Alt+Enter` freed up for tmux. It
  supports both the kitty protocol and Sixel, so it's the other viable choice.
