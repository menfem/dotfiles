# Dotfiles

My personal dotfiles for macOS.

## Installation

Clone this repository and run the install script:

```bash
git clone https://github.com/YOUR_USERNAME/dotfiles.git
cd dotfiles
./install.sh
```

The install script will:
- Back up your existing dotfiles to a timestamped backup directory
- Create symlinks from your home directory to the dotfiles in this repo
- Skip files that are already correctly symlinked

After installation, reload your shell:

```bash
source ~/.zshrc
```

## What's Included

- `.zshrc` - Zsh configuration with Oh My Zsh
- `.aliases` - Git and other shell aliases
- `.gitconfig` - Git configuration
- `.zshenv` - Zsh environment variables
- `.zprofile` - Zsh profile
- `.profile` - Shell profile
- `install.sh` - Installation script

## Customization

Edit the `FILES` variable in `install.sh` to add or remove dotfiles as needed.
