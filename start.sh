#! /bin/bash

# isntall brew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# install essentials
brew install git nvim starship fzf bat cmake opencode lua stow

# install casks
brew install --cask aerospace anki claude-code codex obsidian raycast skim mactex

