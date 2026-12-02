#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WEBROOT=/var/www/portfolio

for file in index.html style.css js/projects.js; do
    test -f "$ROOT/$file" || {
        echo "ERROR: Missing $ROOT/$file"
        exit 1
    }
done

for dir in js images; do
    test -d "$ROOT/$dir" || {
        echo "ERROR: Missing $ROOT/$dir"
        exit 1
    }
done

for path in /ai-document-platform/ /crypto-charts/ /polls/; do
    grep -Fq "$path" "$ROOT/js/projects.js" || {
        echo "ERROR: Missing project URL: $path"
        exit 1
    }
done

if grep -Eq 'https?://skyebeau\.com/(ai-document-platform|crypto-charts|polls)/' \
    "$ROOT/js/projects.js"; then
    echo "ERROR: Project URLs must be relative."
    exit 1
fi

echo
echo "========== PORTFOLIO LOCAL DEPLOYMENT =========="
echo "Source:      $ROOT"
echo "Destination: $WEBROOT"
echo
echo "[1/4] Creating destination directories..."

sudo install -d -o root -g root "$WEBROOT/js" "$WEBROOT/images"
echo "[2/4] Installing index.html and style.css..."
sudo install -o root -g root -m 0644 \
    "$ROOT/index.html" "$ROOT/style.css" "$WEBROOT/"

echo "[3/4] Synchronizing JavaScript files..."
sudo rsync -a --delete --itemize-changes --stats --chown=root:root \
    "$ROOT/js/" "$WEBROOT/js/"

echo "Synchronizing image files..."
sudo rsync -a --delete --itemize-changes --stats --chown=root:root \
    "$ROOT/images/" "$WEBROOT/images/"

echo
echo "[4/4] Checking Portfolio through Nginx..."
curl -fsS -o /dev/null -w "HTTP status: %{http_code}\nContent type: %{content_type}\n" http://127.0.0.1/portfolio/

echo
echo "========== DEPLOYMENT COMPLETE =========="
echo "Installed files: $WEBROOT"
echo "Website:         http://127.0.0.1/portfolio/"
echo "========================================="
