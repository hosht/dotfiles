# -------------------------------------
# Completions
# -------------------------------------

# Terraform
[ -f $XDG_DATA_HOME/mise/shims/terraform ] && complete -o nospace -C $XDG_DATA_HOME/mise/shims/terraform terraform

# zoxide
[ -f $XDG_DATA_HOME/mise/shims/zoxide ] && eval "$(zoxide init zsh)"

# mise
[ -f $HOME/.local/bin/mise ] && eval "$(mise completion zsh)"
