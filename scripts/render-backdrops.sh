#!/usr/bin/env bash
# Recreate every backdrop from its source artwork. Needs ImageMagick 7.
# Usage: render-backdrops.sh <openSUSE default.png> <Xen theme splash backdrop.jpg>
set -euo pipefail
towers=$(realpath "$1") hills=$(realpath "$2")
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

images() { echo "packages/panna-splash-$1/contents/splash/images"; }
# detail over base, as base + amount * detail + offset
blend() { magick "$1" "$2" -compose Mathematics -define compose:args="0,$3,1,$4" -composite -type TrueColor -quality "$5" "$6"; }
blur() { magick "$1/focus.jpg" -resize 1280x1280 -blur 0x14 -type TrueColor -quality 95 "$1/blurred.jpg"; }

# Fade the towers into mist behind the logo.
mist() {
    magick \( "$1/blurred.jpg" -blur 0x40 -resize '2560x2560!' \) "$1/focus.jpg" \
        \( -size 2560x2560 radial-gradient:black-white -level 12%,62% \) \
        -composite -type TrueColor -quality 94 "$tmp/mist.jpg"
    mv "$tmp/mist.jpg" "$1/focus.jpg"
}

magick "$towers" -alpha off -resize 2560x2560 -channel RGB -auto-level +channel -modulate 100,30 "$tmp/towers.png"
magick "$hills" -auto-level -modulate 100,60 "$tmp/hills.png"
magick "$tmp/towers.png" -modulate 100,0 "$tmp/towers-grey.png"
magick "$tmp/hills.png" -modulate 100,0 "$tmp/hills-grey.png"
magick "$tmp/hills.png" -modulate 100,30 "$tmp/hills-soft.png"

# openSUSE
magick -size 2560x900 gradient:'#e2eaf5-#f3eee3' \( -size 2560x1660 gradient:'#f3eee3-#bcc3ba' \) -append "$tmp/base.png"
blend "$tmp/base.png" "$tmp/towers.png" 0.17 -0.085 93 "$(images geeko-panna)/focus.jpg"
magick -size 2560x2560 gradient:'#f8f0e2-#dfccb6' "$tmp/base.png"
blend "$tmp/base.png" "$tmp/towers.png" 0.17 -0.0901 95 "$(images geeko-latte)/focus.jpg"
magick -size 2560x2560 gradient:'#f8f8f8-#eaeaea' "$tmp/base.png"
blend "$tmp/base.png" "$tmp/towers-grey.png" 0.13 -0.065 95 "$(images geeko-icy)/focus.jpg"
for tone in panna latte icy; do blur "$(images "geeko-$tone")"; done

# Slate uses the grading that Breeze applies to the login screen: intensity 0.7, saturation 1.5, contrast 0.8.
matrix='0.78047,-0.20026,-0.02022,0,0,0.1 -0.05953,0.63974,-0.02022,0,0,0.1 -0.05953,-0.20026,0.81978,0,0,0.1 0,0,0,1,0,0 0,0,0,0,1,0 0,0,0,0,0,1'
slate=$(images geeko-slate)
magick "$towers" -alpha off -resize 2560x2560 -color-matrix "$matrix" -quality 93 "$slate/focus.jpg"
magick "$towers" -alpha off -resize 1280x1280 -blur 0x14 -color-matrix "$matrix" -quality 95 "$slate/blurred.jpg"
for tone in panna latte icy slate; do mist "$(images "geeko-$tone")"; done

# Slimbook
magick -size 1920x1080 gradient:'#f1efe9-#cfd0c6' "$tmp/base.png"
blend "$tmp/base.png" "$tmp/hills-soft.png" 0.17 -0.10 95 "$(images slimbook-panna)/backdrop.jpg"
magick -size 1920x1080 gradient:'#f8f0e2-#dfccb6' "$tmp/base.png"
blend "$tmp/base.png" "$tmp/hills.png" 0.2 -0.11 95 "$(images slimbook-latte)/backdrop.jpg"
magick -size 1920x1080 gradient:'#f8f8f8-#ebebeb' "$tmp/base.png"
blend "$tmp/base.png" "$tmp/hills-grey.png" 0.13 -0.085 95 "$(images slimbook-icy)/backdrop.jpg"
magick -size 1920x1080 gradient:'#4f8787-#40696f' "$tmp/base.png"
blend "$tmp/base.png" "$tmp/hills.png" 0.17 -0.10 95 "$(images slimbook-slate)/backdrop.jpg"
