#!/usr/bin/env bash
# SEC Investment Adviser Directory API - cURL example
# RapidAPI: https://rapidapi.com/romandevapi/api/sec-investment-adviser-directory-api
# Requires: curl, and your RapidAPI key in the RAPIDAPI_KEY environment variable.
set -euo pipefail

: "${RAPIDAPI_KEY:?Set RAPIDAPI_KEY to your RapidAPI key (export RAPIDAPI_KEY=...)}"

curl --fail-with-body --silent --show-error --get \
  "https://sec-investment-adviser-directory-api.p.rapidapi.com/v1/sec-form-adv/advisers?name=vanguard&limit=2" \
  --header "x-rapidapi-host: sec-investment-adviser-directory-api.p.rapidapi.com" \
  --header "x-rapidapi-key: ${RAPIDAPI_KEY}" \
  --header "accept: application/json"
echo
