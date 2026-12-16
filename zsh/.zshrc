# ==========================================
# Homebrew + completion
# ==========================================
# Puts brew on PATH and its completions dir on fpath
eval "$(/opt/homebrew/bin/brew shellenv)"

autoload -Uz compinit
compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'   # case-insensitive

# ==========================================
# My stuff
# ==========================================
alias zwish="source ~/.zshrc"

# ==========================================
# Git stuff
# ==========================================
alias gac="git add . && git commit -m"
alias gp="git pull"
alias grabitall="git fetch --all"

# ==========================================
# Android simulator
# ==========================================
export JAVA_HOME=/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home

# Default editor (used by Claude Code ctrl+g and other tools)
export EDITOR=nvim
export VISUAL=nvim

# ==========================================
# Welcome screen (WezTerm only, skipped in small split panes)
# ==========================================
source ~/.config/zsh/splash.zsh
if [[ $TERM_PROGRAM == WezTerm && -z $NO_SPLASH ]] && (( COLUMNS >= 90 && LINES >= 18 )); then
  splash
fi

# ==========================================
# Local LLM (llama.cpp): llm, llm-embed, llm-stop
# ==========================================
source ~/.config/zsh/llm.zsh

# ==========================================
# Rust (Homebrew rustup; cargo install puts binaries in ~/.cargo/bin)
# ==========================================
export PATH="/opt/homebrew/opt/rustup/bin:$HOME/.cargo/bin:$PATH"
