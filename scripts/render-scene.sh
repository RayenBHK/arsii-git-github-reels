#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 || $# -gt 3 || ! "$1" =~ ^0[0-3]$ || ! "$2" =~ ^(0[1-9]|10)$ ]]; then
  echo "Usage: bash scripts/render-scene.sh REEL SCENE [OUTPUT.mp4]" >&2
  exit 2
fi

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
scene="$repo/reel-$1/scenes/scene-$2"
if [[ ! -f "$scene/index.html" ]]; then
  echo "Scene $2 was not found for Reel $1." >&2
  exit 2
fi
output="${3:-$repo/renders/reel-$1-scene-$2.mp4}"
[[ "$output" = /* ]] || output="$PWD/$output"
mkdir -p "$(dirname "$output")"

stage="$(mktemp -d)"
trap 'rm -rf -- "$stage"' EXIT
cp -R "$repo/assets" "$stage/assets"
if [[ -d "$scene/assets" ]]; then
  cp -R "$scene/assets/." "$stage/assets/"
fi
cp "$scene/hyperframes.json" "$scene/meta.json" "$stage/"
sed 's|../../../assets/|assets/|g' "$scene/index.html" > "$stage/index.html"

if [[ -n "${HYPERFRAMES_CLI:-}" ]]; then
  renderer=("${HYPERFRAMES_NODE:-node}" "$HYPERFRAMES_CLI")
else
  renderer=(npx --yes hyperframes@0.8.1)
fi
"${renderer[@]}" render "$stage" --fps 30 --workers 1 --output "$output"
printf 'Exported %s\n' "$output"
