#!/bin/zsh

##
# laziness and shortcuts
##
# git laziness
alias g="git"
alias ga="git add"
alias gaa="git add ."
alias gb="git branch"
alias gm="git merge"
alias gmc="git merge --continue"
alias gma="git merge --abort"
alias gp="git push"
alias gcl="git clone"
alias gch="git checkout"
alias gc="git commit -am"
alias gchp="git cherry-pick"
alias gst="git stash"
alias gsa="git stash apply"
alias gsd="git stash drop"
alias gd="git diff"
source "${0:A:h}/plugins/git.zsh"

alias cp="cp -i"
alias mv="mv -i"
alias sudo="sudo -H"
alias ls="echo; colorls -A --group-directories-first"
alias gre="grep -H -n -I --color=auto"
alias md="mkdir -p"
alias t="touch"
alias x="exit"
alias c="clear"
alias o="open ."
alias afk="/System/Library/CoreServices/Menu\ Extras/User.menu/Contents/Resources/CGSession -suspend"
alias zzz="sudo shutdown -s now"
alias bye="sudo shutdown -h now"
alias restart="sudo shutdown -r now"
alias get="curl -O -L"
alias reload="exec zsh"
alias time="gtime"
alias which="gwhich"
alias cat="ccat"

alias xcodepurge="rm -rf ~/Library/Developer/Xcode/DerivedData"
alias androidpurge='rm -rf -- "${GRADLE_USER_HOME:-$HOME/.gradle}/caches" "${ANDROID_USER_HOME:-$HOME/.android}/cache"'
alias mobilepurge='xcodepurge && androidpurge'

# create a directory and cd into it
take() {
    mkdir -p $1
    cd $1
}
alias tk="take"

# Go up one directory by default, or N levels with "up N".
up() {
    local levels=${1-1} target="$PWD"
    if (( $# > 1 )) || [[ ! $levels =~ ^[1-9][0-9]*$ ]]; then
        echo 'Usage: up [positive integer]' >&2
        return 2
    fi
    while (( levels > 0 )) && [[ $target != / ]]; do
        target=${target:h}
        (( --levels )) || break
    done
    cd -- "$target"
}

# find and kill a process on a given port
killport() {
    # SIGTERM first
    lsof -ti tcp:"$1" | xargs kill
    sleep 1
    # SIGKILL stragglers
    lsof -ti tcp:"$1" | xargs kill -9 2>/dev/null
}

# mute
alias stfu="osascript -e 'set volume output muted true'"
