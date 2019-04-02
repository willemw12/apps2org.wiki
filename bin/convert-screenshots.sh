#!/bin/sh
# Requirement: ImageMagick

WIDTH=264

SRCDIR="$(dirname "$0")/../images.orig"
DSTDIR="$(dirname "$0")/../images"

mkdir -p "$DSTDIR"
for FILE in "$SRCDIR"/Screenshot_*.png; do
  convert "$FILE" -resize "$WIDTH" "$DSTDIR/$(basename "$FILE")"
done

