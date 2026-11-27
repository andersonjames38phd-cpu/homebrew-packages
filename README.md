# Homebrew Packages Scraper: Install Stats for Formulae and Casks

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/homebrew-packages)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.0005%20per%20package-brightgreen)](#pricing)

**Export Homebrew formulae and casks with 30, 90 and 365 day install counts, growth against the yearly average, version, license, homepage, GitHub repo and dependencies.** Spot trending Mac and CLI dev tools and track real adoption. No API key.

In one test, sorting casks by growth surfaced AI coding tools first: codex had 642,949 installs in 30 days, 4.9 times its monthly average for the year.

**Try it now →** [apify.com/Turboextract/homebrew-packages](https://apify.com/Turboextract/homebrew-packages)

---

## Why this exists

- Homebrew install analytics live in separate 30, 90 and 365 day files.
- Joining them with package names, versions and homepages takes scripting.
- There is no simple way to see which tools are growing fastest.
- Dev tool teams need adoption numbers for their CLI or Mac app in one sheet.

---

## Who this is for

- **Dev tool companies** tracking installs of their CLI or Mac app against rivals
- **DevRel and marketing teams** proving adoption with real numbers
- **Investors and analysts** spotting fast growing developer tools early
- **Open source maintainers** checking how many people install their tool
- **Researchers** studying developer tool trends

---

## What you get

```json
{
  "type": "formula",
  "name": "redis",
  "description": "Persistent key-value database, with built-in net interface",
  "homepage": "https://redis.io/",
  "githubRepo": "https://github.com/redis/redis",
  "version": "8.12.0",
  "installCommand": "brew install redis",
  "installs30d": 24121,
  "installsOnRequest30d": 24093,
  "installs90d": 62996,
  "installs365d": 340669,
  "rank30d": 230,
  "growthVsYearAverage": 0.85,
  "dependencies": ["openssl@4", "zstd"],
  "deprecated": false,
  "url": "https://formulae.brew.sh/formula/redis",
  "query": "database"
}
```

The sample is shortened. Rows also include tap, license, aliases, auto update flag for casks and deprecation reason.

`growthVsYearAverage` compares the last 30 days with an average month of the last year. Above 1 means the tool is growing.

---

## How it works

```mermaid
flowchart LR
    A[Formula and cask lists] --> C[Join by name]
    B[Install analytics 30, 90, 365 days] --> C
    C --> D[Keyword and install filters]
    D --> E[Sort: installs or growth]
    E --> F[Package rows]
```

---

## Quick start

1. Click **Try for free**.
2. Add **Search keywords**, like `database` or `kubernetes`, or leave empty for all 16,000+ packages.
3. Pick **Formulae**, **Casks** or both, and a **Sort**.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~homebrew-packages/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"packageType": "cask", "sort": "growth", "minInstalls30d": 5000, "maxResults": 100}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/homebrew-packages").call(run_input={"searchQueries": ["ai"], "sort": "growth"})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["name"], row["installs30d"], row["growthVsYearAverage"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `searchQueries` | – | Words matched against name and description |
| `packageType` | both | Formulae, casks or both |
| `sort` | installs30d | 30 day installs, 365 day installs, growth or name |
| `minInstalls30d` | 0 | Skip smaller packages |
| `includeDeprecated` | false | Keep deprecated and disabled packages |
| `maxResults` | 50 | Cap per run |

---

## Pricing

**$0.0005 per package delivered.** 1,000 packages cost $0.50.

| Option | 1,000 packages |
|---|---|
| **Homebrew Packages Scraper** | **$0.50** |
| Building the joins yourself | an afternoon of scripting |
| Developer analytics platforms | $100+ a month |

---

## Common use cases

- **Trend reports**: fastest growing Mac apps and CLI tools this month
- **Competitor tracking**: your tool's installs next to rivals
- **Market maps**: every database, AI or DevOps tool by installs
- **Lead lists**: tools with a GitHub repo and homepage to contact
- **Monthly snapshots**: schedule a run and chart installs over time

---

## Tips for best results

- Keywords match whole words, so `ai` finds "AI" but not "mail".
- **Formulae** are command line tools. **Casks** are Mac apps like editors and browsers.
- `installsOnRequest30d` counts installs people asked for directly, not as a dependency.
- Homebrew refreshes its analytics daily.

---

## Pairs well with

- [Docker Hub Scraper](https://apify.com/Turboextract/docker-hub-images): container images with pull counts
- [npm Packages Scraper](https://apify.com/Turboextract/npm-packages): JavaScript packages with downloads
- [GitHub Trending Repos](https://apify.com/Turboextract/github-trending-repos): repositories gaining stars

---

## FAQ

**Do I need a key?** No. The actor uses Homebrew's public JSON API and analytics.

**Where do install counts come from?** Homebrew's opt-out analytics, published at formulae.brew.sh.

**Does it cover third party taps?** It covers homebrew/core and homebrew/cask, the packages most people install.

**How fresh is the data?** Daily. Every run reads the latest files.

**Is it legal?** Yes. Homebrew publishes this data openly for anyone to use.

---

## SEO keywords

Homebrew scraper, Homebrew analytics API, brew install statistics, Homebrew formula downloads, Mac app install stats, trending developer tools, CLI tool adoption, export Homebrew packages to CSV

---

## Support

- Actor page: https://apify.com/Turboextract/homebrew-packages
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
