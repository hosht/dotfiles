# -------------------------------------
# Aliases
# -------------------------------------

# aliased ls needs if file/dir completions work
setopt complete_aliases

# lsd
alias ll="lsd -la"
alias tree="lsd --tree --icon never --color never"

# tmux + screen-256colorでsshしたときにvimやtopが使えない対策
alias ssh='TERM=xterm ssh'

alias cdu='cd "$(git rev-parse --show-toplevel)"'

alias gs='git status'

alias gd='git difftool'

# delta (元の diff は `command diff` か `\diff`)
alias diff='delta'

alias gaa='git add --all'

# gcloud cli
alias gccurrent='gcloud config configurations list'

alias gitfo='git log --oneline --graph --all'
alias gitfoa='git log --oneline --graph --all'

# bat
alias cat='bat'

# lazygit
alias lg='lazygit'

# tmux
alias t='tmux'

# VSCodium
alias code="codium --user-data-dir \"$XDG_CONFIG_HOME/codium\" --extensions-dir \"$XDG_CONFIG_HOME/codium/extensions\""
