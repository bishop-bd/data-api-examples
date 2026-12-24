#!/usr/bin/env python3
"""USAspending Federal Contracts API - Python 3 example (zero dependencies, urllib.request).

RapidAPI: https://rapidapi.com/romandevapi/api/usaspending-federal-contracts-api1
Run: RAPIDAPI_KEY=your_key python3 example.py
"""
import json
import os
import sys
import urllib.error
import urllib.request

HOST = "usaspending-federal-contracts-api1.p.rapidapi.com"
PATH = "/v1/usaspending/awards?keyword=cybersecurity&startDate=2026-11-24&endDate=2026-12-24&limit=2"


def main() -> int:
    api_key = os.environ.get("RAPIDAPI_KEY")
    if not api_key:
        print("Set RAPIDAPI_KEY to your RapidAPI key, e.g. RAPIDAPI_KEY=your_key python3 example.py", file=sys.stderr)
        return 1

    request = urllib.request.Request(
        "https://" + HOST + PATH,
        headers={
            "x-rapidapi-host": HOST,
            "x-rapidapi-key": api_key,
            "accept": "application/json",
        },
    )
    try:
        with urllib.request.urlopen(request, timeout=60) as response:
            data = json.load(response)
    except urllib.error.HTTPError as err:
        print(f"Request failed: HTTP {err.code} {err.reason}", file=sys.stderr)
        print(err.read().decode("utf-8", "replace"), file=sys.stderr)
        return 1

    print(json.dumps(data, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
