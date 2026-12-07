#!/bin/sh
# Build the two résumé PDFs from the HTML in this folder using headless Chrome.
# Usage: scripts/resume/build.sh   (from anywhere). Writes to the repo root.
set -eu
here="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$here/../.." && pwd)"
chrome="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
build() {
  "$chrome" --headless=new --disable-gpu --no-pdf-header-footer \
    --print-to-pdf="$root/$2" "file://$here/$1" 2>/dev/null
  echo "wrote $2"
}
build engineer.html jake-nelson-resume.pdf
build product.html  jake-nelson-resume-technical-product-owner.pdf
