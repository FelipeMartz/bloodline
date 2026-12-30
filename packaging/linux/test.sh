#!/bin/sh
set -eu
cd "$(dirname "$0")/../.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export HOME="$tmp/test home" XDG_DATA_HOME="$tmp/data dir"
sh packaging/linux/install.sh "$1"
desktop=$XDG_DATA_HOME/applications/branchfinch.desktop
cmp "$1" "$HOME/.local/bin/branchfinch"
cmp docs/img/finch.png "$XDG_DATA_HOME/icons/hicolor/512x512/apps/branchfinch.png"
grep -Fx "Exec=\"$HOME/.local/bin/branchfinch\" %f" "$desktop"
grep -Fx "Exec=\"$HOME/.local/bin/branchfinch\" --pick" "$desktop"
if command -v desktop-file-validate >/dev/null; then desktop-file-validate "$desktop"; fi
