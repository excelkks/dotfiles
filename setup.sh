#!/usr/bin/env bash

set -Eeuo pipefail

# Resolve dotfiles repository location
DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

# Create a symlink, backing up existing files if necessary
create_symlink() {
    if [[ $# -ne 2 ]]; then
        echo "Usage: create_symlink <source> <destination>" >&2
        return 2
    fi

    local src="$1"
    local dest="$2"
    local backup

    # Check source
    if [[ ! -e "$src" && ! -L "$src" ]]; then
        echo "Error: source does not exist: $src" >&2
        return 1
    fi

    # Create parent directory
    mkdir -p -- "$(dirname -- "$dest")"

    # Skip if already linked correctly
    if [[ -L "$dest" && "$(readlink -- "$dest")" == "$src" ]]; then
        echo "Skip: $dest"
        return 0
    fi

    # Backup existing destination
    if [[ -e "$dest" || -L "$dest" ]]; then
        backup="${dest}.bak"

        # Avoid overwriting an existing backup
        if [[ -e "$backup" || -L "$backup" ]]; then
            backup="${dest}.bak.$(date +%Y%m%d%H%M%S)"
        fi

        if [[ -e "$backup" || -L "$backup" ]]; then
            backup="${backup}.$$"
        fi

        mv -- "$dest" "$backup"
        echo "Backup: $dest -> $backup"
    fi

    # Create symlink
    ln -s -- "$src" "$dest"
    echo "Link: $dest -> $src"
}

# Setup dotfiles
create_symlink "$DOTFILES_DIR/.config/nvim" "$HOME/.config/nvim"
create_symlink "$DOTFILES_DIR/.config/tmux" "$HOME/.config/tmux"
create_symlink "$DOTFILES_DIR/.config/zsh" "$HOME/.config/zsh"
create_symlink "$DOTFILES_DIR/.tmux.conf" "$HOME/.tmux.conf"
create_symlink "$DOTFILES_DIR/.zshenv" "$HOME/.zshenv"

create_symlink "$DOTFILES_DIR/.local/bin/pwd_w" "$HOME/.local/bin/pwd_w"

echo "Dotfiles setup completed!"

