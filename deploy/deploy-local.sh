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

echo "Deploying Portfolio files to $WEBROOT..."

sudo install -d -o root -g root "$WEBROOT/js" "$WEBROOT/images"
sudo install -o root -g root -m 0644 \
    "$ROOT/index.html" "$ROOT/style.css" "$WEBROOT/"

sudo rsync -a --delete --chown=root:root \
    "$ROOT/js/" "$WEBROOT/js/"

sudo rsync -a --delete --chown=root:root \
    "$ROOT/images/" "$WEBROOT/images/"

echo "Checking Portfolio through Nginx..."
curl -fsS http://127.0.0.1/portfolio/ >/dev/null

echo "Portfolio local deployment successful."
echo "URL: http://127.0.0.1/"
