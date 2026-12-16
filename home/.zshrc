zmodload zsh/zprof


#export TERM=xterm-color

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="AM"

autoload zcalc

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to automatically update without prompting.
# DISABLE_UPDATE_PROMPT="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder
#source $HOME/.oh-my-zsh/plugins/calc/calc.plugin.zsh

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
# All of these ship with oh-my-zsh - nothing to install.
#   sudo              Esc Esc prepends sudo to the last command
#   dirhistory        Alt+Left/Right through directory history, Alt+Up for ..
#   copypath/copyfile the cwd / a file's contents to the clipboard
#   extract           `x <archive>` for any format (the extract() below predates it)
#   command-not-found suggests the package for an unknown command; on Arch it
#                     needs pkgfile and a populated db (sudo pkgfile --update)
#   archlinux         pacman/yay aliases, no-ops off Arch
#   systemd           sc-* aliases (sc-restart, sc-status, …)
#   safe-paste        a multi-line paste doesn't run before you press Enter
plugins=(git zsh-autosuggestions vscode colored-man-pages
         sudo dirhistory copypath copyfile extract command-not-found
         archlinux systemd safe-paste)
#disabled: zsh-syntax-highlighting

# zsh-syntax-highlighting must load before zsh-autocomplete, or it warns about
# unhandled ZLE widgets (recent-paths, history-search-menu)
# Debian/Ubuntu and Arch package it in different places
for _zsh_hl in /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
               /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh; do
  [ -f "$_zsh_hl" ] && source "$_zsh_hl" && break
done
unset _zsh_hl
# zsh-autocomplete must load before oh-my-zsh runs compinit
source $ZSH/others/zsh-autocomplete/zsh-autocomplete.plugin.zsh

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"




###################### AM CONFIGS #########################

### MISC Configs


# History. HISTCONTROL and HISTFILESIZE used to be here; both are bash-only and
# did nothing, while HISTSIZE=1000 capped the in-memory history well below
# SAVEHIST, so older commands were dropped before they could be written out.
# HISTSIZE must be >= SAVEHIST: it's the in-memory list the save is taken from.
HISTSIZE=100000
SAVEHIST=100000
setopt HIST_IGNORE_ALL_DUPS   # a repeated command keeps only its newest entry
setopt HIST_REDUCE_BLANKS
setopt INC_APPEND_HISTORY     # write as you go, not just on exit
# oh-my-zsh already sets: extended_history, hist_ignore_dups, hist_ignore_space,
# hist_expire_dups_first, hist_verify, share_history.

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
# shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1).
# Debian calls it lesspipe, Arch lesspipe.sh and it needs LESSOPEN set by hand.
if (( $+commands[lesspipe] )); then
  eval "$(SHELL=/bin/sh lesspipe)"
elif (( $+commands[lesspipe.sh] )); then
  export LESSOPEN="|lesspipe.sh %s"
fi

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors
export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'


### Functions


# Superseded by the `extract` plugin's `x` command, kept because the muscle
# memory is older than the plugin.
extract () {
   if [ -f $1 ] ; then
       case $1 in
           *.tar.bz2)   tar xvjf $1    ;;
           *.tar.gz)    tar xvzf $1    ;;
           *.bz2)       bunzip2 $1     ;;
           *.rar)       unrar x $1       ;;
           *.gz)        gunzip $1      ;;
           *.tar)       tar xvf $1     ;;
           *.tbz2)      tar xvjf $1    ;;
           *.tgz)       tar xvzf $1    ;;
           *.zip)       unzip $1       ;;
           *.Z)         uncompress $1  ;;
           *.7z)        7z x $1        ;;
           *)           echo "don't know how to extract '$1'..." ;;
       esac
   else
       echo "'$1' is not a valid file!"
   fi
 }

 # Use lf to switch directories and bind it to ctrl-o
lfcd () {
    tmp="$(mktemp)"
    lf -last-dir-path="$tmp" "$@"
    if [ -f "$tmp" ]; then
        dir="$(cat "$tmp")"
        rm -f "$tmp"
        [ -d "$dir" ] && [ "$dir" != "$(pwd)" ] && cd "$dir"
    fi
}
# bindkey -s '^o' 'lfcd\n'

function ranger-cd() {
    tempfile="$(mktemp -t tmp.XXXXXX)"
    ranger --choosedir="$tempfile" "${@:-$(pwd)}"
    test -f "$tempfile" &&
    if [ "$(cat -- "$tempfile")" != "$(echo -n `pwd`)" ]; then
        cd -- "$(cat "$tempfile")"
    fi  
    rm -f -- "$tempfile"
}


