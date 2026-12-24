# SEC Investment Adviser Directory API — Examples

Search the official SEC Investment Adviser Public Disclosure (IAPD) directory of registered investment advisers (RIAs) and exempt reporting advisers. Filter by firm name, state, city, CRD or SEC number, firm type and assets under management, and get addresses, phone, website, employees, AUM, client breakdown and disciplinary flags. The directory is refreshed from the SEC daily compilation feed.

- **RapidAPI (real-time REST calls):** [SEC Investment Adviser Directory API on RapidAPI](https://rapidapi.com/romandevapi/api/sec-investment-adviser-directory-api)
- **Apify (bulk exports and scheduled runs):** [Apify Actor](https://apify.com/romandev/sec-form-adv-ria-directory)
- **RapidAPI host:** `sec-investment-adviser-directory-api.p.rapidapi.com`

## Use Cases

- B2B lead generation: build lists of RIAs by state, size or AUM.
- Compliance: look up a firm's registration status, CRD/SEC numbers and disciplinary disclosures.
- Competitive research: compare advisers by AUM, employees and client mix.

## Endpoints

| Endpoint | Description |
| --- | --- |
| `GET /v1/sec-form-adv/advisers` | Search and filter adviser firms from the SEC Form ADV compilation feed. |
| `GET /v1/sec-form-adv/advisers/{crd}` | Get one adviser firm by its CRD number, e.g. `/v1/sec-form-adv/advisers/106715`. |

## Key Query Parameters

| Parameter | Description |
| --- | --- |
| `name (or q)` | Case-insensitive substring of the business or legal name. |
| `state / city` | Main office state(s) (2-letter codes, comma-separated) or city substring. |
| `crd / secNumber` | CRD number(s) or SEC file number(s), comma-separated, e.g. `801-56972`. |
| `firmType` | Firm type(s), comma-separated: `Registered`, `ERA`. |
| `source` | `sec` (default), `state`, or `both`. |
| `minAum / maxAum` | Regulatory AUM range in USD. |
| `hasDisciplinaryDisclosure` | Filter by whether the firm reported a disciplinary disclosure. |
| `sortBy` | `aum`, `name`, or `none` (default). |
| `limit / offset` | Results per page (1-50, default 10) and pagination offset. |

## Quickstart

1. Subscribe to the API on [RapidAPI](https://rapidapi.com/romandevapi/api/sec-investment-adviser-directory-api) (a free tier is available) and copy your `X-RapidAPI-Key`.
2. Export it: `export RAPIDAPI_KEY=your_rapidapi_key`
3. Run any example:

```bash
./example.sh           # cURL
node example.mjs       # Node.js 18+
python3 example.py     # Python 3
```

Equivalent cURL request:

```bash
curl --get "https://sec-investment-adviser-directory-api.p.rapidapi.com/v1/sec-form-adv/advisers?name=vanguard&limit=2" \
  -H "x-rapidapi-host: sec-investment-adviser-directory-api.p.rapidapi.com" \
  -H "x-rapidapi-key: $RAPIDAPI_KEY"
```

Never commit your API key. The examples read it from the `RAPIDAPI_KEY` environment variable.

## Sample Response

Real response from `GET /v1/sec-form-adv/advisers?name=vanguard&limit=2` (also saved in [`sample-response.json`](sample-response.json)):

```json
{
  "count": 2,
  "totalMatches": 8,
  "limit": 2,
  "offset": 0,
  "hasMore": true,
  "filters": {
    "source": "sec",
    "name": "vanguard",
    "state": [],
    "city": null,
    "crd": [],
    "secNumber": [],
    "firmType": [],
    "minAum": null,
    "maxAum": null,
    "sortBy": "none"
  },
  "directory": {
    "loadedAt": "2026-12-24T06:49:15.466Z",
    "feedFiles": [
      "IA_FIRM_SEC_Feed_12_23_2026.xml.gz",
      "IA_FIRM_STATE_Feed_12_23_2026.xml.gz"
    ]
  },
  "results": [
    {
      "crdNumber": "106715",
      "secNumber": "801-49601",
      "source": "sec",
      "businessName": "VANGUARD ADVISERS, INC.",
      "legalName": "VANGUARD ADVISERS, INC.",
      "firmType": "Registered",
      "registrationStatus": "APPROVED",
      "registrationDate": "1995-07-28",
      "stateRegistrations": [],
      "noticeFiledStates": [
        "NH",
        "VT",
        "AL",
        "AK",
        "AZ",
        "AR",
        "CA",
        "CO",
        "DE",
        "DC",
        "ID",
        "IL",
        "IN",
        "IA",
        "KS",
        "KY",
        "LA",
        "MD",
        "MA",
        "MI",
        "MN",
        "MS",
        "NE",
        "NV",
        "NJ",
        "NM",
        "NY",
        "NC",
        "ND",
        "OH",
        "OK",
        "OR",
        "PA",
        "PR",
        "RI",
        "SC",
        "TN",
        "UT",
        "VA",
        "WV",
        "WI",
        "WY",
        "VI",
        "MO",
        "WA",
        "TX",
        "MT",
        "HI",
        "CT",
        "FL",
        "SD",
        "ME",
        "GA"
      ],
      "street": "100 VANGUARD BLVD",
      "city": "MALVERN",
      "state": "PA",
      "country": "United States",
      "postalCode": "19355",
      "phone": "610-669-1000",
      "website": "https://investor.vanguard.com/advice/robo-advisor",
      "socialLinks": [
        "HTTPS://WWW.LINKEDIN.COM/COMPANY/VANGUARD",
        "https://www.linkedin.com/showcase/vanguard-institutional-investing/",
        "HTTPS://WWW.X.COM/VANGUARD_GROUP",
        "HTTPS://WWW.FACEBOOK.COM/VANGUARD",
        "HTTPS://WWW.YOUTUBE.COM/VANGUARD",
        "HTTPS://WWW.INSTAGRAM.COM/VANGUARDGROUP",
        "https://x.com/Vanguard_FA"
      ],
      "organizationForm": "Corporation",
      "totalEmployees": 2208,
      "advisoryEmployees": 1903,
      "regulatoryAum": 344619578214,
      "discretionaryAum": 120702382632,
      "nonDiscretionaryAum": 223917195582,
      "totalAccounts": 791528,
      "reportedClients": 791528,
      "clientsByType": {
        "individuals": {
          "clients": 711336,
          "fewerThanFive": false,
          "aum": 164798715692
        },
        "highNetWorthIndividuals": {
          "clients": 80159,
          "fewerThanFive": false,
          "aum": 164525130429
        },
        "pooledVehicles": {
          "clients": 12,
          "fewerThanFive": false,
          "aum": 15295732093
        },
        "otherAdvisers": {
          "clients": 21,
          "fewerThanFive": false,
          "aum": 0
        }
      },
      "hasDisciplinaryDisclosure": true,
      "latestFilingDate": "2026-12-18",
      "profileUrl": "https://adviserinfo.sec.gov/firm/summary/106715"
    },
    {
      "crdNumber": "105958",
      "secNumber": "801-11953",
      "source": "sec",
      "businessName": "VANGUARD GROUP INC",
      "legalName": "THE VANGUARD GROUP, INC.",
      "firmType": "Registered",
      "registrationStatus": "APPROVED",
      "registrationDate": "1976-08-23",
      "stateRegistrations": [],
      "noticeFiledStates": [],
      "street": "100 VANGUARD BLVD",
      "city": "MALVERN",
      "state": "PA",
      "country": "United States",
      "postalCode": "19355",
      "phone": "610-669-1000",
      "website": "https://www.vanguard.com",
      "socialLinks": [
        "https://www.linkedin.com/in/natalielamarque",
        "https://www.linkedin.com/in/joanna-rotenberg",
        "HTTPS://X.COM/VANGUARD_INSTL",
        "HTTPS://INSTAGRAM.COM/VANGUARDGROUP",
        "HTTPS://WWW.YOUTUBE.COM/VANGUARD",
        "HTTPS://WWW.FACEBOOK.COM/VANGUARD",
        "HTTPS://X.COM/VANGUARD_GROUP",
        "HTTPS://X.COM/VANGUARD_FA",
        "HTTPS://WWW.LINKEDIN.COM/COMPANY/VANGUARD",
        "https://www.linkedin.com/in/nitin-tandon-",
        "https://www.linkedin.com/in/salim-ramji-4a3630a2",
        "https://www.linkedin.com/in/gregory-davis",
        "https://www.linkedin.com/in/john-bendl-738618133",
        "https://www.linkedin.com/in/amma-boateng-487b7220",
        "https://www.linkedin.com/in/joncouture",
        "https://www.linkedin.com/in/joe-brennan-cfa",
        "https://www.linkedin.com/in/lauren-valente-9004844",
        "https://www.linkedin.com/in/chris-mcisaac",
        "HTTPS://WWW.INSTAGRAM.COM/LIFEATVANGUARD",
        "https://www.linkedin.com/showcase/vanguard-financial-advisor-services/",
        "HTTPS://WWW.FACEBOOK.COM/LIFEATVANGUARD",
        "https://www.linkedin.com/in/vanguardjohnjames/"
      ],
      "organizationForm": "Corporation",
      "totalEmployees": 1702,
      "advisoryEmployees": 19,
      "regulatoryAum": 11092665107962,
      "discretionaryAum": 11092665107962,
      "nonDiscretionaryAum": 0,
      "totalAccounts": 228,
      "reportedClients": 228,
      "clientsByType": {
        "investmentCompanies": {
          "clients": 228,
          "fewerThanFive": false,
          "aum": 11092665107962
        }
      },
      "hasDisciplinaryDisclosure": true,
      "latestFilingDate": "2026-12-18",
      "profileUrl": "https://adviserinfo.sec.gov/firm/summary/105958"
    }
  ]
}
```

For bulk exports, CSV/JSON datasets or scheduled runs, use the [Apify Actor](https://apify.com/romandev/sec-form-adv-ria-directory).

[Back to all examples](../README.md)
