# Keep completion cache/dump out of the stowed config directory (ZDOTDIR), and
# initialize compinit before starship so it doesn't write a default .zcompdump.
export ZSH_CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/oh-my-zsh"
export ZSH_COMPDUMP="$ZSH_CACHE_DIR/.zcompdump-${HOST}-${ZSH_VERSION}"
mkdir -p "$ZSH_CACHE_DIR"
autoload -Uz compinit && compinit -d "$ZSH_COMPDUMP"

eval "$(starship init zsh)"
export PATH="$(brew --prefix rustup)/bin:$PATH"
# MacTeX (brew install --cask mactex) puts latexmk/pdflatex here
export PATH="/Library/TeX/texbin:$PATH"
# Shared custom .sty files for every project under ~/Documents/Catacomb/Latex
export TEXINPUTS="$HOME/Documents/Catacomb/Latex/tex:${TEXINPUTS:-}"
export ZSH="$HOME/.oh-my-zsh"
export LDFLAGS=-L/opt/homebrew/opt/curl/lib
export CPPFLAGS=-I/opt/homebrew/opt/curl/include
export PKG_CONFIG_PATH=/opt/homebrew/opt/curl/lib/pkgconfig

export STARSHIP_CONFIG=~/dotfiles/starship/starship.toml
export STARSHIP_CACHE=~/.starship/cache

. "$HOME/.local/bin/env"

# >>> juliaup initialize >>>
path=("${HOME}/.juliaup/bin" $path)
export PATH
[ -f "${HOME}/.julia/juliaup/completions/zsh.zsh" ] && source "${HOME}/.julia/juliaup/completions/zsh.zsh"
# <<< juliaup initialize <<<

ZSH_THEME="robbyrussell"
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='nvim'
else
  export EDITOR='nvim'
fi

FNM_PATH="/opt/homebrew/opt/fnm/bin"
if [ -d "$FNM_PATH" ]; then
eval "$(fnm env --shell zsh)"
fi

# Aliases
alias ll="eza -all"
alias ga="git add ."
alias lazyvim='NVIM_APPNAME=nvim-lazyvim nvim'
alias f="fzf --height 40% --layout reverse --border"
alias src="source ~/dotfiles/zsh/.zshrc"

export FZF_DEFAULT_OPTS=" \
--color=fg:#cdcdcd \
--color=bg:#000000 \
--color=hl:#f3be7c \
--color=fg+:#aeaed1 \
--color=bg+:#252530 \
--color=hl+:#f3be7c \
--color=border:#606079 \
--color=header:#6e94b2 \
--color=gutter:#141415 \
--color=spinner:#7fa563 \
--color=info:#f3be7c \
--color=pointer:#aeaed1 \
--color=marker:#d8647e \
--color=prompt:#bb9dbd"

export BAT_THEME="vague"
