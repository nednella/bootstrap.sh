export LANG=en_GB.UTF-8
export LC_ALL=en_GB.UTF-8

export EDITOR='code --new-window --wait'
export VISUAL=$EDITOR

export XDG_CONFIG_HOME="$HOME/.config"
export CODE="$HOME/code"
export PATH="$HOME/.local/bin:$PATH"

# Cache directory
export XDG_CACHE_HOME="$HOME/Library/Caches"
export NPM_CONFIG_CACHE="$XDG_CACHE_HOME/npm"
export BUN_INSTALL_CACHE_DIR="$XDG_CACHE_HOME/bun"
export PUPPETEER_CACHE_DIR="$XDG_CACHE_HOME/puppeteer"
export STARSHIP_CACHE="$XDG_CACHE_HOME/starship"

# Upscope
export UPSCOPE_DIR="$CODE/upscope"
export PATH="$PATH:$UPSCOPE_DIR/bin"

# Go
export GOPATH="$HOME/.local/share/go"
export GOBIN="$HOME/.local/bin"

# OrbStack
source ~/.orbstack/shell/init.zsh 2>/dev/null || :

# SDKMAN
export SDKMAN_DIR="$HOME/.sdkman"

# starship
export STARSHIP_CONFIG="$XDG_CONFIG_HOME/starship/starship.toml"

HISTFILE="$HOME/.zsh_history"
HISTSIZE=20000
SAVEHIST=20000
setopt INC_APPEND_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_REDUCE_BLANKS
setopt SHARE_HISTORY

alias path='echo $PATH | tr ":" "\n"'
alias reload!='source ~/.zshrc'

take() {
  mkdir -p "$1" && cd "$1"
}

eval "$(fnm env --use-on-cd --shell zsh)"
eval "$(starship init zsh)"
[[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]] && source "$SDKMAN_DIR/bin/sdkman-init.sh"

source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
bindkey '^I' autosuggest-accept   # Tab accepts the grey suggestion
bindkey '^[[Z' undo               # Shift+Tab undoes the accept (zsh undo)

# must be sourced last — it hooks the line editor
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# 1Password CLI plugins, on Macs that have them
# Not in orchestrator threads: the gh alias would hide the gh that the app gives them
[[ -n $ORCHESTRATOR_THREAD || ! -r ~/.config/op/plugins.sh ]] || source ~/.config/op/plugins.sh
