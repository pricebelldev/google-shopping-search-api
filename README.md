<p align="center">
  <a href="https://www.pricebell.dev?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=google-shopping-search-api"><img src="images/banner.png" alt="Google Shopping Search API by PriceBell" width="100%"></a>
</p>

# Google Shopping Search API

[![Get API key](https://img.shields.io/badge/PriceBell-Get%20an%20API%20key-111827)](https://www.pricebell.dev/signup?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-search-api) [![API docs](https://img.shields.io/badge/Docs-API%20reference-0EA5E9)](https://www.pricebell.dev/docs?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-search-api) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **PriceBell Google Shopping Search API** returns Google Shopping search results (sponsored included) in any of 34 countries, so you can find the product ID of a product, with its title, image, price and rating.

- **Search Google Shopping** — Google Shopping search results (sponsored included), to find the product ID of a product.

Use it to let users pick a product by name before tracking it, or to look up product IDs from keywords.

| Endpoint | Request | Cost |
|---|---|---|
| [Search Google Shopping](#search-google-shopping) | `GET /search` | Free |

## Table of contents

- [How it works](#how-it-works)
- [Search Google Shopping](#search-google-shopping)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Use cases](#use-cases)
- [Why PriceBell?](#why-pricebell)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related repositories](#related-repositories)
- [Support](#support)

## How it works

1. **[Create a PriceBell account](https://www.pricebell.dev/signup?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-search-api)** and copy your API key from [your account](https://www.pricebell.dev/app?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-search-api#api).
2. **Call `https://www.pricebell.dev/api/v1`** with the header `Authorization: Bearer YOUR_API_KEY`.
3. **Use the result** in your app, or let PriceBell email you when a price moves.

```bash
export PRICEBELL_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

## Search Google Shopping

Google Shopping search results (sponsored included), to find the product ID of a product. Free, limited to 30 searches per hour.

`GET https://www.pricebell.dev/api/v1/search` · **Free** · [API reference](https://www.pricebell.dev/docs?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-search-api)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `query` | query | string | ✅ | Keywords |
| `marketplace` | query | string (`us`, `gb`, `fr`, `de`, `es`, `it`) | — | Country whose Google Shopping results are read, in its currency, e.g. us (US): us (USD), gb (GBP), fr (EUR), de (EUR), es (EUR), it (EUR), nl (EUR), be (EUR), at (EUR), ch (CHF), ie (EUR), pt (EUR), pl (PLN), se (SEK), d… |

### Python example

```python
import os

import requests

API_KEY = os.environ["PRICEBELL_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://www.pricebell.dev/api/v1/search",
    headers=HEADERS,
    params={
        "query": "airpods pro 2",
        "marketplace": "us",
    },
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type SearchGoogleShopping = {
  results?: {
    google_product_id?: string;
    title?: string;
    image?: string;
    price?: number;
    currency?: string;
    rating?: number;
    reviews_count?: number;
  }[];
};

const headers = { Authorization: `Bearer ${process.env.PRICEBELL_API_KEY!}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "query": "airpods pro 2",
  "marketplace": "us",
});

const response = await fetch(`https://www.pricebell.dev/api/v1/search?${params}`, { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as SearchGoogleShopping;
console.log(data);
```

### Output example

Example response from the API reference, abridged.

```json
{
  "results": [
    {
      "google_product_id": "6883422599141817139",
      "title": "Apple AirPods Pro 2nd Generation with MagSafe Charging Case",
      "image": "https://www.pricebell.dev/api/images/0123456789abcdef0123456789abcdef.webp",
      "price": 199.99,
      "currency": "USD",
      "rating": 4.4,
      "reviews_count": 12873
    }
  ]
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].google_product_id` | string | Google Shopping product ID (the catalogid in a Google Shopping link), to track or read its history |
| `results[].title` | string | Product title |
| `results[].image` | string | Main product image |
| `results[].price` | number | Price shown in the results |
| `results[].currency` | string | ISO 4217 code of the marketplace |
| `results[].rating` | number | Average rating out of 5 |
| `results[].reviews_count` | integer | Number of reviews |

## Code examples in other languages

Ready-to-run examples live in [`examples/`](examples); each reads your key from `PRICEBELL_API_KEY`.

| Language | `search` |
|---|---|
| cURL (Bash) | [search.sh](examples/curl/search.sh) |
| PHP | [search.php](examples/php/search.php) |
| C# | [Search.cs](examples/csharp/Search.cs) |
| Go | [search.go](examples/go/search.go) |
| Java | [SearchExample.java](examples/java/SearchExample.java) |
| Ruby | [search.rb](examples/ruby/search.rb) |
| Node.js | [search.mjs](examples/nodejs/search.mjs) |

## Use cases

- **Product ID lookup** — Turn a product name into a Google Shopping product ID.
- **Product pickers** — Let users search Google Shopping from your app, then track what they choose.
- **Assortment checks** — See what comes up for a keyword in each country.

## Why PriceBell?

- **A watchlist that runs on its own** — each product is checked on schedule, from every 5 minutes to every 24 hours depending on the plan.
- **34 Google Shopping countries** — from the US, the UK and the euro area to Canada, Brazil, India, Australia and the UAE, each priced in its own currency.
- **Every seller at once** — the offers of a product as sold new, cheapest first, with struck-through prices and the median price.
- **Compare countries** — track the same product in several countries and see where it's cheapest, converted at the day's reference rates.
- **Price history for any product ID** — read every price PriceBell has seen, free and without tracking the product.
- **Pay for what you check** — each price check costs 1 credit (about 30 credits a month for a product checked daily) and failed checks are refunded. Free for 5 products.
- **Copy-paste examples** — Python and TypeScript in each README, 7 more languages in `examples/`.

## FAQ

### How do I authenticate?

[Create a PriceBell account](https://www.pricebell.dev/signup?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-search-api), copy your API key from [your account](https://www.pricebell.dev/app?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-search-api#api) and send it as `Authorization: Bearer YOUR_API_KEY` with every request to `https://www.pricebell.dev/api/v1`. Keys start with `pb_`.

### How much does it cost?

`GET /search`: Free. PriceBell is free for 5 products; a product checked daily in one country uses about 30 credits a month, each alert email costs 1 credit and failed checks are refunded. See [PriceBell pricing](https://www.pricebell.dev/pricing?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-search-api).

### Is it really free?

Yes, no credit is used. It is limited to 30 searches per hour.

### Can I track a search result by its ID?

Yes: a product returned by `GET /search` is known to PriceBell in that country, so `POST /products` accepts its `google_product_id` alone.

### Which countries are supported?

34: `us`, `gb`, `fr`, `de`, `es`, `it`, `nl`, `be`, `at`, `ch`, `ie`, `pt`, `pl`, `se`, `dk`, `no`, `fi`, `cz`, `hu`, `ro`, `gr`, `tr`, `ca`, `mx`, `br`, `ar`, `cl`, `co`, `au`, `nz`, `in`, `sg`, `ae` and `za`, each in its own currency.

### Where do I find the product ID?

It is the `catalogid` in a Google Shopping link, or the `google_product_id` returned by `GET /search`. A product ID alone works only for a product PriceBell already knows in that country: otherwise send its Google Shopping link.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use PriceBell from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@pricebell/sdk`](https://www.npmjs.com/package/@pricebell/sdk) | `npm install @pricebell/sdk` |
| Python | [`pricebell`](https://pypi.org/project/pricebell/) | `pip install pricebell` |
| Go | [`pricebell-go`](https://pkg.go.dev/github.com/pricebelldev/pricebell-go) | `go get github.com/pricebelldev/pricebell-go` |
| .NET | [`PriceBell`](https://www.nuget.org/packages/PriceBell) | `dotnet add package PriceBell` |
| Ruby | [`pricebell`](https://rubygems.org/gems/pricebell) | `gem install pricebell` |
| PHP | [`pricebell/sdk`](https://packagist.org/packages/pricebell/sdk) | `composer require pricebell/sdk` |
| Java | [`pricebell-java`](https://github.com/pricebelldev/pricebell-java) | build from source, see its README |
| CLI | [`@pricebell/cli`](https://www.npmjs.com/package/@pricebell/cli) | `npm install -g @pricebell/cli` |
| MCP server | [`@pricebell/mcp`](https://www.npmjs.com/package/@pricebell/mcp) | `npx -y @pricebell/mcp` |

## Related repositories

- [Google Shopping Price Tracker API](https://github.com/pricebelldev/google-shopping-price-tracker-api)
- [Google Shopping Price History API](https://github.com/pricebelldev/google-shopping-price-history-api)
- [Google Shopping Price Alerts API](https://github.com/pricebelldev/google-shopping-price-alerts-api)
- [Google Shopping Sellers API](https://github.com/pricebelldev/google-shopping-sellers-api)
- [Google Shopping Price Comparison API](https://github.com/pricebelldev/google-shopping-price-comparison-api)
- [All PriceBell repositories](https://github.com/pricebelldev)

## Support

- 📚 Read the [API reference](https://www.pricebell.dev/docs?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-search-api).
- ✉️ Write to [contact@pricebell.dev](mailto:contact@pricebell.dev).
- 🔑 [Get your API key](https://www.pricebell.dev/signup?utm_source=github&utm_medium=referral&utm_campaign=google-shopping-search-api).

---

<p align="center">
  <a href="https://www.pricebell.dev?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=google-shopping-search-api">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="PriceBell" height="28">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.pricebell.dev?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=google-shopping-search-api">PriceBell</a>. Examples are released under the MIT license.</sub>
</p>
