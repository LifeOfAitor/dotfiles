#!/usr/bin/env bash
# Sets up a new machine: macOS, Linux (Ubuntu/Debian) or WSL.
# Installs only what the configs in this repo need. Everything else is
# optional and listed in the Brewfile.
# Safe to re-run: anything already installed is skipped.
#
# Usage: ./install.sh            -> everything
#        ./install.sh --links    -> only symlinks and git hooks (what a `git pull` does)

set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
# Homebrew asks before every package; say yes to all of them here
export HOMEBREW_NO_ASK=1

# ----------------------------
# What gets installed
# ----------------------------
# Homebrew packages, on every system
ESSENTIALS=(
  # shell (.zshrc)
  eza bat fzf zoxide thefuck fastfetch
  # tools (.gitconfig, tmux, htop)
  git gh tmux htop jq
  # editor and search
  neovim ripgrep fd
  # yazi, its light previews (PDF, archives, SVG) and rust to build mdv
  yazi poppler sevenzip resvg rust
)
# Apps (casks), on macOS and Linux. WSL uses Windows Terminal instead.
CASKS=(kitty)
# What Homebrew and Oh My Zsh need on Linux, from apt
APT_PACKAGES=(zsh build-essential procps curl file git unzip fontconfig)

failed=()

# ----------------------------
# System
# ----------------------------
case "$(uname -s)" in
  Darwin) SYSTEM=macos ;;
  Linux)
    if grep -qi microsoft /proc/version 2>/dev/null; then SYSTEM=wsl; else SYSTEM=linux; fi
    ;;
  *) echo "Unsupported system: $(uname -s)"; exit 1 ;;
esac

