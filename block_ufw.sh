#!/bin/bash
# Anti-Hacker-Alliance Automated UFW Firewall Blocker
# Cronjob example (hourly): 15 * * * * /usr/local/bin/block_ufw.sh

API_KEY="YOUR_FREE_API_KEY"
WINDOW="24h" # Options: 24h (Free/Pro/Business) or 7d (Pro/Business)
TMP_SCRIPT="/tmp/aha_ufw_rules.sh"

curl -s -f -H "X-API-Key: $API_KEY" \
  "https://anti-hacker-alliance.com/api/feed.php?window=${WINDOW}&format=ufw" \
  -o "$TMP_SCRIPT"

if [ -s "$TMP_SCRIPT" ] && grep -q "ufw deny" "$TMP_SCRIPT"; then
    chmod +x "$TMP_SCRIPT"
    bash "$TMP_SCRIPT" > /dev/null 2>&1
    rm -f "$TMP_SCRIPT"
    echo "[OK] Anti-Hacker-Alliance UFW blocklist updated."
else
    echo "[ERROR] Failed to fetch valid blocklist. Check your API key."
    exit 1
fi
