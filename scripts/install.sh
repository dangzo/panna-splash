#!/usr/bin/env bash
# Install or upgrade every splash screen for the current user. Does not change the active one.
set -euo pipefail
cd "$(dirname "$0")/.."
target=${XDG_DATA_HOME:-$HOME/.local/share}/plasma/look-and-feel

for dir in packages/*/; do
    id=$(basename "$dir")
    action=--install
    if [[ -d $target/$id ]]; then action=--upgrade; fi
    kpackagetool6 --type Plasma/LookAndFeel "$action" "$PWD/$dir"
done
