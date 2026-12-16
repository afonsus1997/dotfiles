# zsh cheat sheet

From `home/.zshrc`, installed by `install_shell.sh` / `install_shell_arch.sh`.
Tested on zsh 5.9.

The stack: oh-my-zsh for plugins, **starship** for the prompt (so `ZSH_THEME="AM"`
only still supplies the git-status helpers - starship overwrites `PROMPT`),
zsh-autocomplete for the completion menu, fzf and zoxide on top.

## Keys

| Key | Does |
| --- | --- |
| `Tab` | completion menu - type `**` first (`cd **<Tab>`) to send it to fzf instead |
| `Ctrl+R` | fzf history search |
| `Ctrl+T` | fzf file picker, pastes the path |
| `Alt+C` | fzf directory picker, `cd`s into it |
| `Ctrl+H` | zsh-autocomplete's menu of history lines matching what's typed so far |
| `Ctrl+O` | open `yazi`, and `cd` to wherever you left it (`q` to quit, `Q` to quit without cd) |
| `↑` / `↓` | plain line-or-history - deliberately *not* the autocomplete menu |
| `Alt+P` / `Alt+N` | history search backward / forward on the current prefix |
| `→` | accept the grey autosuggestion |
| `Esc` `Esc` | prepend `sudo` to the last command (or the current line) |
| `Alt+←` / `Alt+→` | back / forward through directory history |
| `Alt+↑` | `cd ..` |

## Commands that aren't what they say

| You type | You get |
| --- | --- |
| `ls`, `ll`, `la` | `lsd`, `lsd -alF`, `lsd -A` - `la` is defined as `ls -A`, and zsh expands that `ls` through its own alias |
| `l` | nothing: it expands to `lsd -CF`, and lsd rejects `-C` |
| `cat` | `batcat` - `ccat` is the real `/bin/cat` |
| `cd` | `z` (zoxide) - `ccd` is the builtin; `zi` picks interactively |
| `vim`, `nv` | `nvim` |
| `make` | `remake` |
| `update` | `yay -Syu`, or pacman/apt depending on the machine |

## Aliases

| Alias | Does |
| --- | --- |
| `ldot` | list dotfiles only |
| `ff <name>` | `find . -type f -name` |
| `cpv` / `cpg` | copy with a progress bar (`rsync -ah --info=progress2` / `-avz`) |
| `pwdcp` | copy the current path to the clipboard |
| `logs` | `tail -f` every text log under `/var/log` |
| `alert` | notify when a long command finishes - `sleep 10; alert` |
| `update` | `apt update && apt upgrade` (Debian/Mint only) |
| `weather` | `curl wttr.in/Lisbon` |
| `mixer` | `alsamixer` |
| `lnexample` | prints the `ln -s` argument order, for when you forget it |
| `rr` | rickroll |

## Functions

| Function | Does |
| --- | --- |
| `x <file>` | unpack anything (the `extract` plugin - more formats than the function below) |
| `extract <file>` | the older hand-rolled version: tar.bz2/tar.gz/bz2/rar/gz/tar/tbz2/tgz/zip/Z/7z |
| `copypath` / `copyfile <f>` | the cwd / a file's contents to the clipboard |
| `y` | yazi, then `cd` to the directory you exited in - this is what `Ctrl+O` runs |
| `ranger-cd` | the same with ranger, which `Ctrl+O` used to open |
| `lfcd` | same idea with `lf`, if `lf` is installed |
| `timezsh` | time 10 shell startups - use it after adding anything to `.zshrc` |
| `sc-status`, `sc-restart`, … | `systemctl` shorthands, from the `systemd` plugin |
| `pip3.7` | `python3.7 -m pip` |

## Work aliases

**Embedded / ISTSAT**

| Alias | Does |
| --- | --- |
| `sat` | `cd ~/Github/ISTSAT-Software` |
| `flash-obc` / `flash-eps` / `flash-com` / `flash-pl` | `make flashP` with that subsystem's `PROJECT` and `TARGET_ARCH` |
| `ISTSATscreen` | `~/ISTSAT-screenlayout.sh` |
| `flatsatpipe` / `safesatpipe` | SSH tunnel port 6969 to the flatsat / safesat EGSE |

