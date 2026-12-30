#!/bin/sh
# Install an already built executable for the current user.
set -eu
here=$(CDPATH= cd "$(dirname "$0")" && pwd)
binary=${1:-./branchfinch}
case ${HOME:-} in /*) ;; *) echo 'Set HOME to an absolute path.' >&2; exit 1 ;; esac
case ${XDG_DATA_HOME:-} in /*) data=$XDG_DATA_HOME ;; *) data=$HOME/.local/share ;; esac
bin=$HOME/.local/bin
apps=$data/applications
icons=$data/icons/hicolor/512x512/apps
test -x "$binary" && test -f "$binary" || { echo "Missing executable: $binary" >&2; exit 1; }
install -d "$bin" "$apps" "$icons"
install -m 755 "$binary" "$bin/branchfinch"
install -m 644 "$here/../../docs/img/finch.png" "$icons/branchfinch.png"

# Desktop launchers may inherit a shorter PATH than a login shell. Quote the
# absolute path for both the desktop string and Exec argument parsers.
exe=$(printf '%s\n' "$bin/branchfinch" | sed 's/[\\"$`]/\\\\&/g; s/%/%%/g')
while IFS= read -r line || [ -n "$line" ]; do
    case "$line" in
        Exec=branchfinch*) printf 'Exec="%s"%s\n' "$exe" "${line#Exec=branchfinch}" ;;
        *) printf '%s\n' "$line" ;;
    esac
done < "$here/branchfinch.desktop" > "$apps/branchfinch.desktop"
echo "Installed $bin/branchfinch and $apps/branchfinch.desktop"
