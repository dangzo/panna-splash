#!/usr/bin/env bash
# Render screenshots/ and each package's preview, without opening a window.
# Needs qml6 and ImageMagick 7.
set -euo pipefail
cd "$(dirname "$0")/.."
export QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

shoot() {
    local id=$1 name=${1#panna-splash-}
    timeout 40 qml6 scripts/shot.qml -- "$PWD/packages/$id/contents/splash/Splash.qml" "$tmp/$name.png"
    magick "$tmp/$name.png" -quality 92 "screenshots/$name.jpg"
    magick "$tmp/$name.png" -resize '800x450^' -gravity center -extent 800x450 \
        "packages/$id/contents/previews/splash.png"
    magick "$tmp/$name.png" -resize 960x600 -type TrueColor "$tmp/small-$name.png"
}

pids=()
for dir in packages/*/; do shoot "$(basename "$dir")" & pids+=($!); done
for pid in "${pids[@]}"; do wait "$pid"; done

for tone in panna latte icy slate; do
    magick "$tmp/small-geeko-$tone.png" "$tmp/small-slimbook-$tone.png" +append -type TrueColor "$tmp/row-$tone.png"
done
magick "$tmp"/row-{panna,latte,icy,slate}.png -append -type TrueColor -quality 92 screenshots/overview.jpg
