for path in /ai-document-platform/ /crypto-charts/ /polls/; do
    grep -Fq "$path" /tmp/portfolio-local-projects.js || {
        echo "ERROR: Missing demo URL: $path"
        exit 1
    }
done

if grep -Eq 'https?://skyebeau.com/(ai-document-platform|crypto-charts|polls)/' \
    /tmp/portfolio-local-projects.js; then
    echo "ERROR: Demo URLs should be relative."
    exit 1
fi
for path in /ai-document-platform/ /crypto-charts/ /polls/; do
    grep -Fq "$path" /tmp/portfolio-local-projects.js || {
        echo "ERROR: Missing demo URL: $path"
        exit 1
    }
done

if grep -Eq 'https?://skyebeau.com/(ai-document-platform|crypto-charts|polls)/' \
    /tmp/portfolio-local-projects.js; then
    echo "ERROR: Demo URLs should be relative."
    exit 1
fi
