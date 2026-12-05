#!/usr/bin/env bash
# Search Google Shopping – cURL example
# Usage: PRICEBELL_API_KEY=your-key bash search.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://www.pricebell.dev/api/v1/search" \
  -H "Authorization: Bearer ${PRICEBELL_API_KEY}" \
  --data-urlencode 'query=airpods pro 2' \
  --data-urlencode marketplace=us
