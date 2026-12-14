#!/bin/bash
# Partimos siempre de las fotos de origen para evitar perder calidad en cada ejecución.
set -eu
cd "$(dirname "$0")/.."
mkdir -p assets/img

for foto in assets/raw/*.jpg; do
    nombre=$(basename "$foto" .jpg)
    echo "Optimizando $nombre"
    # Giramos antes de eliminar los metadatos de la cámara.
    magick "$foto" -auto-orient -resize 400x -strip -quality 80 "assets/img/$nombre-mobile.jpg"
    magick "$foto" -auto-orient -resize 1000x -strip -quality 85 "assets/img/$nombre-desktop.jpg"
done