# Yazi, and cd to wherever it was left. `command cat` because cat is aliased to
# bat further down, and bat would mangle a one-line path file.
y() {
  local tmp cwd
  tmp="$(mktemp -t yazi-cwd.XXXXXX)"
  yazi "$@" --cwd-file="$tmp"
  if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
    builtin cd -- "$cwd"
  fi
  rm -f -- "$tmp"
}

# Ctrl+O used to open ranger-cd; yazi is the faster successor and does the same
# cd-on-exit trick. ranger and ranger-cd are both still installed if wanted.
bindkey -s '^o' 'y\n'

# Time 10 interactive startups. GNU time is the `time` package on Arch and
# isn't installed by default, so fall back to the zsh builtin.
timezsh() {
  local shell=${1-$SHELL}
  if (( $+commands[time] )); then
    for i in {1..10}; do command time "$shell" -i -c exit; done
  else
    local TIMEFMT='%E'
    for i in {1..10}; do time "$shell" -i -c exit; done
  fi
}

### Helper Aliases

# some more ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias ldot='ls -ld .*'
alias ff='find . -type f -name'

# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

#Copy with progress status
alias cpv='rsync -ah --info=progress2'

#Shows logs
alias logs="find /var/log -type f -exec file {} \; | grep 'text' | cut -d' ' -f1 | sed -e's/:$//g' | grep -v '[0-9]$' | xargs tail -f"


### AM Aliases

alias lcc='/usr/local/versat/lcc/lcc'
#alias codecomposer='/home/afonsom/ti/ccs920/ccs/eclipse/ccstudio'
alias flatsatpipe='ssh -NTL 6969:localhost:6969 egse-flatsat'
alias safesatpipe='ssh -NTL 6969:localhost:6969 egse-safesat'
alias vpnup='sudo systemctl start wg-quick@wg0 && sudo systemctl status wg-quick@wg0'
alias vpndown='sudo systemctl stop wg-quick@wg0'
alias lnexample='echo ln -s /path/to/file /path/to/symlink'
alias manjaromouse='sudo modprobe -r psmouse && sudo modprobe -a psmouse'
alias mixer='alsamixer'
alias srcvivado='source /media/Dados/Xilinx_vers/2023_2/Vivado/2023.2/settings64.sh'
alias vitis="export GTK_THEME=Adwaita:light && vitis --classic"    

### ISTSAT stuff

alias flash-obc='PROJECT=OBCMain TARGET_ARCH=ARCH_OBC make flashP'
alias flash-eps='PROJECT=EPSMain TARGET_ARCH=ARCH_EPS make flashP'
alias flash-com='PROJECT=COMMain TARGET_ARCH=ARCH_COM make flashP'
alias flash-pl='PROJECT=PLMain TARGET_ARCH=ARCH_PLM4 make flashP'
alias sat='cd ~/Github/ISTSAT-Software'
alias ISTSATscreen='~/ISTSAT-screenlayout.sh'
#source ~/.zshrc_gsctl.sh
#eval(_GSCTL_COMPLETE=source_zsh gsctl)

### Others

#export hostname
export HOSTNAME

export no_proxy=localhost,127.0.0.1,web,webster,xinc,author.xilinx.com,jira.xilinx.com,*.xilinx.com

pip3.7() {
	python3.7 -m pip "$@"
}

#add gcc arm to path
export PATH="$PATH:/opt/gcc-arm/bin"

#add .local/bin to path
export PATH="$PATH:$HOME/.local/bin"

#things
if [ -d ~/bin ]; then
  export PATH="$HOME/bin:$PATH"
fi



# Key repeat rate; only when there is an X display (not over plain SSH)
if [[ -n $DISPLAY ]] && (( $+commands[xset] )); then
  xset r rate 220 40
fi

#Capsim eviroment
export CAPSIM=/opt/Capsim_V6
export LD_LIBRARY_PATH=$CAPSIM/LIBS

#spinWorks stuff
alias athena_login='sudo /home/armr/athena.sh amrm'

# These four shadow real commands. The c-prefixed ones are the originals;
# `command ls` / `\ls` also bypass any alias.
alias ls='lsd'
alias ll='lsd -alF'
# `la` and `l` are defined further up as `ls -A` / `ls -CF`; zsh expands that
# `ls` through the alias above, so they end up as lsd. lsd has no -C (it's
# multi-column already), which left `l` erroring out.
alias l='lsd -F'
# Arch names the binary bat, Debian batcat.
(( $+commands[batcat] )) && alias cat='batcat' || alias cat='bat'
alias ccat='/bin/cat'
alias cd='z'
alias ccd='/bin/cd'


