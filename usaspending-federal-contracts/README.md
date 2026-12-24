# USAspending Federal Contracts API — Examples

Search official U.S. federal contract awards from USAspending.gov by keyword, awarding agency, NAICS code, recipient, place-of-performance state, date range and award amount. Returns recipient, amount, agency, NAICS/PSC codes, description and a link to each award.

- **RapidAPI (real-time REST calls):** [USAspending Federal Contracts API on RapidAPI](https://rapidapi.com/romandevapi/api/usaspending-federal-contracts-api1)
- **Apify (bulk exports and scheduled runs):** [Apify Actor](https://apify.com/romandev/usaspending-federal-contracts)
- **RapidAPI host:** `usaspending-federal-contracts-api1.p.rapidapi.com`

## Use Cases

- Government-contracting lead generation: find newly awarded contracts in your niche.
- Competitor tracking: follow awards won by specific recipients.
- Market research: size federal spending by agency, NAICS code or state.

## Endpoints

| Endpoint | Description |
| --- | --- |
| `GET /v1/usaspending/awards` | Search federal contract awards. |
| `GET /v1/usaspending/agencies` | List top-level awarding agencies. |

## Key Query Parameters

| Parameter | Description |
| --- | --- |
| `keyword` | Keyword(s), comma-separated, at least 3 characters each. |
| `agency` | Awarding top-level agency name or abbreviation, comma-separated, e.g. `DOD, NASA`. |
| `naics` | NAICS code(s), 2-6 digits, comma-separated. |
| `recipient` | Recipient name search text (at least 3 characters). |
| `state` | Place of performance state(s), 2-letter codes, comma-separated. |
| `startDate / endDate / daysBack` | Date range (YYYY-MM-DD); `daysBack` defaults to 30 when `startDate` is omitted. |
| `dateType` | `new_awards_only` (default) or `action_date`. |
| `minAmount / maxAmount` | Award amount range in USD. |
| `awardType` | Award type codes, comma-separated. Contracts: `A, B, C, D` (default). IDVs: `IDV_A`...`IDV_E`. Grants: `02, 03, 04, 05`. |
| `sortBy` | `amount` (default) or `newest`. |
| `limit / page` | Results per page (1-50, default 10) and page number. |

## Quickstart

1. Subscribe to the API on [RapidAPI](https://rapidapi.com/romandevapi/api/usaspending-federal-contracts-api1) (a free tier is available) and copy your `X-RapidAPI-Key`.
2. Export it: `export RAPIDAPI_KEY=your_rapidapi_key`
3. Run any example:

```bash
./example.sh           # cURL
node example.mjs       # Node.js 18+
python3 example.py     # Python 3
```

Equivalent cURL request:

```bash
curl --get "https://usaspending-federal-contracts-api1.p.rapidapi.com/v1/usaspending/awards?keyword=cybersecurity&startDate=2026-11-24&endDate=2026-12-24&limit=2" \
  -H "x-rapidapi-host: usaspending-federal-contracts-api1.p.rapidapi.com" \
  -H "x-rapidapi-key: $RAPIDAPI_KEY"
```

Never commit your API key. The examples read it from the `RAPIDAPI_KEY` environment variable.

## Sample Response

Real response from `GET /v1/usaspending/awards?keyword=cybersecurity&startDate=2026-11-24&endDate=2026-12-24&limit=2` (also saved in [`sample-response.json`](sample-response.json)):

```json
{
  "count": 2,
  "limit": 2,
  "page": 1,
  "hasMore": true,
  "filters": {
    "startDate": "2026-11-24",
    "endDate": "2026-12-24",
    "dateType": "new_awards_only",
    "keyword": [
      "cybersecurity"
    ],
    "agency": [],
    "naics": [],
    "recipient": null,
    "state": [],
    "minAmount": null,
    "maxAmount": null,
    "awardType": [
      "A",
      "B",
      "C",
      "D"
    ],
    "sortBy": "amount"
  },
  "results": [
    {
      "awardId": "68HERW27F0032",
      "generatedInternalId": "CONT_AWD_68HERW27F0032_6800_68HERC23D0008_6800",
      "recipientName": "GENERAL DYNAMICS INFORMATION TECHNOLOGY, INC.",
      "recipientUei": "SMNWM6HN79X5",
      "awardAmount": 1400000,
      "startDate": "2027-01-09",
      "endDate": "2028-01-08",
      "baseObligationDate": "2026-12-11",
      "awardingAgency": "Environmental Protection Agency",
      "awardingSubAgency": "Environmental Protection Agency",
      "contractAwardType": "DELIVERY ORDER",
      "description": "R499 WATER SECTOR CYBERSECURITY SUPPORT SERVICES",
      "naicsCode": "541620",
      "naicsDescription": "ENVIRONMENTAL CONSULTING SERVICES",
      "pscCode": "R499",
      "pscDescription": "SUPPORT- PROFESSIONAL: OTHER",
      "placeOfPerformanceCity": "FALLS CHURCH",
      "placeOfPerformanceState": "VA",
      "placeOfPerformanceCountry": "UNITED STATES",
      "awardUrl": "https://www.usaspending.gov/award/CONT_AWD_68HERW27F0032_6800_68HERC23D0008_6800",
      "fetchedAt": "2026-12-24T12:23:48.696Z"
    },
    {
      "awardId": "13TECH27F0002",
      "generatedInternalId": "CONT_AWD_13TECH27F0002_1323_13TECH27A0001_1323",
      "recipientName": "TRUE ZERO TECHNOLOGIES, LLC",
      "recipientUei": "T7FZY7L6JRX6",
      "awardAmount": 1050000,
      "startDate": "2026-12-11",
      "endDate": "2027-12-10",
      "baseObligationDate": "2026-12-09",
      "awardingAgency": "Department of Commerce",
      "awardingSubAgency": "U.S. Census Bureau",
      "contractAwardType": "BPA CALL",
      "description": "CYBERSECURITY SUPPORT SERVICES ORDER 3 CYBERSECURITY OPERATIONS",
      "naicsCode": "541512",
      "naicsDescription": "COMPUTER SYSTEMS DESIGN SERVICES",
      "pscCode": "R799",
      "pscDescription": "SUPPORT- MANAGEMENT: OTHER",
      "placeOfPerformanceCity": "SUITLAND",
      "placeOfPerformanceState": "MD",
      "placeOfPerformanceCountry": "UNITED STATES",
      "awardUrl": "https://www.usaspending.gov/award/CONT_AWD_13TECH27F0002_1323_13TECH27A0001_1323",
      "fetchedAt": "2026-12-24T12:23:48.696Z"
    }
  ]
}
```

For bulk exports, CSV/JSON datasets or scheduled runs, use the [Apify Actor](https://apify.com/romandev/usaspending-federal-contracts).

[Back to all examples](../README.md)
