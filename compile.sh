#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
QSB_FLAGS=(--glsl "310es,300es,150" --hlsl 50 --msl 12)
for frag in "$DIR"/shaders/*.frag; do
    qsb "${QSB_FLAGS[@]}" "$frag" -o "${frag}.qsb"
    echo "  compiled: ${frag##*/}"
done
echo "done — all shaders compiled"
