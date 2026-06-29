#!/bin/bash

# Dotfiles install script
# This script creates symlinks from the home directory to dotfiles in this repo

# Dotfiles directory
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# List of files to symlink (add/remove files as needed)
FILES=".zshrc .aliases .gitconfig .zshenv .zprofile .viminfo .profile"

# Create backup directory
BACKUP_DIR="$HOME/.dotfiles_backup_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"

echo "Installing dotfiles from $DOTFILES_DIR"
echo "Backups will be stored in $BACKUP_DIR"
echo ""

# Loop through files and create symlinks
for file in $FILES; do
    # Check if file exists in dotfiles directory
    if [ ! -f "$DOTFILES_DIR/$file" ]; then
        echo "⚠️  $file not found in dotfiles directory, skipping..."
        continue
    fi

    # If file already exists in home directory
    if [ -f "$HOME/$file" ] || [ -L "$HOME/$file" ]; then
        # Back it up if it's not already a symlink to our dotfiles
        if [ -L "$HOME/$file" ]; then
            link_target=$(readlink "$HOME/$file")
            if [ "$link_target" = "$DOTFILES_DIR/$file" ]; then
                echo "✓ $file already correctly symlinked"
                continue
            fi
        fi

        echo "📦 Backing up existing $file"
        mv "$HOME/$file" "$BACKUP_DIR/"
    fi

    # Create symlink
    echo "🔗 Creating symlink for $file"
    ln -s "$DOTFILES_DIR/$file" "$HOME/$file"
done

# Executables in bin/ → ~/.local/bin (must be on PATH)
if [ -d "$DOTFILES_DIR/bin" ]; then
    mkdir -p "$HOME/.local/bin"
    for exe in "$DOTFILES_DIR"/bin/*; do
        [ -f "$exe" ] || continue
        name=$(basename "$exe")
        chmod +x "$exe"
        ln -sf "$exe" "$HOME/.local/bin/$name"
        echo "🔗 Linked bin/$name → ~/.local/bin/$name"
    done
fi

echo ""
echo "✅ Dotfiles installation complete!"
echo "Backups stored in: $BACKUP_DIR"
echo ""
echo "Run 'source ~/.zshrc' to reload your shell configuration"
