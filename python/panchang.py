"""Panchang for New Delhi on a date, names in Hindi. Needs: pip install requests, and
export JYOTISH_KEY="your-key"  (free at https://api.jyotish.info/console)"""
import json
import os
import sys

import requests

KEY = os.environ.get("JYOTISH_KEY")
if not KEY:
    sys.exit("Set JYOTISH_KEY first: export JYOTISH_KEY=your-key")

r = requests.post(
    "https://api.jyotish.info/v1/panchang",
    headers={"x-api-key": KEY},
    json={"date": "2026-12-01", "tz": "Asia/Kolkata", "lat": 28.6139, "lon": 77.209, "lang": "hi"},
    timeout=30,
)
body = r.json()
if not r.ok:
    sys.exit(f"Error {r.status_code}: {body.get('error')} - {body.get('message')} (request {body.get('request_id')})")

print(json.dumps(body["data"], indent=2, ensure_ascii=False))
