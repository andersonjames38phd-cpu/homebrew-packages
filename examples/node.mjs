// Homebrew Packages Scraper - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// AI tools by growth
const run = await client.actor('Turboextract/homebrew-packages').call({
    "searchQueries": [
        "ai"
    ],
    "sort": "growth"
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.name, item.installs30d, item.growthVsYearAverage);
}
