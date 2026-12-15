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
