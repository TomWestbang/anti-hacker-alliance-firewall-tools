# Anti-Hacker-Alliance Firewall & IP Reputation Tools

Ready-to-use scripts to automatically block brute-force attackers, malicious bots, and open proxies on **Linux (UFW)**, **Apache (.htaccess)**, and **PHP web applications** using the [Anti-Hacker-Alliance Threat Intelligence API](https://anti-hacker-alliance.com/api/).

## Features
- **Real-Time IP Risk Scoring (0–100):** Detect proxies, data-center scrapers, and repeat attackers.
- **Hourly Updated Blocklists:** Ready-to-import feeds in `.txt`, Apache `.htaccess`, and `UFW` formats.
- **Zero False Positives:** Strict whitelist hygiene filters out Googlebot, Bingbot, Applebot, and Cloudflare.

## Quick Setup
1. Get a **Free API Key** (100 requests/day) at: `https://anti-hacker-alliance.com` (or via [RapidAPI](https://rapidapi.com/api/)).
2. Replace `YOUR_FREE_API_KEY` in the script of your choice (`block_ufw.sh`, `update_htaccess.sh`, or `aha_ip_guard.php`).
3. Add an hourly cronjob:
   ```bash
   15 * * * * /bin/bash /path/to/block_ufw.sh
   ```

## License
MIT License