#cmd rick roll because why not?
alias rr='curl -s -L http://bit.ly/10hA8iC | bash'
alias pwdcp='pwd | clipcopy'
alias weather='curl wttr.in/Lisbon'

#use nvim as vim
alias vim='nvim'
alias nv='nvim'
# Whichever package manager this machine actually has.
if (( $+commands[yay] )); then
  alias update='yay -Syu'
elif (( $+commands[pacman] )); then
  alias update='sudo pacman -Syu'
else
  alias update='sudo apt update && sudo apt upgrade'
fi
alias cpg='rsync -avz --progress'
alias make='remake'

export PATH="$PATH:/media/Dados/liberoDocker/v12.1/Libero/bin64"
export PATH="$PATH:/media/Dados/liberoDocker/v12.1/ModelSimPro/modeltech/linuxacoem"
export PATH="$PATH:/media/Dados/liberoDocker/v12.1/SynplifyPro/bin"

# For Floating License from a License Server
export LM_LICENSE_FILE=1702@localhost:$LM_LICENSE_FILE
export SNPSLMD_LICENSE_FILE=1702@localhost:$SNPSLMD_LICENSE_FILE
export LANG=en_US.UTF-8
# <1702> is the port number
# <localhost> is the license server host
#For Node-Locked License
export LM_LICENSE_FILE=/media/Dados/liberoDocker/common/license.dat:$LM_LICENSE_FILE
export SNPSLMD_LICENSE_FILE=/media/Dados/liberoDocker/common/license.dat:$SNPSLMD_LICENSE_FILE
export LD_LIBRARY_PATH=/usr/lib:$LD_LIBRARY_PATH
export LIBRARY_PATH=$LIBRARY_PATH:/usr/local/lib/rawOpenCV/
export LANG=en_US.UTF-8
# export PATH=/usr/local/microsemi/<Libero_current_rel>/Libero/bin:${PATH}

# Add go executable path to PATH variable
if [ -d $HOME/go/bin ] ; then  
    PATH=$HOME/go/bin:$PATH  
fi

eval "$(starship init zsh)"

# Per-directory environments: an .envrc in a project root replaces having to
# remember srcvivado / hdl-oss / the LM_LICENSE_FILE exports by hand.
(( $+commands[direnv] )) && eval "$(direnv hook zsh)"

alias hdl-oss='source /media/Dados/oss-cad-suite/environment'


# ZSH Autocompete configuration (plugin itself is loaded before oh-my-zsh above)

# Configure Tab behavior
bindkey '\t' menu-select
bindkey "$terminfo[kcbt]" menu-select

# Unbind Ctrl-R
bindkey -r '^R'

# Disable history menu on arrow keys
bindkey -M emacs \
    "^[p"   .history-search-backward \
    "^[n"   .history-search-forward \
    "^P"    .up-line-or-history \
    "^[OA"  .up-line-or-history \
    "^[[A"  .up-line-or-history \
    "^N"    .down-line-or-history \
    "^[OB"  .down-line-or-history \
    "^[[B"  .down-line-or-history \
    "^R"    .history-incremental-search-backward \
    "^S"    .history-incremental-search-forward \
    #
bindkey -a \
    "^P"    .up-history \
    "^N"    .down-history \
    "k"     .up-line-or-history \
    "^[OA"  .up-line-or-history \
    "^[[A"  .up-line-or-history \
    "j"     .down-line-or-history \
    "^[OB"  .down-line-or-history \
    "^[[B"  .down-line-or-history \
    "/"     .vi-history-search-backward \
    "?"     .vi-history-search-forward \
    #

# Ctrl+H: zsh-autocomplete's menu of history lines matching what's typed so far.
# This used to name the widget history-search-menu, which zsh-autocomplete has
# since renamed - the name is gone from both `zle -la` and its source. bindkey
# accepts a name for a widget that doesn't exist and only fails when the key is
# actually pressed:
#   No such widget `history-search-menu'
# so the binding had been dead for a while without saying so. The wrapper keeps
# the next rename from turning into an error message again, and matters beyond
# this: Ctrl+H is what some terminals send for Backspace, and the embedded
# nemo-terminal pane doesn't initialise zsh-autocomplete at all.
_am_history_search_menu() {
  if zle -la history-search-backward >/dev/null 2>&1; then
    zle history-search-backward
  else
    zle history-incremental-search-backward
  fi
}
zle -N _am_history_search_menu
bindkey '^H' _am_history_search_menu
# The zstyle context was renamed along with the widget (CONFIGURATION.md).
zstyle ':autocomplete:history-search-backward:*' list-lines all

#add fzf search
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

eval "$(zoxide init zsh)"

# Created by `pipx` on 2025-08-03 14:25:19
