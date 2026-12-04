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
