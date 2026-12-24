# EU VAT & LEI Company Enrichment API — Examples

Validate EU VAT numbers against the official European Commission VIES service and enrich valid companies with their Legal Entity Identifier (LEI), registry number, legal address and status from the official GLEIF database. Also look up companies directly by LEI or legal name.

- **RapidAPI (real-time REST calls):** [EU VAT & LEI Company Enrichment API on RapidAPI](https://rapidapi.com/romandevapi/api/eu-vat-lei-company-enrichment-api)
- **Apify (bulk exports and scheduled runs):** [Apify Actor](https://apify.com/romandev/eu-vat-lei-company-enrichment)
- **RapidAPI host:** `eu-vat-lei-company-enrichment-api.p.rapidapi.com`

## Use Cases

- Invoicing compliance: confirm a customer's EU VAT number before issuing invoices.
- KYB/KYC onboarding: verify a business and attach its LEI and registry details.
- Company data enrichment: resolve company names to LEI records, addresses and status.

## Endpoints

| Endpoint | Description |
| --- | --- |
| `GET /v1/eu-vat-lei/validate` | Validate an EU VAT number and enrich it with LEI data. |
| `GET /v1/eu-vat-lei/lei` | Look up an LEI record by LEI or company name. |
| `GET /v1/eu-vat-lei/search` | Search LEI records by company name. |

## Key Query Parameters

| Parameter | Endpoint | Description |
| --- | --- | --- |
| `vat` | `/validate` (required) | EU VAT number including the country prefix, e.g. `IE6388047V` or `DE811907980`. |
| `enrich` | `/validate` | Also look up the LEI record in GLEIF when the VAT number is valid (default `true`). |
| `lei` | `/lei` | 20-character LEI. |
| `name` | `/lei` or `/search` | Company legal name. Required on `/search`; used on `/lei` when `lei` is omitted. |
| `country` | `/lei` or `/search` | Optional 2-letter ISO country filter for name lookups. |
| `limit` | `/search` | Maximum number of results (1-50, default 10). |

## Quickstart

1. Subscribe to the API on [RapidAPI](https://rapidapi.com/romandevapi/api/eu-vat-lei-company-enrichment-api) (a free tier is available) and copy your `X-RapidAPI-Key`.
2. Export it: `export RAPIDAPI_KEY=your_rapidapi_key`
3. Run any example:

```bash
./example.sh           # cURL
node example.mjs       # Node.js 18+
python3 example.py     # Python 3
```

Equivalent cURL request:

```bash
curl --get "https://eu-vat-lei-company-enrichment-api.p.rapidapi.com/v1/eu-vat-lei/search?name=SAP&limit=2" \
  -H "x-rapidapi-host: eu-vat-lei-company-enrichment-api.p.rapidapi.com" \
  -H "x-rapidapi-key: $RAPIDAPI_KEY"
```

Never commit your API key. The examples read it from the `RAPIDAPI_KEY` environment variable.

## Sample Response

Real response from `GET /v1/eu-vat-lei/search?name=SAP&limit=2` (also saved in [`sample-response.json`](sample-response.json)):

```json
{
  "count": 2,
  "limit": 2,
  "results": [
    {
      "matchType": "candidate",
      "lei": "506700A0WUD4K8ZW4833",
      "legalName": "Personalvorsorgestiftung der SAP (Schweiz) AG",
      "entityStatus": "ACTIVE",
      "jurisdiction": "CH",
      "companyRegistryNumber": "CHE109916934",
      "legalAddress": "Leugenestrasse 6, SAP (Schweiz) AG, 2504, Biel/Bienne, CH-BE, CH",
      "headquartersAddress": "Leugenestrasse 6, SAP (Schweiz) AG, 2504, Biel/Bienne, CH-BE, CH",
      "entityCreated": "2002-07-10T00:00:00Z",
      "leiStatus": "ISSUED",
      "leiLastUpdated": "2026-05-28T12:07:20Z",
      "bic": []
    },
    {
      "matchType": "candidate",
      "lei": "4851005I0OI18GY0DC47",
      "legalName": "CEMENTNI IZDELKI ZOBEC d.o.o.",
      "entityStatus": "ACTIVE",
      "jurisdiction": "SI",
      "companyRegistryNumber": "2044129000",
      "legalAddress": "Ljubljanska cesta 043, 1293, \u0160MARJE - SAP, SI",
      "headquartersAddress": "Ljubljanska cesta 043, 1293, \u0160MARJE - SAP, SI",
      "entityCreated": "2005-01-31T00:00:00Z",
      "leiStatus": "ISSUED",
      "leiLastUpdated": "2026-10-20T00:00:00Z",
      "bic": []
    }
  ]
}
```

For bulk exports, CSV/JSON datasets or scheduled runs, use the [Apify Actor](https://apify.com/romandev/eu-vat-lei-company-enrichment).

[Back to all examples](../README.md)
