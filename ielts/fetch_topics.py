#!/usr/bin/env python3
"""Fetch the category/subject badges shown on each question page."""
import json
import re
import urllib.request
from concurrent.futures import ThreadPoolExecutor

UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120 Safari/537.36"
CAT = re.compile(r'class="[^"]*style_category__[^"]*">([^<]+)</b>')
SUBJ = re.compile(r'class="[^"]*style_subject__[^"]*">([^<]+)</b>')


def fetch(row):
    req = urllib.request.Request(f"https://liuxue.koolearn.com/ielts/write/{row['id']}.html",
                                 headers={"User-Agent": UA})
    html = urllib.request.urlopen(req, timeout=40).read().decode("utf-8", "replace")
    c = CAT.search(html)
    s = SUBJ.search(html)
    return row["name"], row["id"], (c.group(1).strip() if c else None), (s.group(1).strip() if s else None)


def main():
    rows = json.load(open("questions_raw.json"))
    with ThreadPoolExecutor(max_workers=8) as ex:
        res = list(ex.map(fetch, rows))
    out = {}
    for name, qid, cat, subj in res:
        out[name] = {"id": qid, "category": cat, "topic": subj}
    json.dump(out, open("topics.json", "w"), ensure_ascii=False, indent=1)
    t2 = {k: v for k, v in out.items() if k.endswith("-T2")}
    print("fetched", len(out), "| task2", len(t2))
    print("task2 missing topic:", [k for k, v in t2.items() if not v["topic"]])
    print("C12-T1-T2 ->", out["C12-T1-T2"])
    from collections import Counter
    print("topics:", Counter(v["topic"] for v in t2.values()))
    print("task1 topics sample:", [(k, v["topic"]) for k, v in list(out.items()) if k.endswith("-T1")][:5])


if __name__ == "__main__":
    main()
