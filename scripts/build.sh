#!/usr/bin/env bash
# Build one KDE Store archive per package into dist/.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p dist
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

for dir in packages/*/; do
    id=$(basename "$dir")
    cp -r "$dir" "$tmp/$id"
    mkdir "$tmp/$id/LICENSES"
    cp LICENSES/GPL-3.0-or-later.txt LICENSES/CC-BY-SA-4.0.txt "$tmp/$id/LICENSES/"
    if [[ $id == *geeko* ]]; then cp LICENSES/BSD-3-Clause-SUSE.txt "$tmp/$id/LICENSES/"; fi
    version=$(sed -n 's/.*"Version": "\(.*\)".*/\1/p' "$dir/metadata.json")
    tar -C "$tmp" --sort=name --owner=0 --group=0 --numeric-owner --mtime='2026-01-01 UTC' \
        -cf - "$id" | gzip -9n > "dist/$id-$version.tar.gz"
    echo "dist/$id-$version.tar.gz"
done
