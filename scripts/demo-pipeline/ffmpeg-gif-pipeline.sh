#!/usr/bin/env bash
set -e

# Convert MP4 to optimized GIF with palette generation
# Usage:
#   ./ffmpeg-gif-pipeline.sh input.mp4 output.gif

INPUT="${1:-input.mp4}"
OUTPUT="${2:-output.gif}"
PALETTE="palette.png"

ffmpeg -y -i "${INPUT}" -vf "fps=12,scale=1280:-1:flags=lanczos,palettegen" "${PALETTE}"
ffmpeg -y -i "${INPUT}" -i "${PALETTE}" -lavfi "fps=12,scale=1280:-1:flags=lanczos[x];[x][1:v]paletteuse" "${OUTPUT}"

echo "[*] GIF written to ${OUTPUT}"
