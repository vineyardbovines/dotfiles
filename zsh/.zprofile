# Homebrew and mise for login shells, including noninteractive commands.
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv zsh)"
  if [[ -d "$HOMEBREW_PREFIX/opt/curl/bin" ]]; then
    path=("$HOMEBREW_PREFIX/opt/curl/bin" $path)
  fi
fi

if (( $+commands[mise] )); then
  eval "$(mise activate zsh --shims)"
fi
