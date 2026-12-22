#!/usr/bin/env bash
# Usage: ./install.sh
set -euo pipefail
cd "$(dirname "$0")"

# To change the pixel size, edit both 250s below.
url='https://i.pinimg.com/originals/e1/d4/c7/e1d4c7ddfa20bbfdd77b564e548a4c3c.gif'
config="${XDG_CONFIG_HOME:-$HOME/.config}"
dest="$config/kitty/courage"
conf="$config/kitty/kitty.conf"

for cmd in curl magick; do
    command -v "$cmd" >/dev/null || { echo "Missing dependency: $cmd" >&2; exit 1; }
done

gif="$(mktemp --suffix=.gif)"
trap 'rm -f "$gif"' EXIT
curl -fsSL "$url" -o "$gif"

mkdir -p "$dest"
# Stack the frames while reducing colours so they all share one palette (no flicker).
height="$(magick "$gif[0]" -filter box -resize 250x -format %h info:)"
magick "$gif" -coalesce -filter box -resize 250x -append +repage +dither -colors 64 \
    -crop "250x$height" +repage "$dest/frame-%02d.png"
[ -f "$dest/frame-01.png" ] || { echo "Frame extraction failed" >&2; exit 1; }
cp courage.conf animate.py "$dest/"

if [ -d "$config/fish" ]; then
    mkdir -p "$config/fish/conf.d"
    cp courage.fish "$config/fish/conf.d/"
fi

if ! grep -qsxF 'include courage/courage.conf' "$conf"; then
    [ ! -f "$conf" ] || cp "$conf" "$conf.before-courage"
    printf '\ninclude courage/courage.conf\n' >> "$conf"
fi
echo "Done. Close every kitty window and open a new one."
