---
id: setup
title: Manual Installation
---

## Clone the repository

```bash
DOTFILES_DIR="${DOTFILES_DIR:-$HOME/dotfiles}"
git clone git@github.com:Vidar-50rr/dotfiles.git "$DOTFILES_DIR"
```

The `.bashrc` resolves its modules relative to the symlink target, so the
repository can live anywhere. If you copy `.bashrc` instead of linking it, set
`DOTFILES_BASH_DIR` before starting Bash.

## Link configurations

Back up existing destination files before replacing them. Then link the files
you want to manage:

```bash
DOTFILES_DIR="${DOTFILES_DIR:-$HOME/dotfiles}"
mkdir -p "$HOME/.config/micro" "$HOME/.config/kitty" "$HOME/.config/lf"

ln -s "$DOTFILES_DIR/shell/bash/.bashrc" "$HOME/.bashrc"
ln -s "$DOTFILES_DIR/git/.gitconfig" "$HOME/.gitconfig"
ln -s "$DOTFILES_DIR/git/.gitignore_global" "$HOME/.gitignore_global"
ln -s "$DOTFILES_DIR/terminal/starship.toml" "$HOME/.config/starship.toml"
ln -s "$DOTFILES_DIR/editor/micro/settings.json" "$HOME/.config/micro/settings.json"
ln -s "$DOTFILES_DIR/editor/micro/bindings.json" "$HOME/.config/micro/bindings.json"
ln -s "$DOTFILES_DIR/terminal/kitty/kitty.conf" "$HOME/.config/kitty/kitty.conf"
ln -s "$DOTFILES_DIR/terminal/kitty/current-theme.conf" "$HOME/.config/kitty/current-theme.conf"
ln -s "$DOTFILES_DIR/terminal/lf/lfrc" "$HOME/.config/lf/lfrc"
ln -s "$DOTFILES_DIR/terminal/lf/icons" "$HOME/.config/lf/icons"
ln -s "$DOTFILES_DIR/terminal/lf/colors" "$HOME/.config/lf/colors"
```

## Local-only settings

- Put private shell setup in `$HOME/.bashrc.local`; it is sourced by `.bashrc`
  and must not be committed.
- Put private Git identity and credential helpers in `$HOME/.gitconfig.local`;
  it is included by `.gitconfig` and must not be committed.

## Removal

Remove only symlinks you created. Leave real user files untouched.
