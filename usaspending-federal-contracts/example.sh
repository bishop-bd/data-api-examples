#!/usr/bin/env bash
# USAspending Federal Contracts API - cURL example
# RapidAPI: https://rapidapi.com/romandevapi/api/usaspending-federal-contracts-api1
# Requires: curl, and your RapidAPI key in the RAPIDAPI_KEY environment variable.
set -euo pipefail

: "${RAPIDAPI_KEY:?Set RAPIDAPI_KEY to your RapidAPI key (export RAPIDAPI_KEY=...)}"

curl --fail-with-body --silent --show-error --get \
  "https://usaspending-federal-contracts-api1.p.rapidapi.com/v1/usaspending/awards?keyword=cybersecurity&startDate=2026-11-24&endDate=2026-12-24&limit=2" \
  --header "x-rapidapi-host: usaspending-federal-contracts-api1.p.rapidapi.com" \
  --header "x-rapidapi-key: ${RAPIDAPI_KEY}" \
  --header "accept: application/json"
echo
