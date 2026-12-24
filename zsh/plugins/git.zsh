# Additions to the Oh My Zsh Git plugin.
alias gpl="git pull"
alias gra="git remote add"
alias gitfix="git diff --name-only -z | xargs -0 -r zed"
alias gitcpb="git rev-parse --abbrev-ref HEAD | tr -d '\n ' | pbcopy"

# Protect common default branches and the remote's configured default.
_git_protected_branch() {
    [[ $1 == main || $1 == master || "refs/remotes/origin/$1" == "$(git symbolic-ref -q refs/remotes/origin/HEAD)" ]]
}

gitclean() {
    local branch merged
    local -a branches
    merged=$(git branch --merged HEAD --format='%(HEAD)%(refname:lstrip=2)') || return
    for branch in "${(@f)merged}"; do
        [[ $branch == ' '* ]] || continue
        branch=${branch# }
        _git_protected_branch "$branch" || branches+=("$branch")
    done
    (( ${#branches} )) || return 0
    git branch -d -- "${branches[@]}"
}

gitnuke() {
    if (( $# != 1 )) || ! git check-ref-format --branch "$1" >/dev/null || _git_protected_branch "$1"; then
        echo 'Usage: gitnuke <non-default branch>' >&2
        return 2
    fi
    git branch -D -- "$1" && git push origin --delete "refs/heads/$1"
}

gitrename() {
    if (( $# == 1 )); then
        local current
        current=$(git symbolic-ref --short HEAD) || return
        set -- "$current" "$1"
    fi
    if (( $# != 2 )) || _git_protected_branch "$1" || _git_protected_branch "$2" || [[ $1 == "$2" ]]; then
        echo 'Usage: gitrename [old branch] <new branch> (non-default branches)' >&2
        return 2
    fi
    git branch -m -- "$1" "$2" &&
        git push -u origin "refs/heads/$2" &&
        git push origin --delete "refs/heads/$1"
}

gittrack() {
    (( $# == 1 )) || { echo 'Usage: gittrack <branch>' >&2; return 2; }
    git branch --set-upstream-to="origin/$1" -- "$1"
}

gitunpushed() {
    local upstream
    upstream=$(git rev-parse --symbolic-full-name '@{upstream}' 2>/dev/null) ||
        upstream="refs/remotes/origin/$(git symbolic-ref --short HEAD)" || return
    git diff "$upstream..HEAD" --
}

# Accept both "gi node macos" and "gi node,macos".
gitignore() {
    local templates="${(j:,:)@}"
    if [[ -z $templates || $templates == *[^a-zA-Z0-9+.,_-]* ]]; then
        echo 'Usage: gitignore <template ...> | gitignore list' >&2
        return 2
    fi
    curl -fsSL "https://www.toptal.com/developers/gitignore/api/$templates"
}
alias gi="gitignore"
