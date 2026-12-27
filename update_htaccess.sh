#!/bin/bash
# Anti-Hacker-Alliance Automated Apache .htaccess Blocker
# Cronjob example (hourly): 15 * * * * /usr/local/bin/update_htaccess.sh

API_KEY="YOUR_FREE_API_KEY"
TARGET_HTACCESS="/var/www/html/.htaccess"
TMP_FILE="/tmp/aha_htaccess.tmp"

curl -s -f -H "X-API-Key: $API_KEY" \
  "https://anti-hacker-alliance.com/api/feed.php?window=7d&format=htaccess" \
  -o "$TMP_FILE"

if [ -s "$TMP_FILE" ] && grep -q "Require not ip" "$TMP_FILE"; then
    mv "$TMP_FILE" "$TARGET_HTACCESS"
    chmod 644 "$TARGET_HTACCESS"
    echo "[OK] Apache .htaccess blocklist updated."
else
    rm -f "$TMP_FILE"
    echo "[ERROR] Download failed or invalid API plan (7d requires Pro/Business)."
    exit 1
fi
