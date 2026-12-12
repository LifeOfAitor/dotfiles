# The inventory: the essentials plus optional extras.
# install.sh does NOT run this file. It installs the essentials by itself, one
# by one (the list is at the top of install.sh). For the rest:
#   one package:  brew install <package>
#   everything:   brew bundle --file=~/dotfiles/Brewfile
# `pushdf` warns you about anything installed that isn't listed here.

# ----------------------------
# Shell and terminal
# ----------------------------
brew "eza"
brew "bat"
brew "fzf"
brew "zoxide"
brew "tmux"
brew "thefuck"
brew "tree"
brew "htop"
brew "fastfetch"

# ----------------------------
# Development
# ----------------------------
brew "git"
brew "gh"
brew "micro"
brew "neovim"        # extra: the powerful one, bring your own config
brew "ripgrep"
brew "fd"
brew "jq"

# ----------------------------
# yazi and its previews
# ----------------------------
brew "yazi"
brew "poppler"       # PDF
brew "resvg"         # SVG
brew "sevenzip"      # archives
brew "rust"          # to build mdv for Markdown: cargo install --root ~/.local mdv
brew "ffmpeg"        # extra: video
brew "imagemagick"   # extra: HEIC, JPEG XL and fonts

# ----------------------------
# Just for fun (all extras)
# ----------------------------
brew "bjarneo/cliamp/cliamp"      # music in the terminal (pulls in yt-dlp)
cask "lifeofaitor/tap/txoko"      # a bonsai that grows while you work

# ----------------------------
# Terminal (on WSL, use Windows Terminal instead: see windows-terminal/)
# ----------------------------
cask "kitty"

# ----------------------------
# macOS only
# ----------------------------
if OS.mac?
  cask "orbstack"    # runs docker containers
end
