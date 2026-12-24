#!/bin/zsh

PATH=$PATH:/opt/homebrew/bin

# prefer US English & utf-8
export LC_ALL="en_US.UTF-8"
export LANG="en_US"

# avoid issues with `gpg` from homebrew
# https://stackoverflow.com/a/42265848/96656
[[ -t 0 ]] && export GPG_TTY="$(tty)"

# plugins
source ~/.zplug/init.zsh
zplug "plugins/aliases", from:oh-my-zsh
zplug "plugins/bun", from:oh-my-zsh
zplug "plugins/git", from:oh-my-zsh
zplug "plugins/colored-man-pages", from:oh-my-zsh
zplug "plugins/command-not-found", from:oh-my-zsh
zplug "plugins/safe-paste", from:oh-my-zsh
zplug "djui/alias-tips"
zplug "vineyardbovines/auto-color-ls"
zplug "zsh-users/zsh-completions"
zplug "zsh-users/zsh-syntax-highlighting"
zplug "zsh-users/zsh-autosuggestions"
zplug load

autoload -U compinit
compinit

source $HOME/zsh/exports.zsh
source $HOME/zsh/alias.zsh

eval "$(direnv hook zsh)"
eval "$(zoxide init zsh)"
eval "$(starship init zsh)"
eval "$(mise activate zsh)"

if [[ -r "$HOME/.zshrc.local" ]]; then
  source "$HOME/.zshrc.local"
fi
