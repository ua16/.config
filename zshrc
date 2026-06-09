# # Set up the prompt

# autoload -Uz promptinit
# promptinit
# prompt default

setopt histignorealldups
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space

# Use vim binds
bindkey -v

# Keep 1000 lines of history within the shell and save it to ~/.zsh_history:
HISTSIZE=1000
SAVEHIST=1000
HISTFILE=~/.zsh_history

# Use modern completion system
autoload -Uz compinit
compinit

zstyle ':completion:*' auto-description 'specify: %d'
# zstyle ':completion:*' completer _expand _complete _correct _approximate
zstyle ':completion:*' completer _expand _complete _correct
zstyle ':completion:*' format 'Completing %d'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' menu select=2
eval "$(dircolors -b)"
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' list-colors ''
zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
zstyle ':completion:*' matcher-list '' 'm:{a-z}={A-Z}' 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=* l:|=*'
zstyle ':completion:*' menu select=long
zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
zstyle ':completion:*' use-compctl false
zstyle ':completion:*' verbose true

zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'

# Shortcuts to directories
c_user="/mnt/c/Users/Umara"

export PATH=$PATH:"/home/umar/.local/bin"
alias ls="ls --color"
eval "$(starship init zsh)"

source ~/.config/zshscripts/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh



function fld() {
    cd $(/home/umar/scripts/fld)
}

function tld() {
    tmux new-session -d -c $(/home/umar/scripts/fld)
}

function lfcd() {
    # use lf to cd to someplace
    cd "$(command lf -print-last-dir "$@")"
}

# Keybinds

bindkey -s '^o' 'nvim $(fzf --preview="cat {}")\n'
bindkey -s '^l' 'lfcd\n'

bindkey -s '^p' 'fld\n'

alias vim="nvim"
alias nvide="neovide"

export PATH="$PATH:/opt/nvim/bin"

export MANPAGER='nvim +Man!'


export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# opencode
export PATH=/home/umar/.opencode/bin:$PATH
