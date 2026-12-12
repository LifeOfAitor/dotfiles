#!/usr/bin/env bash
# Creates the dotfile symlinks. Safe to run as often as you like:
# - if a symlink is already correct, it does nothing
# - if something else is in the way, it moves it to ~/.dotfiles-backup/<date>/ (it never deletes)
#
# Usage: scripts/link.sh [-n]   (-n = dry run, only prints what it would do)

set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
DRY_RUN=0
[[ "${1:-}" == "-n" ]] && DRY_RUN=1

# ----------------------------
# What gets linked ("path in the repo:path in $HOME")
# ----------------------------
LINKS=(
  ".zshrc:.zshrc"
  ".p10k.zsh:.p10k.zsh"
  ".gitconfig:.gitconfig"
  ".vimrc:.vimrc"
  ".config/tmux:.config/tmux"
  ".config/kitty:.config/kitty"
  ".config/micro:.config/micro"
  ".config/htop:.config/htop"
  ".config/fastfetch:.config/fastfetch"
  ".config/thefuck:.config/thefuck"
  ".config/yazi:.config/yazi"
)

# Old locations that would shadow the new ones (tmux reads ~/.tmux.conf
# before ~/.config/tmux/tmux.conf), moved to the backup folder
LEGACY=(
  ".tmux.conf"
)

# ----------------------------
# Link
# ----------------------------
changed=0

for old in "${LEGACY[@]}"; do
  if [[ -e "$HOME/$old" || -L "$HOME/$old" ]]; then
    changed=1
    if (( DRY_RUN )); then
      echo "   -> [dry-run] would move ~/$old to the backup folder"
      continue
    fi
    mkdir -p "$BACKUP_DIR"
    mv "$HOME/$old" "$BACKUP_DIR/$old"
    echo "   -> Moved old ~/$old to $BACKUP_DIR (it would override the new config)"
  fi
done

for entry in "${LINKS[@]}"; do
  src="$DOTFILES/${entry%%:*}"
  dst="$HOME/${entry#*:}"

  if [[ ! -e "$src" ]]; then
    echo "   -> ⚠️  $src doesn't exist, skipping"
    continue
  fi

  # Already points to the right place
  if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
    continue
  fi

  changed=1
  if (( DRY_RUN )); then
    echo "   -> [dry-run] $dst -> $src"
    continue
  fi

  mkdir -p "$(dirname "$dst")"
  if [[ -e "$dst" || -L "$dst" ]]; then
    mkdir -p "$BACKUP_DIR/$(dirname "${entry#*:}")"
    mv "$dst" "$BACKUP_DIR/${entry#*:}"
    echo "   -> Backed up $dst to $BACKUP_DIR"
  fi
  ln -s "$src" "$dst"
  echo "   -> Linked $dst"
done

(( changed )) || echo "   -> Symlinks up to date"
