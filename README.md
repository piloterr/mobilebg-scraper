<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=mobilebg-scraper"><img src="images/banner.png" alt="Mobile.bg Scraper API by Piloterr – scrape Mobile.bg data as JSON" width="100%"></a>
</p>

# Mobile.bg Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=mobilebg-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Mobile.bg Scraper API** lets you extract public data from Mobile.bg as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Mobile.bg Ad API** — Read one Mobile.bg car ad from its URL: price, place, production date, mileage, engine, gearbox, photos, seller name and seller text.
- **Mobile.bg Search API** — Search car ads on Mobile.bg, the Bulgarian marketplace, by make and model or listing URL, with price, place, year, mileage and engine data.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Mobile.bg Ad API](#mobilebg-ad-api) | `/v2/mobilebg/ad` | 100 | Read one Mobile.bg car ad from its URL |
| [Mobile.bg Search API](#mobilebg-search-api) | `/v2/mobilebg/search` | 100 | Search car ads on Mobile.bg, the Bulgarian marketplace, by make and model or listing URL, with price, place, year, mileage and engine data. |

## Table of contents

- [How it works](#how-it-works)
- [Mobile.bg Ad API](#mobilebg-ad-api)
- [Mobile.bg Search API](#mobilebg-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=mobilebg-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Mobile.bg Ad API

Read one Mobile.bg car ad from its URL: price, place, production date, mileage, engine, gearbox, photos, seller name and seller text.

`GET | POST https://api.piloterr.com/v2/mobilebg/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full URL of one Mobile.bg ad, such as a url value returned by Mobile.bg Search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/mobilebg/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.mobile.bg/obiava-11785746636843340-audi-a1-1-4-benzin",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type MobileBgAd = {
  id?: string;
  url?: string;
  fuel?: string;
  name?: string;
  year?: number;
  image?: string;
  power?: number;
  price?: number;
  images?: string[];
  mileage?: number;
  location?: string;
  produced?: string;
  attributes?: {
    name?: string;
    value?: string;
  }[];
  price_note?: string;
  description?: string;
  seller_name?: string;
  transmission?: string;
  power_display?: string;
  price_display?: string;
  mileage_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.mobile.bg/obiava-11785746636843340-audi-a1-1-4-benzin",
});

const response = await fetch(`https://api.piloterr.com/v2/mobilebg/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as MobileBgAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/mobilebg/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.mobile.bg/obiava-11785746636843340-audi-a1-1-4-benzin"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "11785746636843340",
  "url": "https://www.mobile.bg/obiava-11785746636843340-audi-a1-1-4-benzin",
  "fuel": "Бензинов",
  "name": "Audi A1 1.4 Бензин",
  "year": 2011,
  "image": "https://mobistatic2.focus.bg/mobile/photosorg/340/1/big1/11785746636843340_ej.webp",
  "power": 120,
  "price": 4500,
  "images": [
    "https://mobistatic2.focus.bg/mobile/photosorg/340/1/big1/11785746636843340_ej.webp",
    "https://mobistatic2.focus.bg/mobile/photosorg/340/1/big1/11785746636843340_GL.webp"
  ],
  "mileage": 156789,
  "location": "гр. Габрово",
  "produced": "май 2011",
  "attributes": [
    {
      "name": "Дата на производство",
      "value": "май 2011"
    },
    {
      "name": "Двигател",
      "value": "Бензинов"
    }
  ],
  "price_note": "Не се начислява ДДС",
  "description": "Нов внос от Германия без забележки отвън и отвътре Двигател скорости ходова част перфектно състояние\nВиж всички обяви в\npandpauto.bazar.b…",
  "seller_name": "example",
  "transmission": "Ръчна",
  "power_display": "120 к.с.",
  "price_display": "4 500 €",
  "mileage_display": "156789 км"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Ad number on Mobile.bg. |
| `url` | string | URL of the ad. |
| `fuel` | string | Engine fuel, in Bulgarian. |
| `name` | string | Title of the ad. |
| `year` | integer | Production year. |
| `image` | string | URL of the main photo. |
| `power` | integer | Power in horsepower. |
| `price` | integer | Asking price as a number. |
| `images` | string[] | Photo URLs. |
| `mileage` | integer | Mileage in kilometres. |
| `location` | string | Place of the car. |
| `produced` | string | Production month and year as written. |
| `attributes[]` | object[] | Main characteristics of the ad as name and value pairs. |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `price_note` | string | Tax note shown with the price, in Bulgarian. |
| `description` | string | Free text written by the seller. |
| `seller_name` | string | Seller name shown on the page, null when there is none. |
| `transmission` | string | Gearbox type, in Bulgarian. |
| `power_display` | string | Power as written on the page. |
| `price_display` | string | Price as written on the page. |
| `mileage_display` | string | Mileage as written on the page. |

## Mobile.bg Search API

Search car ads on Mobile.bg, the Bulgarian marketplace, by make and model or listing URL, with price, place, year, mileage and engine data.

`GET | POST https://api.piloterr.com/v2/mobilebg/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword made of a car make and an optional model, or a Mobile.bg listing URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/mobilebg/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "audi",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type MobileBgSearch = {
  results?: {
    id?: string;
    url?: string;
    fuel?: string;
    name?: string;
    year?: number;
    color?: string;
    image?: string;
    power?: number;
    price?: number;
    mileage?: number;
    location?: string;
    body_type?: string;
    price_note?: string;
    seller_name?: string;
    transmission?: string;
    power_display?: string;
    price_display?: string;
    mileage_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "audi",
});

const response = await fetch(`https://api.piloterr.com/v2/mobilebg/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as MobileBgSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/mobilebg/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "audi"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "11785746636843340",
      "url": "https://www.mobile.bg/obiava-11785746636843340-audi-a1-1-4-benzin",
      "fuel": "Бензинов",
      "name": "Audi A1 1.4 Бензин",
      "year": 2011,
      "color": "Червен",
      "image": "https://mobistatic2.focus.bg/mobile/photosorg/340/1/11785746636843340_ej.webp",
      "power": 120,
      "price": 4500,
      "mileage": 156789,
      "location": "обл. Габрово, гр. Габрово",
      "body_type": "Хечбек",
      "price_note": "Не се начислява ДДС",
      "seller_name": "example",
      "transmission": "Ръчна",
      "power_display": "120 к.с.",
      "price_display": "4 500 €",
      "mileage_display": "156 789 км"
    },
    {
      "id": "11743528880414850",
      "url": "https://www.mobile.bg/obiava-11743528880414850-audi-a1-30tfsi",
      "fuel": "Бензинов",
      "name": "Audi A1 30TFSi",
      "year": 2020,
      "color": "Бял",
      "image": "https://mobistatic2.focus.bg/mobile/photosorg/850/1/11743528880414850_IG.webp",
      "power": 116,
      "price": 18990,
      "mileage": 49000,
      "location": "обл. Хасково, гр. Хасково",
      "body_type": "Хечбек",
      "price_note": "Не се начислява ДДС",
      "seller_name": "example",
      "transmission": "Автоматична",
      "power_display": "116 к.с.",
      "price_display": "18 990 €",
      "mileage_display": "49 000 км"
    }
  ],
  "pagination": {
    "next": "https://www.mobile.bg/obiavi/avtomobili-dzhipove/audi/p-2",
    "page": 1,
    "per_page": 19,
    "total_pages": 150,
    "total_results": 14240
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads of the page: id, name, url, price, price_display, price_note, location, year, mileage, mileage_display, fuel, transmission, power, power_display, color, bod |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].fuel` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].color` | string |  |
| `results[].image` | string |  |
| `results[].power` | integer |  |
| `results[].price` | integer |  |
| `results[].mileage` | integer |  |
| `results[].location` | string |  |
| `results[].body_type` | string |  |
| `results[].price_note` | string |  |
| `results[].seller_name` | string |  |
| `results[].transmission` | string |  |
| `results[].power_display` | string |  |
| `results[].price_display` | string |  |
| `results[].mileage_display` | string |  |
| `pagination` | object | page, per_page (ads on this page), total_results, total_pages and next (URL of the next page, null on the last one). |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Mobile.bg plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=mobilebg-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Mobile.bg?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/mobilebg/ad` **100**, `/v2/mobilebg/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=mobilebg-scraper) for plans.

### What data does the Mobile.bg API return?

Each endpoint returns structured JSON: **Mobile.bg Ad** — `id`, `url`, `fuel`, `name`, `year`, `image`; **Mobile.bg Search** — `results[]`, `results[].id`, `results[].url`, `results[].fuel`, `results[].name`, `results[].year`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=mobilebg-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=mobilebg-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=mobilebg-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=mobilebg-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Mobile.bg is a trademark of its respective owner. This repository is not affiliated with or endorsed by Mobile.bg. Examples are released under the MIT license.</sub>
