export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="gallifrey"

plugins=(git)

source $ZSH/oh-my-zsh.sh

# -------------------------- 
# PATH ADDITIONS
# -------------------------- 

export PNPM_HOME="/home/nish/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
export PATH="$HOME/.local/bin/:$PATH"
export PATH="$HOME/.local/bin/gcalcli:$PATH"
export PATH=/usr/bin/xelatex:$PATH
export PATH=/usr/bin/nvim:$PATH
export PATH=$PATH:/usr/local/go/bin
export PATH=/usr/local/cuda/bin:$PATH
export LD_LIBRARY_PATH=/usr/local/cuda/lib64${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}


# -------------------------- 
# API KEYS & LIBRARY PATHS 
# --------------------------

[ -f ~/.secrets ] && source ~/.secrets
export NLTK_DATA="$HOME/.local/share/nltk_data" 
export JAVA_HOME="/usr/lib/jvm/java-21-openjdk"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# -------------------------- 
# ALIASES 
# -------------------------- 

alias projects="cd ~/Development/projects/"
alias temp="cd ~/Development/temp/"
alias docs="cd ~/Development/docs/"
alias notes="cd ~/Development/notes/"
[[ "$TERM" == "xterm-kitty" ]] && alias ssh="TERM=xterm-256color ssh"

# Nvim Aliases


nvim_profile() {
  if [[ "$1" == "--profile" && -n "$2" ]]; then
    local profile="nvim-$2"
    shift 2
    NVIM_APPNAME=$profile command nvim "$@"
  else
    command nvim "$@"
  fi
}

alias v="nvim"
alias nv="nvim"
alias vim="nvim"
alias nvnotes="nvim_profile --profile notes"
alias nvn="nvim_profile --profile notes"

alias start="thunar"
alias cal="gcalcli"
alias gcal="gcalcli"