# ----------------------------
# System basics (Linux and WSL)
# ----------------------------
install_system_basics() {
  [[ "$SYSTEM" == macos ]] && return # Homebrew installs the Xcode tools if needed

  if ! command -v apt-get &>/dev/null; then
    echo "   -> ⚠️  No apt here. Install these with your package manager: ${APT_PACKAGES[*]}"
    return
  fi
  local missing=()
  for pkg in "${APT_PACKAGES[@]}"; do
    dpkg -s "$pkg" &>/dev/null || missing+=("$pkg")
  done
  if ((${#missing[@]})); then
    echo "==> Installing with apt: ${missing[*]} (asks for your password)"
    sudo apt-get update -qq
    sudo apt-get install -y "${missing[@]}"
  fi
}

# ----------------------------
# Homebrew
# ----------------------------
load_brew() {
  for b in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
    [[ -x "$b" ]] && { eval "$("$b" shellenv)"; return 0; }
  done
  return 0
}

install_brew() {
  command -v brew &>/dev/null || load_brew
  if ! command -v brew &>/dev/null; then
    echo "==> Installing Homebrew"
    # Its installer needs sudo but won't prompt in non-interactive mode: ask here
    sudo -v
    NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    load_brew
  fi
  command -v brew &>/dev/null || { echo "❌ Couldn't install Homebrew"; exit 1; }
}

# One by one: if a package fails, warn and carry on with the rest
install_packages() {
  echo "==> Essential packages"
  local have
  have=" $(brew list --formula -1 2>/dev/null | tr '\n' ' ') "
  for pkg in "${ESSENTIALS[@]}"; do
    if [[ "$have" == *" $pkg "* ]]; then
      echo "   -> $pkg already installed"
    else
      brew install "$pkg" || failed+=("$pkg")
    fi
  done

  [[ "$SYSTEM" == wsl ]] && return
  echo "==> Apps"
  have=" $(brew list --cask -1 2>/dev/null | tr '\n' ' ') "
  for cask in "${CASKS[@]}"; do
    if [[ "$have" == *" $cask "* ]]; then
      echo "   -> $cask already installed"
    else
      brew install --cask "$cask" || failed+=("$cask")
    fi
  done
}

# mdv renders yazi's Markdown preview (mdv-previewer plugin)
install_mdv() {
  [[ -x "$HOME/.local/bin/mdv" ]] && return
  if command -v cargo &>/dev/null; then
    echo "==> Building mdv for yazi's Markdown preview (takes a while)"
    cargo install --root "$HOME/.local" mdv || failed+=("mdv")
  else
    failed+=("mdv (needs rust)")
  fi
}

# ----------------------------
# Oh My Zsh, Powerlevel10k and plugins
# ----------------------------
clone_if_missing() {
  local repo="$1" dst="$2"
  if [[ -d "$dst" ]]; then
    echo "   -> $(basename "$dst") already installed"
  else
    git clone --depth=1 "$repo" "$dst" || failed+=("$(basename "$dst")")
  fi
}

install_zsh() {
  if ! command -v zsh &>/dev/null; then
    echo "   -> ⚠️  zsh isn't installed, so Oh My Zsh can't be either"
    failed+=("zsh")
    return
  fi
  if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
    echo "==> Installing Oh My Zsh"
    RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
  fi

  echo "==> zsh theme and plugins"
  clone_if_missing https://github.com/romkatv/powerlevel10k.git                  "$ZSH_CUSTOM/themes/powerlevel10k"
  clone_if_missing https://github.com/zsh-users/zsh-autosuggestions              "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
  clone_if_missing https://github.com/zsh-users/zsh-syntax-highlighting          "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
  clone_if_missing https://github.com/zdharma-continuum/fast-syntax-highlighting "$ZSH_CUSTOM/plugins/fast-syntax-highlighting"
  clone_if_missing https://github.com/marlonrichert/zsh-autocomplete             "$ZSH_CUSTOM/plugins/zsh-autocomplete"
}

# zsh as the default shell (asks for your password)
set_default_shell() {
  local zsh_path
  zsh_path="$(command -v zsh || true)"
  [[ -z "$zsh_path" || "$(basename "${SHELL:-}")" == zsh ]] && return
  if ! grep -qx "$zsh_path" /etc/shells 2>/dev/null; then
    echo "   -> ⚠️  $zsh_path isn't in /etc/shells; change your shell by hand"
    return
  fi
  echo "==> Making zsh your default shell (asks for your password)"
  chsh -s "$zsh_path" || echo "   -> ⚠️  That didn't work. By hand: chsh -s $zsh_path"
}

# ----------------------------
# Fonts: on WSL, Windows Terminal draws the text, so they go in Windows
# ----------------------------
install_fonts() {
  [[ "$SYSTEM" == wsl ]] && return
  echo "==> Nerd Fonts"
  "$DOTFILES/scripts/install-nerd-fonts.sh" --essential || failed+=("Nerd Fonts")
}

# ----------------------------
# Git identity, kept out of the repo in ~/.gitconfig.local
# ----------------------------
setup_git_identity() {
  local local_cfg="$HOME/.gitconfig.local" name email
  git config --file "$local_cfg" user.name &>/dev/null && return
  if [[ -t 0 ]]; then
    echo "==> Git identity (saved to ~/.gitconfig.local, never committed; Enter to skip)"
    read -rp "   Name:  " name
    read -rp "   Email: " email
    if [[ -n "$name" ]]; then git config --file "$local_cfg" user.name "$name"; fi
    if [[ -n "$email" ]]; then git config --file "$local_cfg" user.email "$email"; fi
  else
    echo "==> Set your git identity in ~/.gitconfig.local:"
    echo "   git config --file ~/.gitconfig.local user.name  \"Your Name\""
    echo "   git config --file ~/.gitconfig.local user.email \"you@example.com\""
  fi
}

# ----------------------------
# Symlinks, hooks and yazi
# ----------------------------
install_links() {
  echo "==> Symlinks"
  "$DOTFILES/scripts/link.sh"

  echo "==> Enabling git hooks (dotfiles are re-applied on every git pull)"
  git -C "$DOTFILES" config core.hooksPath .githooks

  if command -v ya &>/dev/null; then
    echo "==> yazi plugins and theme"
    ya pkg install || failed+=("yazi plugins")
  fi
}

# ----------------------------
# Summary
# ----------------------------
summary() {
  echo
  if ((${#failed[@]})); then
    echo "⚠️  Couldn't install: ${failed[*]}"
    echo "   Run ./install.sh again, or install them by hand."
  fi

  if command -v gh &>/dev/null && ! gh auth status &>/dev/null; then
    echo "==> To push to GitHub, log in once: gh auth login"
  fi

  if [[ "$SYSTEM" == wsl ]]; then
    echo "==> One last step, in Windows: the font and the colors for Windows Terminal."
    echo "   Follow $DOTFILES/windows-terminal/README.md"
  fi

  echo "✅ Done. Open a new terminal or run: exec zsh"
  echo "   Optional extras are in the Brewfile: brew install <package>"
}

if [[ "${1:-}" == "--links" ]]; then
  install_links
  exit 0
fi

echo "==> System: $SYSTEM"
install_system_basics
install_brew
install_packages
install_mdv
install_zsh
install_fonts
install_links
setup_git_identity
set_default_shell
summary
