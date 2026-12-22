#!/bin/sh
# Only these files may become part of the static site.
set -eu
cd "$(dirname "$0")"
stage=$(mktemp -d ./site-build.XXXXXX)
trap 'rm -rf "$stage"' EXIT
mkdir "$stage/img" "$stage/update"
cp index.html "$stage/"
cp img/hero.png img/shop.png img/sunset.png img/creek.png "$stage/img/"
cp update/manifest.json "$stage/update/"
rm -rf ./public
mv "$stage" public
