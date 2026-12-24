#!/usr/bin/env bash
# EU VAT & LEI Company Enrichment API - cURL example
# RapidAPI: https://rapidapi.com/romandevapi/api/eu-vat-lei-company-enrichment-api
# Requires: curl, and your RapidAPI key in the RAPIDAPI_KEY environment variable.
set -euo pipefail

: "${RAPIDAPI_KEY:?Set RAPIDAPI_KEY to your RapidAPI key (export RAPIDAPI_KEY=...)}"

curl --fail-with-body --silent --show-error --get \
  "https://eu-vat-lei-company-enrichment-api.p.rapidapi.com/v1/eu-vat-lei/search?name=SAP&limit=2" \
  --header "x-rapidapi-host: eu-vat-lei-company-enrichment-api.p.rapidapi.com" \
  --header "x-rapidapi-key: ${RAPIDAPI_KEY}" \
  --header "accept: application/json"
echo
