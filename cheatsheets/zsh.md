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
| `Ctrl+H` | history-search menu for what's typed so far, all matches listed |
| `Ctrl+O` | open `ranger`, and `cd` to wherever you left it |
| `↑` / `↓` | plain line-or-history - deliberately *not* the autocomplete menu |
| `Alt+P` / `Alt+N` | history search backward / forward on the current prefix |
| `→` | accept the grey autosuggestion |

## Commands that aren't what they say

| You type | You get |
| --- | --- |
| `ls`, `ll`, `la` | `lsd`, `lsd -alF`, `lsd -A` - `la` is defined as `ls -A`, and zsh expands that `ls` through its own alias |
| `l` | nothing: it expands to `lsd -CF`, and lsd rejects `-C` |
| `cat` | `batcat` - `ccat` is the real `/bin/cat` |
| `cd` | `z` (zoxide) - `ccd` is the builtin; `zi` picks interactively |
| `vim`, `nv` | `nvim` |
| `make` | `remake` |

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
| `extract <file>` | unpack any of tar.bz2/tar.gz/bz2/rar/gz/tar/tbz2/tgz/zip/Z/7z |
| `ranger-cd` | ranger, then `cd` to the directory you exited in (this is `Ctrl+O`) |
| `lfcd` | same idea with `lf` |
| `timezsh` | time 10 shell startups - use it after adding anything to `.zshrc` |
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

## Plugins

oh-my-zsh: `git`, `zsh-autosuggestions`, `vscode`, `colored-man-pages`.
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
