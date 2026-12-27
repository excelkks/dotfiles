# Oh My Zsh installation directory
export ZSH="$HOME/.oh-my-zsh"

# Theme
ZSH_THEME="robbyrussell"

# Plugins
plugins=(
    git
    sudo
    z
)

# Load Oh My Zsh
source "$ZSH/oh-my-zsh.sh"

alias vim=nvim
export PATH="$HOME/.local/bin:$PATH"
