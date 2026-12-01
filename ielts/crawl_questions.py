#!/usr/bin/env python3
"""Crawl C11-C21 IELTS writing question pages: stems + Task 1 images."""
import json
import re
import urllib.request
from concurrent.futures import ThreadPoolExecutor

UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120 Safari/537.36"


def get(url):
    req = urllib.request.Request(url, headers={"User-Agent": UA})
    with urllib.request.urlopen(req, timeout=40) as r:
        return r.read()


def next_data(html):
    m = re.search(r'<script id="__NEXT_DATA__"[^>]*>(.*?)</script>', html, re.S)
    return json.loads(m.group(1))


def fetch_question(q):
    qid = q["id"]
    html = get(f"https://liuxue.koolearn.com/ielts/write/{qid}.html").decode("utf-8", "replace")
    info = next_data(html)["props"]["pageProps"]["questionInfo"]
    inner = info["question"]
    qd = inner["question"]
    return {
        "id": qid,
        "code": inner["serialNumber"],           # ielts--c16_xz_t3_t1
        "name": inner["questionName"],           # C16-T3-T1
        "task_type": inner["writeQuestionType"],  # Task 1 / Task 2
        "category": inner["writeQuestionCategory"],
        "stem_html": qd.get("stem") or "",
        "img_urls": qd.get("imgUrl") or [],
        "free": inner.get("freeQuestion", False),
    }


def main():
    idx = json.load(open("questions_index.json"))
    with ThreadPoolExecutor(max_workers=8) as ex:
        rows = list(ex.map(fetch_question, idx))
    rows.sort(key=lambda r: r["code"])
    json.dump(rows, open("questions_raw.json", "w"), ensure_ascii=False, indent=1)
    print("fetched", len(rows))
    print("with images:", sum(1 for r in rows if r["img_urls"]))
    multi = [r["name"] for r in rows if len(r["img_urls"]) > 1]
    print("multi-image:", multi)
    noimg = [r["name"] for r in rows if r["task_type"] == "Task 1" and not r["img_urls"]]
    print("Task1 without image:", noimg)


if __name__ == "__main__":
    main()
