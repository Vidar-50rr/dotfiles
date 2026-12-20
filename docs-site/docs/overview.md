---
id: overview
title: Dotfiles Overview
slug: /
---

This repository contains personal dotfiles and configuration assets for shell,
terminal, editor, and git workflows. Configs are installed manually, usually by
creating symlinks from this repository into the expected locations under
`$HOME`.

## Quick start

```bash
DOTFILES_DIR="${DOTFILES_DIR:-$HOME/dotfiles}"
git clone git@github.com:Vidar-50rr/dotfiles.git "$DOTFILES_DIR"
cd "$DOTFILES_DIR"
```

Then follow Manual Installation for the files you want to link or copy.

## What is included

- Bash configuration and modularized shell files.
- Git defaults and a global ignore list.
- Terminal profiles, themes, and prompt configuration.
- Micro editor settings and key bindings.
- Linux package list, fonts, and a wallpaper asset.

## How to use these docs

- Start with Manual Installation for target paths and symlink examples.
- Use Repository Layout to see where each configuration lives.
- Dive into the Shell, Git, Editor, and Terminal sections for file specifics.