**FPGA / EDA** - `srcvivado` (Vivado 2023.2 settings), `vitis` (classic, light
GTK theme), `hdl-oss` (oss-cad-suite environment), `lcc` (Versat compiler).
Libero, ModelSim and SynplifyPro are on `PATH`, with their license servers in
`LM_LICENSE_FILE` / `SNPSLMD_LICENSE_FILE`.

**Other** - `vpnup` / `vpndown` (`wg-quick@wg0`), `athena_login`,
`manjaromouse` (reload `psmouse` when the touchpad dies).

## Prompt

Starship, configured in `home/.config/starship.toml`:

```
[~/path] ❯                        took 3s | user@192.168.1.5 [branch]
```

Left is the directory and `❯` (red `✖` on a non-zero exit, `#` as root). Right is
the command duration when it ran over 2s, then `user@ip` and the git branch. The
hostname and local IP show even outside SSH.

Ctrl+H goes through a wrapper widget rather than binding zsh-autocomplete's
widget by name. `bindkey` accepts a name for a widget that doesn't exist and
only fails when the key is pressed - `No such widget ...` - so a rename upstream
leaves a binding that looks fine until you use it. That had already happened
once: the widget was `history-search-menu`, it's `history-search-backward` now.

## History

`HISTSIZE` and `SAVEHIST` are both 100000, in `~/.zsh_history`, shared live
between every open shell, with duplicates collapsed to their newest entry.

A command typed with a leading space isn't recorded (`hist_ignore_space`), and
`hist_verify` means a `!!` or `!$` expansion is put on the line for you to look
at rather than run straight away.

## direnv

Installed and hooked in. Drop an `.envrc` in a project root and it's sourced on
`cd` into the directory and unsourced on the way out - which is what the
`srcvivado`, `hdl-oss` and `LM_LICENSE_FILE` lines in `.zshrc` are doing by
hand:

```sh
echo 'source /media/Dados/Xilinx_vers/2023_2/Vivado/2023.2/settings64.sh' > .envrc
direnv allow     # once per .envrc, and again after every edit
```

## Other tools the installers set up

`delta` (git diffs - the installers point `core.pager` at it), `lazygit`,
`tldr`/tealdeer, `tree`, `ncdu`, `trash-cli` (`trash-put` instead of `rm`),
`pkgfile` (backs `command-not-found`; the db comes from `sudo pkgfile --update`),
`yazi` with `7zip`/`ffmpeg`/`poppler` behind its archive, video and PDF previews.

Yazi's *image* previews need a terminal that implements an inline image
protocol. Alacritty implements none - not Kitty's graphics protocol, not Sixel -
so images show as nothing. `chafa` gives a blocky ASCII fallback that works
anywhere; the real fix is a terminal that supports the protocol, e.g. the kitty
config in this repo. Either way, because `Super+Return` starts tmux, tmux has to
be told to let the escape sequences through:

```tmux
set -g allow-passthrough on
```

On the desktop side: `copyq` for clipboard history (autostarted from
`home/.config/autostart/copyq.desktop`, tray icon, `copyq toggle` opens it),
`fastfetch`, and the Nemo context-menu extensions - `nemo-preview` adds
spacebar quick-look.

## Plugins

oh-my-zsh: `git`, `zsh-autosuggestions`, `vscode`, `colored-man-pages`, `sudo`,
`dirhistory`, `copypath`, `copyfile`, `extract`, `command-not-found`,
`archlinux`, `systemd`, `safe-paste`.
Separately: `zsh-syntax-highlighting` (from the system package - the `.zshrc`
checks both the Debian and Arch paths), `zsh-autocomplete` (vendored under
`$ZSH/others/`), `fzf`, `zoxide`, `starship`.

Load order matters and the config comments say so: syntax-highlighting before
zsh-autocomplete, zsh-autocomplete before oh-my-zsh runs `compinit`. fzf is
sourced last, which is why it, and not the earlier `bindkey` block, owns
`Ctrl+R`.

## Profiling a slow startup

`zmodload zsh/zprof` is already at the top of the file, so:

```sh
zprof        # in a fresh shell - the most expensive loads, ranked
timezsh      # 10 timed startups
```
