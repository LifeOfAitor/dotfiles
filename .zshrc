# ============================
#   zsh configuration
# ============================

# Homebrew first, so everything below can find its tools.
# On macOS ~/.zprofile usually does this; on Linux and WSL nothing else does.
if ! command -v brew >/dev/null; then
  for b in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
    [[ -x "$b" ]] && { eval "$("$b" shellenv)"; break; }
  done
  unset b
fi

# fastfetch on startup (outside tmux, before the p10k instant prompt), with a
# big bonsai, a small one or none, depending on the room (the prompt takes 3 lines)
function bonsai() {
  if (( COLUMNS >= 46 && LINES >= 16 )); then
    fastfetch
  elif (( COLUMNS >= 30 && LINES >= 9 )); then
    fastfetch -c ~/.config/fastfetch/small.jsonc
  elif (( LINES >= 9 )); then
    fastfetch -c ~/.config/fastfetch/small.jsonc --logo none
  fi
}
if [[ -o interactive ]] && [[ -z "$TMUX" ]] && command -v fastfetch >/dev/null; then
  bonsai
  # Splitting the window changes the room: redraw until you start typing
  function TRAPWINCH() {
    zle || return 0
    zle -I
    print -n '\e[H\e[J'
    bonsai
  }
  # In short windows p10k uses an extra line on startup, which cuts off the top
  function _bonsai_start() {
    add-zle-hook-widget -d line-init _bonsai_start
    (( LINES < 12 )) && TRAPWINCH
  }
  function _bonsai_stop() {
    # zsh-autocomplete clears all traps when it completes, so it may be gone already
    (( $+functions[TRAPWINCH] )) && unfunction TRAPWINCH
    add-zsh-hook -d preexec _bonsai_stop
  }
  autoload -Uz add-zsh-hook add-zle-hook-widget
  add-zle-hook-widget line-init _bonsai_start
  add-zsh-hook preexec _bonsai_stop
fi

# Powerlevel10k instant prompt
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Where this repo lives (used by the aliases below)
export DOTFILES="${DOTFILES:-$HOME/dotfiles}"

# ----------------------------
# Oh My Zsh
# ----------------------------
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git zsh-autosuggestions fast-syntax-highlighting zsh-autocomplete)
source "$ZSH/oh-my-zsh.sh"

[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh

# ----------------------------
# Environment
# ----------------------------
# What Enter in yazi, git commit and zshconfig open. Prefer Neovim? EDITOR='nvim'
export EDITOR='micro'
command -v micro >/dev/null || export EDITOR='vim'
export BAT_THEME='Catppuccin Frappe'   # bat, and fzf's previews
export PATH="$HOME/.local/bin:$PATH"

# ----------------------------
# Tools (each one only if it is installed)
# ----------------------------
# eza instead of ls (the system one is still there: `command ls`)
command -v eza >/dev/null && alias ls="eza -a --group-directories-first --icons"

# fzf: Ctrl+R history, Ctrl+T files, `**` + Tab completion
if command -v fzf >/dev/null; then
  source <(fzf --zsh)
  if command -v fd >/dev/null; then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  fi
  command -v bat >/dev/null && \
    export FZF_CTRL_T_OPTS="--preview 'bat --color=always --line-range :200 {}'"
fi

# yazi: `y` opens it and leaves you in the folder you were in when you quit
function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd < "$tmp"
  [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
}

# ----------------------------
# macOS only
# ----------------------------
if [[ "$(uname -s)" == "Darwin" ]]; then
  alias icloud='cd "$HOME/Library/Mobile Documents/com~apple~CloudDocs"'
fi

# ----------------------------
# Aliases
# ----------------------------
alias zshconfig='${=EDITOR} ~/.zshrc'
alias ohmyzsh='${=EDITOR} ~/.oh-my-zsh'
alias q="exit"
alias pushdf="$DOTFILES/scripts/update_dotfiles.sh"
alias pulldf="git -C $DOTFILES pull"

# Cheatsheets, shown with mdv (what yazi uses to preview Markdown):
#   cheat          the index
#   cheat kitty    kitty's; part of the name is enough (cheat eza), and Tab works
# q to quit, / to search
function cheat() {
  local dir="$DOTFILES/cheatsheets" name="${${1:-README}%.md}"
  local -a found
  found=("$dir/$name.md"(N))
  (( $#found )) || found=("$dir/"*"$name"*.md(N))
  if (( $#found != 1 )); then
    (( $#found )) && echo "Which one?" || { echo "No cheatsheet matches \"$name\". These are the ones:"; found=("$dir"/*.md(N)); }
    print -c -- ${found:t:r}
    return 1
  fi
  if command -v mdv >/dev/null; then
    local -a pager
    [[ -t 1 ]] && pager=(--pager='less -R')
    LESSCHARSET=utf-8 mdv --no-config --theme catppuccin --cols $(( COLUMNS > 110 ? 110 : COLUMNS )) --wrap word \
      --link-style fclickable --heading-layout level --smart-indent --table-smart-indent --table-borders \
      --list-style 'type:nerd-font;size:small' --code-block-style 'pretty:show-name;show-icon' \
      --checkbox-style square $pager "$found[1]"
  else
    bat "$found[1]"
  fi
}
_cheat() { compadd -- "$DOTFILES"/cheatsheets/*.md(N:t:r) }
(( $+functions[compdef] )) && compdef _cheat cheat

# ----------------------------
# Machine-specific settings (not in the repo)
# ----------------------------
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# zoxide: `z` and `zi` (it has to be initialised last)
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"
