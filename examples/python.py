"""Homebrew Packages Scraper - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# Fastest growing Mac apps
run = client.actor("Turboextract/homebrew-packages").call(run_input={
    "packageType": "cask",
    "sort": "growth",
    "minInstalls30d": 5000,
    "maxResults": 100
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("name"), item.get("installs30d"), item.get("growthVsYearAverage"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
