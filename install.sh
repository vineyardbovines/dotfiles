#!/bin/bash

set -euo pipefail

cd "$(dirname "$0")"

export PATH="$HOME/.local/bin:/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

# make dirs
mkdir -p \
    "$HOME/.local/bin" \
    "$HOME/.config" \
    "$HOME/zsh" \
    "$HOME/dev" \
    "$HOME/Desktop/screenshots"

# xcode cli tools
if ! xcode-select -p >/dev/null 2>&1; then
    printf "installing xcode cli tools\n"
    xcode-select --install
    exit 0
fi

# install and setup mise
if ! command -v mise >/dev/null 2>&1; then
    installer="$(mktemp)"
    curl -fsSL https://mise.run -o "$installer"
    MISE_INSTALL_PATH="$HOME/.local/bin/mise" /bin/sh "$installer"
    rm "$installer"
fi
mkdir -p "$HOME/.config/mise"
mise_config="$HOME/.config/mise/config.toml"
if [[ -e "$mise_config" || -L "$mise_config" ]]; then
    printf 'Keeping existing %s for bootstrap\n' "$mise_config"
else
    ln -s "$PWD/.config/mise/config.toml" "$mise_config"
fi

# Use the machine's manifest, even when running from the dotfiles checkout.
mise --cd "$HOME" bootstrap --only packages

# Preserve local files and foreign links. Never adopt them into this repo.
stow_package() {
    local package="$1" target="$2" exclude="$3" source relative dest pattern
    shift 3
    local -a options=(--no-folding --target="$target" --ignore="$exclude" "$@")
    while IFS= read -r -d '' source; do
        relative="${source#*/}"
        [[ "$relative" =~ $exclude ]] && continue
        dest="$target/$relative"
        if [[ ( -e "$dest" || -L "$dest" ) && ! "$dest" -ef "$source" ]]; then
            printf 'Keeping local %s\n' "$dest"
            pattern="$(perl -e 'print quotemeta shift' -- "$relative")"
            options+=("--ignore=^${pattern}$")
        fi
    done < <(find "$package" ! -type d -print0)
    stow "${options[@]}" "$package"
}

link_dotfiles() {
    stow_package .config "$HOME/.config" '^(mise(/.*)?|gh/hosts\.yml)$' "$@"
    stow_package git "$HOME" '^$' "$@"
    # Startup files live in ~, while .zshrc sources helpers from ~/zsh.
    stow_package zsh "$HOME" '^[^.].*' "$@"
    stow_package zsh "$HOME/zsh" '^\..*' "$@"
}

# Check every target before creating any links.
link_dotfiles --simulate >/dev/null
link_dotfiles

# finish xcode setup
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch

# Stow owns shell startup files. Do not let mise rewrite them through links.
mise --cd "$HOME" bootstrap --skip packages,repos,dotfiles,mise-shell-activate

# zplug
if [[ ! -e "$HOME/.zplug" && ! -L "$HOME/.zplug" ]]; then
    git clone https://github.com/zplug/zplug.git "$HOME/.zplug"
fi
zsh -ic 'zplug check || zplug install'

# reload
exec zsh -l

printf "done\n"
