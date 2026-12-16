#!/usr/bin/env bash
# Needs: export JYOTISH_KEY="your-key"  (free at https://api.jyotish.info/console)
set -euo pipefail
: "${JYOTISH_KEY:?Set JYOTISH_KEY first: export JYOTISH_KEY=your-key}"
# Kundali milan (Ashtakoota, 36 gunas) for two invented births
curl -sS -X POST https://api.jyotish.info/v1/milan \
  -H "x-api-key: $JYOTISH_KEY" \
  -H "content-type: application/json" \
  -d '{"boy":{"date":"1990-05-15","time":"10:30","tz":"Asia/Kolkata","lat":30.7333,"lon":76.7794},"girl":{"date":"1992-08-20","time":"06:15","tz":"Asia/Kolkata","lat":19.076,"lon":72.8777}}'
echo
