# ~/.bashrc - interactive shells only

case $- in
  *i*) ;;
  *) return ;;
esac

# Load modular config (if present)
if [[ -z "${DOTFILES_BASH_DIR:-}" ]]; then
  _dotfiles_bash_source="$(readlink -f -- "${BASH_SOURCE[0]}" 2>/dev/null || printf '%s' "${BASH_SOURCE[0]}")"
  DOTFILES_BASH_DIR="${_dotfiles_bash_source%/*}"
  unset _dotfiles_bash_source
fi

[ -f "$DOTFILES_BASH_DIR/env.bash" ] && . "$DOTFILES_BASH_DIR/env.bash"
[ -f "$DOTFILES_BASH_DIR/paths.bash" ] && . "$DOTFILES_BASH_DIR/paths.bash"
[ -f "$DOTFILES_BASH_DIR/aliases.bash" ] && . "$DOTFILES_BASH_DIR/aliases.bash"

# Completions
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# Tooling init (keep near end)
[ -f "$DOTFILES_BASH_DIR/nvm.bash" ] && . "$DOTFILES_BASH_DIR/nvm.bash"
[ -f "$DOTFILES_BASH_DIR/sdkman.bash" ] && . "$DOTFILES_BASH_DIR/sdkman.bash"
# [ -f "$DOTFILES_BASH_DIR/prompt.bash" ] && . "$DOTFILES_BASH_DIR/prompt.bash"

# Local private overrides, not tracked by this repository
[ -f "$HOME/.bashrc.local" ] && . "$HOME/.bashrc.local"

# Starship prompt (must be last prompt-related line)
command -v starship >/dev/null 2>&1 && eval "$(starship init bash)"
