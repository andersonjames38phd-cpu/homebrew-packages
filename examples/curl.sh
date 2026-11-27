#!/usr/bin/env bash
# Homebrew Packages Scraper - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~homebrew-packages"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Fastest growing Mac apps (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "packageType": "cask",
    "sort": "growth",
    "minInstalls30d": 5000,
    "maxResults": 100
  }'

# 2. AI tools by growth (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "searchQueries": [
      "ai"
    ],
    "sort": "growth"
  }'

# 3. Top 500 command line tools (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "packageType": "formula",
    "maxResults": 500
  }'
