#!/bin/sh
set -eu

# Build a public-only directory, excluding local Docker and development files.
output=${1:-dist}
mkdir -- "$output"
mkdir -- "$output/fonts" "$output/images" "$output/images/brand"

cp index.html about.html cv.html brand.css styles.css Rebecca-Berry-CV.pdf "$output/"
cp fonts/bodoni-moda-variable.woff2 fonts/bodoni-moda-OFL.txt \
   fonts/dm-sans-variable.woff2 fonts/dm-sans-OFL.txt "$output/fonts/"
cp images/30thBirthday.jpg images/counting-with-animals.jpg \
   images/jo-smith.jpg images/babygram-preview.png \
   images/RebeccaBerryPhoto.jpg "$output/images/"
cp images/brand/rb-apple-touch-icon-180.png images/brand/rb-favicon-32.png \
   images/brand/rb-favicon.svg images/brand/rb-footer-dark.svg \
   images/brand/rb-nav-desktop-light.svg images/brand/rb-nav-mobile-light.svg \
   images/brand/rb-primary-blush-on-forest.svg \
   images/brand/rb-social-share-1200x630.png "$output/images/brand/"
