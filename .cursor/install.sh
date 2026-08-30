#!/usr/bin/env bash
set -euo pipefail

# Idempotent repository bootstrap for the Suplymate static site.
# The site's HTML references an assets/ folder (favicons, logo, hero image)
# that is shipped only inside suplymate_website_linked.zip. Extract those
# assets next to the HTML so the pages render with all images.

cd "$(dirname "$0")/.."

ZIP="suplymate_website_linked.zip"

if [ -f "$ZIP" ]; then
  unzip -o -j "$ZIP" 'suplymate_website/assets/*' -d assets
  echo "Extracted assets from $ZIP into ./assets"
else
  echo "Warning: $ZIP not found; skipping asset extraction" >&2
fi
