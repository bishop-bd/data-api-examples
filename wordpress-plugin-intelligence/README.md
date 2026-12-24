# WordPress Plugin Intelligence API — Examples

Search the official WordPress.org plugin directory and get competitive intelligence on any plugin: active installs, downloads, ratings, support resolution rate, last update, compatibility and author. Data comes from api.wordpress.org.

- **RapidAPI (real-time REST calls):** [WordPress Plugin Intelligence API on RapidAPI](https://rapidapi.com/romandevapi/api/wordpress-plugin-intelligence-api)
- **Apify (bulk exports and scheduled runs):** [Apify Actor](https://apify.com/romandev/wordpress-plugin-intelligence)
- **RapidAPI host:** `wordpress-plugin-intelligence-api.p.rapidapi.com`

## Use Cases

- Product research: benchmark competing plugins by installs, ratings and support quality.
- Outreach: find popular but abandoned or poorly supported plugins.
- Market analysis: browse plugins by tag, author or popularity.

## Endpoints

| Endpoint | Description |
| --- | --- |
| `GET /v1/wp-plugins/search` | Search or browse WordPress.org plugins. |
| `GET /v1/wp-plugins/plugin/{slug}` | Get intelligence for one plugin by its wordpress.org slug, e.g. `akismet`. |

## Key Query Parameters

| Parameter | Description |
| --- | --- |
| `q` | Search text (or tag/author when `mode` is `tag`/`author`). |
| `mode` | `search` (default), `tag`, `author`, or `browse`. |
| `browse` | Browse list when `mode=browse`: `popular`, `updated`, `new`, `featured`. |
| `tag / author` | Tag, or author username. |
| `minActiveInstalls` | Only return plugins with at least this many active installs. |
| `notUpdatedForDays` | Only return plugins not updated for at least this many days (find abandoned plugins). |
| `maxRatingStars` | Only return plugins rated at or below this many stars. |
| `limit / page` | Results per page (1-50, default 10) and page number. |

## Quickstart

1. Subscribe to the API on [RapidAPI](https://rapidapi.com/romandevapi/api/wordpress-plugin-intelligence-api) (a free tier is available) and copy your `X-RapidAPI-Key`.
2. Export it: `export RAPIDAPI_KEY=your_rapidapi_key`
3. Run any example:

```bash
./example.sh           # cURL
node example.mjs       # Node.js 18+
python3 example.py     # Python 3
```

Equivalent cURL request:

```bash
curl --get "https://wordpress-plugin-intelligence-api.p.rapidapi.com/v1/wp-plugins/plugin/akismet" \
  -H "x-rapidapi-host: wordpress-plugin-intelligence-api.p.rapidapi.com" \
  -H "x-rapidapi-key: $RAPIDAPI_KEY"
```

Never commit your API key. The examples read it from the `RAPIDAPI_KEY` environment variable.

## Sample Response

Real response from `GET /v1/wp-plugins/plugin/akismet` (also saved in [`sample-response.json`](sample-response.json)):

```json
{
  "result": {
    "slug": "akismet",
    "name": "Akismet Anti-spam: Spam Protection",
    "url": "https://wordpress.org/plugins/akismet/",
    "version": "5.7.2",
    "author": "Automattic",
    "authorProfile": "https://profiles.wordpress.org/automattic/",
    "activeInstalls": 5000000,
    "downloads": null,
    "ratingStars": 4.7,
    "numRatings": 1187,
    "supportThreads": 1,
    "supportThreadsResolved": 1,
    "supportResolutionRate": 1,
    "lastUpdated": "2026-12-08T11:33:00Z",
    "daysSinceUpdate": 16,
    "added": "2005-10-20",
    "testedUpToWp": "7.2",
    "requiresWp": "5.8",
    "requiresPhp": "7.2",
    "homepage": "https://akismet.com/",
    "shortDescription": "",
    "tags": [
      "anti-spam",
      "antispam",
      "comments",
      "contact form",
      "spam"
    ],
    "downloadLink": "https://downloads.wordpress.org/plugin/akismet.5.7.2.zip",
    "checkedAt": "2026-12-24T12:23:48.520Z",
    "ratingBreakdown": {
      "1": 57,
      "2": 12,
      "3": 16,
      "4": 67,
      "5": 1035
    },
    "contributors": [
      "matt",
      "ryan",
      "andy",
      "mdawaffe",
      "tellyworth",
      "josephscott",
      "lessbloat",
      "eoigal",
      "cfinke",
      "automattic",
      "jgs",
      "procifer",
      "stephdau",
      "kbrownkd",
      "bluefuton",
      "derekspringer",
      "lschuyler",
      "andyperdomo",
      "akismetantispam"
    ],
    "donateLink": null
  }
}
```

For bulk exports, CSV/JSON datasets or scheduled runs, use the [Apify Actor](https://apify.com/romandev/wordpress-plugin-intelligence).

[Back to all examples](../README.md)
