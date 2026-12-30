#!/usr/bin/env bash
# Mobile.bg Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/mobilebg/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.mobile.bg/obiava-11785746636843340-audi-a1-1-4-benzin
