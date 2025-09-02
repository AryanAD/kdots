# -------------------------------
# 🚀 Fastfetch 
# -------------------------------
fastfetch

# -------------------------------
# ⚡ Powerlevel10k Instant Prompt
# -------------------------------
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Suppress Powerlevel10k startup warning
typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet

# -------------------------------
# 📦 Oh My Zsh Setup
# -------------------------------
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
  sudo
  colored-man-pages
  command-not-found
)

source $ZSH/oh-my-zsh.sh

# -------------------------------
# 🧠 Shell Behavior
# -------------------------------
ENABLE_CORRECTION="true"         # Command autocorrection
setopt prompt_subst              # Enable prompt substitution

# History settings
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt append_history
setopt inc_append_history

# Case-insensitive tab completion
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# Enable autocompletion
autoload -Uz compinit
compinit

# -------------------------------
# 🔧 Aliases and Config
# -------------------------------
alias ls='ls --color=auto'
alias ll='ls -lah'
alias la='ls -A'

# Lesspipe for smarter `less`
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# Autosuggest highlight color
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'

# Optional Homebrew path (macOS only, safe on Linux)
export PATH="/opt/homebrew/bin:$PATH"

# -------------------------------
# 🎨 Syntax Highlighting
# -------------------------------
source ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# -------------------------------
# 💅 Powerlevel10k Prompt
# -------------------------------
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

export PATH=$PATH:/home/archuser/.spicetify
