// SEC Investment Adviser Directory API - Node.js 18+ example (zero dependencies, built-in fetch)
// RapidAPI: https://rapidapi.com/romandevapi/api/sec-investment-adviser-directory-api
// Run: RAPIDAPI_KEY=your_key node example.mjs

const HOST = "sec-investment-adviser-directory-api.p.rapidapi.com";
const apiKey = process.env.RAPIDAPI_KEY;

if (!apiKey) {
  console.error("Set RAPIDAPI_KEY to your RapidAPI key, e.g. RAPIDAPI_KEY=your_key node example.mjs");
  process.exit(1);
}

const url = new URL("https://" + HOST + "/v1/sec-form-adv/advisers?name=vanguard&limit=2");

const response = await fetch(url, {
  headers: {
    "x-rapidapi-host": HOST,
    "x-rapidapi-key": apiKey,
    accept: "application/json",
  },
});

const body = await response.text();
if (!response.ok) {
  console.error(`Request failed: HTTP ${response.status} ${response.statusText}`);
  console.error(body);
  process.exit(1);
}

console.log(JSON.stringify(JSON.parse(body), null, 2));
