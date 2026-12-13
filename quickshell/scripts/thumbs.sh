#!/bin/sh
# Миниатюры обоев: thumbs.sh <папка> <кэш>. Имя = md5 полного пути.
dir="$1"; cache="$2"
mkdir -p "$cache"
find "$dir" -maxdepth 1 -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) -print0 |
xargs -0 -r -P "$(nproc)" -I{} sh -c '
    t="$2/$(printf %s "$1" | md5sum | cut -d" " -f1).jpg"
    [ -s "$t" ] || magick "$1[0]" -auto-orient -thumbnail 480x270^ -gravity center -extent 480x270 -quality 85 "$t" 2>/dev/null
' _ {} "$cache"
