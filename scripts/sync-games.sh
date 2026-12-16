#!/usr/bin/env bash
# Downloads the games from github.com/andrewylin/group-games (main branch)
# (index.html and og.jpg preview image) into public/games/. Runs automatically before `firebase deploy`.
set -euo pipefail
cd "$(dirname "$0")/.."

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

curl -fsSL https://codeload.github.com/andrewylin/group-games/tar.gz/refs/heads/main \
  | tar -xz -C "$tmp" --strip-components=1

rm -rf public/games
mkdir -p public/games
for dir in "$tmp"/*/; do
  name="$(basename "$dir")"
  if [ -f "$dir/index.html" ]; then
    mkdir -p "public/games/$name"
    cp "$dir/index.html" "public/games/$name/"
    if [ -f "$dir/og.jpg" ]; then cp "$dir/og.jpg" "public/games/$name/"; fi
  fi
done

echo "Synced games: $(ls public/games | tr '\n' ' ')"
