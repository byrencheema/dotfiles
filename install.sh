#!/bin/bash

set -euo pipefail

echo "======================================"
echo "    Setting Up Fresh Dev Environment  "
echo "======================================"

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link_path() {
    local source="$1"
    local target="$2"

    if [ -L "$target" ]; then
        rm "$target"
    elif [ -e "$target" ]; then
        local backup="${target}.backup.$(date +%Y%m%d-%H%M%S)"
        echo "Backing up $target to $backup"
        mv "$target" "$backup"
    fi

    ln -s "$source" "$target"
}

if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "Error: This script is designed for macOS only."
    exit 1
fi

# install homebrew
if ! command -v brew &> /dev/null; then
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    if [[ $(uname -m) == "arm64" ]]; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
else
    echo "Homebrew already installed."
fi

# install packages from brewfile
if [ -f "$DOTFILES_DIR/Brewfile" ]; then
    echo "Installing packages from Brewfile..."
    brew bundle --file="$DOTFILES_DIR/Brewfile"
else
    echo "Warning: Brewfile not found. Skipping package installation."
fi

# install claude code
if ! command -v claude &> /dev/null; then
    echo "Installing Claude Code..."
    curl -fsSL https://claude.ai/install.sh | bash
fi

# create directories
echo "Creating config directories..."
mkdir -p ~/.config
mkdir -p ~/.config/ghostty

# symlink configs
echo "Creating symlinks..."

ln -sf "$DOTFILES_DIR/zshrc" ~/.zshrc
ln -sf "$DOTFILES_DIR/aliases" ~/.aliases
ln -sf "$DOTFILES_DIR/p10k.zsh" ~/.p10k.zsh

if [ -f "$DOTFILES_DIR/gitconfig" ]; then
    ln -sf "$DOTFILES_DIR/gitconfig" ~/.gitconfig
fi

if [ -f "$DOTFILES_DIR/tmux.conf" ]; then
    ln -sf "$DOTFILES_DIR/tmux.conf" ~/.tmux.conf
fi

link_path "$DOTFILES_DIR/gitignore_global" ~/.gitignore_global

# claude code, with codex sharing the same instructions
mkdir -p ~/.claude/skills ~/.codex
link_path "$DOTFILES_DIR/config/claude/CLAUDE.md" ~/.claude/CLAUDE.md
link_path "$DOTFILES_DIR/config/claude/settings.json" ~/.claude/settings.json
link_path "$DOTFILES_DIR/config/claude/statusline-command.sh" ~/.claude/statusline-command.sh
link_path "$DOTFILES_DIR/config/claude/skills/unslop" ~/.claude/skills/unslop
link_path "$DOTFILES_DIR/config/claude/CLAUDE.md" ~/.codex/AGENTS.md

# herdr keeps logs and sockets in this folder, so link the files and not the folder
mkdir -p ~/.config/herdr
link_path "$DOTFILES_DIR/config/herdr/config.toml" ~/.config/herdr/config.toml
link_path "$DOTFILES_DIR/config/herdr/prompts.tsv" ~/.config/herdr/prompts.tsv
link_path "$DOTFILES_DIR/config/herdr/bin" ~/.config/herdr/bin
herdr integration install claude
herdr integration install codex
mkdir -p ~/.claude/skills/herdr
herdr --skill > ~/.claude/skills/herdr/SKILL.md

# install powerlevel10k
if [ ! -d ~/powerlevel10k ]; then
    echo "Installing Powerlevel10k..."
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ~/powerlevel10k
fi

# karabiner replaces a symlinked karabiner.json with a plain file, so link the whole directory
link_path "$DOTFILES_DIR/config/karabiner" ~/.config/karabiner
ln -sf "$DOTFILES_DIR/config/ghostty/config" ~/.config/ghostty/config

# nvim/lazyvim - symlink entire directory
link_path "$DOTFILES_DIR/config/nvim" ~/.config/nvim

echo ""
echo "======================================"
echo "    Setup Complete! 🚀"
echo "======================================"
echo ""
echo "Next steps:"
echo "  1. Restart your terminal or run: source ~/.zshrc"
echo "  2. Open Ghostty terminal"
echo "  3. Configure Git with your email:"
echo "     git config --global user.email 'your@email.com'"
echo ""
