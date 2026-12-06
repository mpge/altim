#!/usr/bin/env bash
# Assembles altim.dev into the directory given (default _site): the files in site/, plus the
# screenshots and icons the README already uses, so the site never carries its own copies.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
out="${1:-$root/_site}"
rm -rf "$out"
mkdir -p "$out/images"
cp -R "$root/site/index.html" "$root/site/style.css" "$root/site/fonts" "$out/"
for shot in popup-light popup-dark dashboard-light dashboard-dark; do
  cp "$root/docs/screenshots/$shot.png" "$out/images/"
done
for icon in altim-64 altim-template-64 altim-white-64; do
  cp "$root/assets/icons/$icon.png" "$out/images/"
done
echo "altim.dev" > "$out/CNAME"
echo "assembled $(find "$out" -type f | wc -l | tr -d ' ') files in $out"
