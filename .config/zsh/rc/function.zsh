# -------------------------------------
# Functions
# -------------------------------------

function gbr() {
    local branch=$(git branch -a --sort=-committerdate |
        grep -v HEAD |
        fzf --height 50% --reverse --preview 'git log --oneline --graph --color=always -n 20 {1}' |
        sed 's/^[* ]*//' |
        sed 's|remotes/origin/||')
    [[ -n "$branch" ]] && git switch "$branch"
}

function ghqfzf() {
    local repo=$(ghq list | fzf)
    [[ -n "$repo" ]] && cd "$(ghq root)/$repo"
}

function y() {
    local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
    command yazi "$@" --cwd-file="$tmp"
    IFS= read -r -d '' cwd < "$tmp"
    [ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
    command rm -f -- "$tmp"
}

function gP() {
  local app="${GHTKN_WRITE_APP:?GHTKN_WRITE_APP is not set}"
  ghtkn get -m 10m "$app" >/dev/null 2>&1 || ghtkn auth -p "$app" || return
  MISE_NO_ENV=1 GHTKN_GIT_APP="$app" git push "$@"
}

function gp() {
  local app="${GHTKN_READ_APP:?GHTKN_READ_APP is not set}"
  ghtkn get -m 10m "$app" >/dev/null 2>&1 || ghtkn auth -p "$app" || return
  MISE_NO_ENV=1 GHTKN_GIT_APP="$app" git pull "$@"
}

function ghqup() {
  local dir="${XDG_CONFIG_HOME:-$HOME/.config}/ghtkn"
  local cfg="${GHTKN_CONFIG:-$([[ -r "$dir/ghtkn.yml" ]] && echo "$dir/ghtkn.yml" || echo "$dir/ghtkn.yaml")}"

  local app apps=()
  for app in ${(f)"$(yq -r '.apps[].name' "$cfg")"}; do
    ghtkn exec -m 10m -e GHTKN_CHECK:"$app" -- true >/dev/null 2>&1 && apps+=("$app")
  done
  (( $#apps )) || { echo "ghqup: no authenticated ghtkn app" >&2; return 1; }

  ghq list | MISE_NO_ENV=1 GIT_TERMINAL_PROMPT=0 xargs -P 8 -I{} zsh -c '
    repo=$1; shift
    for app; do
      out=$(GHTKN_GIT_APP=$app ghq get -u "$repo" 2>&1) && { print -r -- "$out" | grep -E "^(.\[[0-9;]*m| )*update"; exit 0; }
    done
    print -r -- "$out" >&2
    exit 1
  ' _ {} "${apps[@]}"
}

# ~/.zshrc
ghtknfzf() {
  local dir="${XDG_CONFIG_HOME:-$HOME/.config}/ghtkn"
  local cfg="${GHTKN_CONFIG:-$([[ -r "$dir/ghtkn.yml" ]] && echo "$dir/ghtkn.yml" || echo "$dir/ghtkn.yaml")}"

  local selected
  selected=$(yq -r '.apps[].name' "$cfg" | fzf -m --height=40% --reverse --prompt="ghtkn auth> ") || return 0
  [[ -n "$selected" ]] || return 0

  local app
  for app in ${(f)selected}; do
    ghtkn auth -p "$app" || return
  done
}

function brew() {
  ghtkn exec --continue-on-error -m 10m \
    -e HOMEBREW_GITHUB_API_TOKEN:hosht/none \
    -- /opt/homebrew/bin/brew "$@"
}
