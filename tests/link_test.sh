#!/usr/bin/env bash
# Tests scripts/link.sh in a temporary $HOME, without touching yours.
# Usage: tests/link_test.sh

set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
HOME="$(mktemp -d)"
export HOME
trap 'rm -rf "$HOME"' EXIT

fail() { echo "FAIL: $1" >&2; exit 1; }

echo "old file" > "$HOME/.zshrc"
echo "old tmux" > "$HOME/.tmux.conf"

"$REPO/scripts/link.sh" -n >/dev/null
[[ ! -L "$HOME/.zshrc" ]] || fail "-n should not link anything"
echo "ok: -n changes nothing"

output="$("$REPO/scripts/link.sh")"
[[ "$output" != *"doesn't exist"* ]] || fail "a listed file is missing: $output"
[[ "$(readlink "$HOME/.zshrc")" == "$REPO/.zshrc" ]] || fail ".zshrc does not point to the repo"
echo "ok: links everything on the list"

backup="$(find "$HOME/.dotfiles-backup" -name .zshrc)"
[[ -n "$backup" && "$(cat "$backup")" == "old file" ]] || fail "the old file was not backed up"
[[ ! -e "$HOME/.tmux.conf" ]] || fail "the old ~/.tmux.conf should be moved away"
echo "ok: backs up what was there"

[[ "$("$REPO/scripts/link.sh")" == *"Symlinks up to date"* ]] || fail "a second run should change nothing"
echo "ok: running it again changes nothing"
