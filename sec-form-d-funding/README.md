# SEC Form D Funding API — Examples

Find newly funded private companies from official SEC Form D filings. Filter by keyword, filing date range, state, city, company name, industry and offering size, and get issuer contact details, amounts raised and the executives and directors named on each filing. Data comes live from U.S. SEC EDGAR.

- **RapidAPI (real-time REST calls):** [SEC Form D Funding API on RapidAPI](https://rapidapi.com/romandevapi/api/sec-form-d-funding-api)
- **Apify (bulk exports and scheduled runs):** [Apify Actor](https://apify.com/romandev/sec-form-d-funding-leads)
- **RapidAPI host:** `sec-form-d-funding-api.p.rapidapi.com`

## Use Cases

- Funding-lead generation: spot startups and private companies right after they file a raise.
- Sales prospecting: reach newly capitalized companies with fresh budgets.
- Market research: track private fundraising activity by industry, state or date range.

## Endpoints

| Endpoint | Description |
| --- | --- |
| `GET /v1/sec-form-d/filings` | List recent Form D filings, newest first. |
| `GET /v1/sec-form-d/search` | Search Form D filings with the same filters (full-text keyword search via `q`). |

## Key Query Parameters

| Parameter | Description |
| --- | --- |
| `q` | Full-text keyword search across the Form D filing (company name, executives, description), e.g. `robotics`. |
| `startDate / endDate` | Filing date range (YYYY-MM-DD). `endDate` defaults to today. |
| `daysBack` | Days before `endDate` to include when `startDate` is omitted (default 7). |
| `state` | Issuer business state(s), 2-letter codes, comma-separated, e.g. `CA,NY`. |
| `industry` | Industry group substring(s), comma-separated, e.g. `technology,real estate,biotechnology`. |
| `city / company` | Issuer city or company name substring. |
| `excludePooledFunds` | Skip hedge, PE and VC funds (default `true`). |
| `includeAmendments` | Include Form D/A amendments (default `false`). |
| `minOfferingAmount / minAmountSold` | Minimum total offering amount or amount sold, in USD. |
| `limit / offset` | Results per page (1-50, default 10) and pagination offset. |

## Quickstart

1. Subscribe to the API on [RapidAPI](https://rapidapi.com/romandevapi/api/sec-form-d-funding-api) (a free tier is available) and copy your `X-RapidAPI-Key`.
2. Export it: `export RAPIDAPI_KEY=your_rapidapi_key`
3. Run any example:

```bash
./example.sh           # cURL
node example.mjs       # Node.js 18+
python3 example.py     # Python 3
```

Equivalent cURL request:

```bash
curl --get "https://sec-form-d-funding-api.p.rapidapi.com/v1/sec-form-d/search?q=AI&startDate=2026-12-17&endDate=2026-12-24&limit=2" \
  -H "x-rapidapi-host: sec-form-d-funding-api.p.rapidapi.com" \
  -H "x-rapidapi-key: $RAPIDAPI_KEY"
```

Never commit your API key. The examples read it from the `RAPIDAPI_KEY` environment variable.

## Sample Response

Real response from `GET /v1/sec-form-d/search?q=AI&startDate=2026-12-17&endDate=2026-12-24&limit=2` (also saved in [`sample-response.json`](sample-response.json)):

```json
{
  "count": 2,
  "limit": 2,
  "offset": 0,
  "hasMore": true,
  "truncated": false,
  "filters": {
    "q": "AI",
    "startDate": "2026-12-17",
    "endDate": "2026-12-24",
    "state": [],
    "industry": [],
    "city": null,
    "company": null,
    "excludePooledFunds": true,
    "includeAmendments": false,
    "minOfferingAmount": null,
    "minAmountSold": null
  },
  "stats": {
    "filingsExamined": 8,
    "parseErrors": 0
  },
  "results": [
    {
      "accessionNumber": "0002147318-26-000002",
      "formType": "D",
      "filedDate": "2026-12-22",
      "cik": "0002147318",
      "companyName": "TrayVerify AI, Inc.",
      "entityType": "Corporation",
      "jurisdictionOfIncorporation": "DELAWARE",
      "yearOfIncorporation": 2025,
      "street": "222 WOODLAWN ROAD",
      "city": "BALTIMORE",
      "state": "MD",
      "stateDescription": "MARYLAND",
      "zip": "21210",
      "phone": "(708) 762-9729",
      "industry": "Other Technology",
      "revenueRange": "Decline to Disclose",
      "totalOfferingAmount": 3000000,
      "offeringIsIndefinite": false,
      "totalAmountSold": 275000,
      "totalRemaining": 2725000,
      "minimumInvestment": 0,
      "investorCount": 2,
      "dateOfFirstSale": "2026-12-15",
      "isAmendment": false,
      "securityTypes": [
        "Other"
      ],
      "exemptions": [
        "06b"
      ],
      "relatedPersons": [
        {
          "name": "Robert Wray",
          "roles": [
            "Executive Officer",
            "Director"
          ],
          "title": null,
          "city": "Baltimore",
          "state": "MD"
        },
        {
          "name": "Richard M. Valway II",
          "roles": [
            "Executive Officer",
            "Director"
          ],
          "title": null,
          "city": "Baltimore",
          "state": "MD"
        }
      ],
      "filingIndexUrl": "https://www.sec.gov/Archives/edgar/data/2147318/000214731826000002/0002147318-26-000002-index.htm",
      "xmlUrl": "https://www.sec.gov/Archives/edgar/data/2147318/000214731826000002/primary_doc.xml"
    },
    {
      "accessionNumber": "0002167175-26-000001",
      "formType": "D",
      "filedDate": "2026-12-17",
      "cik": "0002167175",
      "companyName": "Silverside AI LLC",
      "entityType": "Limited Liability Company",
      "jurisdictionOfIncorporation": "DELAWARE",
      "yearOfIncorporation": 2024,
      "street": "2265 BATTERY STREET, 4TH FLOOR",
      "city": "SAN FRANCISCO",
      "state": "CA",
      "stateDescription": "CALIFORNIA",
      "zip": "94111",
      "phone": "925-963-7467",
      "industry": "Other",
      "revenueRange": "Decline to Disclose",
      "totalOfferingAmount": 3000000,
      "offeringIsIndefinite": false,
      "totalAmountSold": 1555000,
      "totalRemaining": 1445000,
      "minimumInvestment": 1,
      "investorCount": 13,
      "dateOfFirstSale": "2026-09-22",
      "isAmendment": false,
      "securityTypes": [
        "Other"
      ],
      "exemptions": [
        "06b"
      ],
      "relatedPersons": [
        {
          "name": "Andrew O'Dell",
          "roles": [
            "Executive Officer",
            "Director"
          ],
          "title": null,
          "city": "San Francisco",
          "state": "CA"
        },
        {
          "name": "Paulo Jorge Caldas Pereira Jr.",
          "roles": [
            "Executive Officer",
            "Director"
          ],
          "title": null,
          "city": "San Francisco",
          "state": "CA"
        }
      ],
      "filingIndexUrl": "https://www.sec.gov/Archives/edgar/data/2167175/000216717526000001/0002167175-26-000001-index.htm",
      "xmlUrl": "https://www.sec.gov/Archives/edgar/data/2167175/000216717526000001/primary_doc.xml"
    }
  ]
}
```

For bulk exports, CSV/JSON datasets or scheduled runs, use the [Apify Actor](https://apify.com/romandev/sec-form-d-funding-leads).

[Back to all examples](../README.md)
