#!/usr/bin/env bash
# SEC Form D Funding API - cURL example
# RapidAPI: https://rapidapi.com/romandevapi/api/sec-form-d-funding-api
# Requires: curl, and your RapidAPI key in the RAPIDAPI_KEY environment variable.
set -euo pipefail

: "${RAPIDAPI_KEY:?Set RAPIDAPI_KEY to your RapidAPI key (export RAPIDAPI_KEY=...)}"

curl --fail-with-body --silent --show-error --get \
  "https://sec-form-d-funding-api.p.rapidapi.com/v1/sec-form-d/search?q=AI&startDate=2026-12-17&endDate=2026-12-24&limit=2" \
  --header "x-rapidapi-host: sec-form-d-funding-api.p.rapidapi.com" \
  --header "x-rapidapi-key: ${RAPIDAPI_KEY}" \
  --header "accept: application/json"
echo
