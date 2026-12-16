"""Kundali milan (Ashtakoota, 36 gunas) for two invented births. Needs: pip install requests, and
export JYOTISH_KEY="your-key"  (free at https://api.jyotish.info/console)"""
import json
import os
import sys

import requests

KEY = os.environ.get("JYOTISH_KEY")
if not KEY:
    sys.exit("Set JYOTISH_KEY first: export JYOTISH_KEY=your-key")

pair = {
    "boy": {"date": "1990-05-15", "time": "10:30", "tz": "Asia/Kolkata", "lat": 30.7333, "lon": 76.7794},
    "girl": {"date": "1992-08-20", "time": "06:15", "tz": "Asia/Kolkata", "lat": 19.076, "lon": 72.8777},
}

r = requests.post("https://api.jyotish.info/v1/milan", headers={"x-api-key": KEY}, json=pair, timeout=30)
body = r.json()
if not r.ok:
    sys.exit(f"Error {r.status_code}: {body.get('error')} - {body.get('message')} (request {body.get('request_id')})")

print(json.dumps(body["data"], indent=2, ensure_ascii=False))
