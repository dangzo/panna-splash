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
    licenses=(GPL-3.0-or-later CC-BY-SA-4.0)
    if [[ $id == *geeko* ]]; then licenses=(GPL-3.0-or-later CC-BY-SA-3.0 BSD-3-Clause-SUSE); fi
    for license in "${licenses[@]}"; do cp "LICENSES/$license.txt" "$tmp/$id/LICENSES/"; done
    version=$(sed -n 's/.*"Version": "\(.*\)".*/\1/p' "$dir/metadata.json")
    tar -C "$tmp" --sort=name --owner=0 --group=0 --numeric-owner --mtime='2026-01-01 UTC' \
        -cf - "$id" | gzip -9n > "dist/$id-$version.tar.gz"
    echo "dist/$id-$version.tar.gz"
done
