#!/bin/sh
# Build a local, ad hoc signed application for the current Mac.
set -eu
cd "$(dirname "$0")/../.."
out=${1:-.blood/dist/Branchfinch.app}
mkdir -p "$(dirname "$out")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
app=$tmp/Branchfinch.app
contents=$app/Contents
icons=$tmp/Branchfinch.iconset
mkdir -p "$contents/MacOS" "$contents/Resources" "$icons"
blood build branchfinch.main -o "$contents/MacOS/Branchfinch"
for size in 16 32 128 256 512; do
    sips -z "$size" "$size" docs/img/finch.png --out "$icons/icon_${size}x${size}.png" >/dev/null
    double=$((size * 2))
    sips -z "$double" "$double" docs/img/finch.png --out "$icons/icon_${size}x${size}@2x.png" >/dev/null
done
iconutil -c icns "$icons" -o "$contents/Resources/Branchfinch.icns"
version=$(awk -F'"' '/^    version:/ { print $2; exit }' package.blood)
test -n "$version"
sed "s/@VERSION@/$version/g" packaging/macos/Info.plist > "$contents/Info.plist"
plutil -lint "$contents/Info.plist"
codesign --force --sign - "$app"
codesign --verify --strict "$app"
ditto "$app" "$out"
echo "Built $out"
