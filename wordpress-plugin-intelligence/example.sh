#!/usr/bin/env bash
# WordPress Plugin Intelligence API - cURL example
# RapidAPI: https://rapidapi.com/romandevapi/api/wordpress-plugin-intelligence-api
# Requires: curl, and your RapidAPI key in the RAPIDAPI_KEY environment variable.
set -euo pipefail

: "${RAPIDAPI_KEY:?Set RAPIDAPI_KEY to your RapidAPI key (export RAPIDAPI_KEY=...)}"

curl --fail-with-body --silent --show-error --get \
  "https://wordpress-plugin-intelligence-api.p.rapidapi.com/v1/wp-plugins/plugin/akismet" \
  --header "x-rapidapi-host: wordpress-plugin-intelligence-api.p.rapidapi.com" \
  --header "x-rapidapi-key: ${RAPIDAPI_KEY}" \
  --header "accept: application/json"
echo
