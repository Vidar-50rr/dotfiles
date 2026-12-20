---
id: setup
title: Manual Installation
---

## Clone Path

```bash
DOTFILES_DIR="${DOTFILES_DIR:-$HOME/dotfiles}"
git clone git@github.com:Vidar-50rr/dotfiles.git "$DOTFILES_DIR"
```

The `.bashrc` resolves its modules relative to the symlink target, so the
repository can live anywhere. If you copy `.bashrc` instead of linking it, set
`DOTFILES_BASH_DIR` before starting Bash.

## Recommended Links

Back up existing files before replacing them. Then create the config directories
and symlinks you want to manage from this repo.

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

## Target Map

| Source | Destination |
| --- | --- |
| `shell/bash/.bashrc` | `$HOME/.bashrc` |
| `git/.gitconfig` | `$HOME/.gitconfig` |
| `git/.gitignore_global` | `$HOME/.gitignore_global` |
| `terminal/starship.toml` | `$HOME/.config/starship.toml` |
| `editor/micro/settings.json` | `$HOME/.config/micro/settings.json` |
| `editor/micro/bindings.json` | `$HOME/.config/micro/bindings.json` |
| `terminal/kitty/kitty.conf` | `$HOME/.config/kitty/kitty.conf` |
| `terminal/kitty/current-theme.conf` | `$HOME/.config/kitty/current-theme.conf` |
| `terminal/lf/lfrc` | `$HOME/.config/lf/lfrc` |
| `terminal/lf/icons` | `$HOME/.config/lf/icons` |
| `terminal/lf/colors` | `$HOME/.config/lf/colors` |

## Manual Files

- Put private shell setup in `$HOME/.bashrc.local`; it is sourced by `.bashrc`
  and must not be committed.
- Put private Git identity and credential helpers in `$HOME/.gitconfig.local`;
  it is included by `.gitconfig` and must not be committed.
- Install fonts from `fonts/` through your desktop/font manager.
- Merge `terminal/windows-terminal/settings.json` into the Windows Terminal
  profile manually.

## Removal

Remove only symlinks you created and leave real user files untouched.
