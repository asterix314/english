#!/usr/bin/env python3
"""Signed client for liuxue.koolearn.com /chuguoapi endpoints.

Signature (from _app chunk, module 6809):
  base = "".join(f"{k}={v}&" for k in sorted(params) with null/array rules)
         + "key=" + SECRET + str(int(time.time()*1000))
  validation = md5(base).upper()
  header websiteCheckTime = same ms timestamp
"""
import hashlib
import json
import sys
import time
import urllib.parse
import urllib.request

SECRET = "DFGHJKDJAGHHJFFKBJKBFAFAFAFAFBJBJfbhabvfa"
BASE = "https://liuxue.koolearn.com"


def signed_params(params):
    ts = int(time.time() * 1000)
    parts = []
    for k in sorted(params):
        v = params[k]
        if v is None:
            continue
        parts.append(f"{k}={v}&")
    raw = "".join(parts) + "key=" + SECRET + str(ts)
    sig = hashlib.md5(raw.encode()).hexdigest().upper()
    return {**params, "validation": sig}, ts


def call(path, params, cookie):
    p, ts = signed_params(params)
    url = BASE + path + "?" + urllib.parse.urlencode(p)
    req = urllib.request.Request(url, headers={
        "Cookie": cookie,
        "websiteCheckTime": str(ts),
        "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) "
                      "AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120 Safari/537.36",
        "Referer": "https://liuxue.koolearn.com/ielts/write/4195.html?tab=my",
        "Accept": "application/json, text/plain, */*",
    })
    with urllib.request.urlopen(req, timeout=30) as r:
        return json.loads(r.read().decode())


if __name__ == "__main__":
    cookie = open(sys.argv[1]).read().strip()
    path = sys.argv[2]
    params = json.loads(sys.argv[3]) if len(sys.argv) > 3 else {}
    print(json.dumps(call(path, params, cookie), ensure_ascii=False, indent=1)[:6000])
