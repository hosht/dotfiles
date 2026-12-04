# -------------------------------------
# Base configurations
# -------------------------------------

# command history
HISTFILE="$XDG_STATE_HOME"/zsh/history
HISTSIZE=50000
SAVEHIST=50000

zstyle ':completion:*' cache-path "$XDG_CACHE_HOME"/zsh/zcompcache
