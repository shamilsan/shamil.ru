#!/bin/bash
#
# Prerequisites:
#
#     brew install inkscape icoutils optipng
#

cd "$(dirname "$0")/../img"

# SVG to PNG
PNGLIST=''
for SIZE in 16 32 48 64 128
do
  inkscape dot.svg --export-type=png -o favicon-${SIZE}.png --export-width=$SIZE
  optipng -o7 favicon-${SIZE}.png
  PNGLIST="$PNGLIST favicon-${SIZE}.png"
done

# PNG to ICO
icotool -o favicon.ico -c $PNGLIST

# Various sized PNG
for SIZE in 57 72 114 120 144 152 256 400 512 640
do
    inkscape dot.svg --export-type=png -o favicon-${SIZE}.png --export-width=$SIZE
    optipng -o7 favicon-${SIZE}.png
done
