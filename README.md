# Public Data API Examples: SEC Form D, SEC Investment Advisers, EU VAT & LEI, WordPress Plugins, USAspending

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Ready-to-run examples (cURL, Node.js, and Python) for five REST APIs built on **official public data sources**: SEC EDGAR Form D filings, the SEC investment adviser (Form ADV) directory, EU VIES VAT validation with GLEIF LEI records, the WordPress.org plugin directory, and USAspending.gov federal contracts.

Each API is available two ways:

- **RapidAPI** for real-time REST calls from your app or scripts.
- **Apify** for bulk exports, datasets, and scheduled runs.

## APIs

| API | What it does | Real-time REST (RapidAPI) | Bulk / scheduled (Apify) | Examples |
| --- | --- | --- | --- | --- |
| [SEC Form D Funding API](sec-form-d-funding/) | Find newly funded private companies from official SEC Form D filings. | [RapidAPI](https://rapidapi.com/romandevapi/api/sec-form-d-funding-api) | [Apify](https://apify.com/romandev/sec-form-d-funding-leads) | [`sec-form-d-funding/`](sec-form-d-funding/README.md) |
| [SEC Investment Adviser Directory API](sec-investment-adviser-directory/) | Search registered investment advisers (RIAs) from the official SEC Form ADV directory. | [RapidAPI](https://rapidapi.com/romandevapi/api/sec-investment-adviser-directory-api) | [Apify](https://apify.com/romandev/sec-form-adv-ria-directory) | [`sec-investment-adviser-directory/`](sec-investment-adviser-directory/README.md) |
| [EU VAT & LEI Company Enrichment API](eu-vat-lei-enrichment/) | Validate EU VAT numbers with VIES and enrich companies with LEI data from GLEIF. | [RapidAPI](https://rapidapi.com/romandevapi/api/eu-vat-lei-company-enrichment-api) | [Apify](https://apify.com/romandev/eu-vat-lei-company-enrichment) | [`eu-vat-lei-enrichment/`](eu-vat-lei-enrichment/README.md) |
| [WordPress Plugin Intelligence API](wordpress-plugin-intelligence/) | Competitive intelligence on WordPress.org plugins: installs, ratings, support, and freshness. | [RapidAPI](https://rapidapi.com/romandevapi/api/wordpress-plugin-intelligence-api) | [Apify](https://apify.com/romandev/wordpress-plugin-intelligence) | [`wordpress-plugin-intelligence/`](wordpress-plugin-intelligence/README.md) |
| [USAspending Federal Contracts API](usaspending-federal-contracts/) | Search official U.S. federal contract awards from USAspending.gov. | [RapidAPI](https://rapidapi.com/romandevapi/api/usaspending-federal-contracts-api1) | [Apify](https://apify.com/romandev/usaspending-federal-contracts) | [`usaspending-federal-contracts/`](usaspending-federal-contracts/README.md) |

## Requirements

- A RapidAPI account and API key (`X-RapidAPI-Key`)
- `curl` for the shell examples
- Node.js 18+ for `example.mjs` (no extra packages)
- Python 3 for `example.py` (standard library only)

## Quickstart

1. Open an API on RapidAPI (links above), subscribe to a plan (a free tier is available), and copy your `X-RapidAPI-Key`.
2. Set it as an environment variable:

```bash
export RAPIDAPI_KEY=your_rapidapi_key
```

3. Run an example from any subfolder:

```bash
cd sec-form-d-funding
./example.sh           # cURL
node example.mjs       # Node.js 18+ (no dependencies)
python3 example.py     # Python 3 (standard library only)
```

Every request uses the RapidAPI headers:

```http
x-rapidapi-host: <api host>
x-rapidapi-key: $RAPIDAPI_KEY
```

Keep your key private. Never commit it to source control.

## Repository Layout

```
.
├── README.md
├── LICENSE
├── .gitignore
├── sec-form-d-funding/
├── sec-investment-adviser-directory/
├── eu-vat-lei-enrichment/
├── wordpress-plugin-intelligence/
└── usaspending-federal-contracts/
```

Each folder contains:

- `README.md` — description, use cases, endpoints, query parameters, and a real sample response
- `example.sh` — cURL example
- `example.mjs` — Node.js 18+ example using the built-in `fetch`
- `example.py` — Python 3 example using `urllib.request`
- `sample-response.json` — a real JSON response from the API

## License

This project is licensed under the [MIT License](LICENSE).
