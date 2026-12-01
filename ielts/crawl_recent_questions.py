#!/usr/bin/env python3
"""Crawl IELTS writing questions dated 2024 onward from the dated practice list.

Source: https://liuxue.koolearn.com/ielts/write-1-0-0/
Output: recent_questions_raw.json (listing metadata + stems + Task 1 image urls).

The listing is a Next.js page whose __NEXT_DATA__ carries every date group at
once, so no pagination is involved. Detail pages are the same shape as the ones
handled by crawl_questions.py, plus a green subject badge in the rendered HTML.
"""
import html
import json
import re
import urllib.request
from concurrent.futures import ThreadPoolExecutor

BASE = "https://liuxue.koolearn.com"
LIST_URL = f"{BASE}/ielts/write-1-0-0/"
UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120 Safari/537.36"
SINCE = "2024/01"          # listing dates look like 2024/01/06
SUBJECT = re.compile(r'style_subject__[^" ]*"[^>]*>([^<]*)')


def get(url):
    req = urllib.request.Request(url, headers={"User-Agent": UA})
    with urllib.request.urlopen(req, timeout=60) as r:
        return r.read()


def next_data(src):
    m = re.search(r'<script id="__NEXT_DATA__"[^>]*>(.*?)</script>', src, re.S)
    return json.loads(m.group(1))


def clean_stem(h):
    """HTML stem -> plain text: <br>/<p> become paragraph breaks, entities decoded."""
    t = html.unescape(h or "")
    t = re.sub(r"(?i)<br\s*/?>", "\n", t)
    t = re.sub(r"(?i)</p>", "\n", t)
    t = re.sub(r"<[^>]+>", "", t)
    t = t.replace("\xa0", " ")
    t = re.sub(r"[ \t]+", " ", t)
    t = re.sub(r" *\n *", "\n", t)
    t = re.sub(r"\n{3,}", "\n\n", t)
    return t.strip()


def fetch_question(child):
    num_id = child["id"]
    src = get(f"{BASE}/ielts/write/{num_id}.html").decode("utf-8", "replace")
    inner = next_data(src)["props"]["pageProps"]["questionInfo"]["question"]
    qd = inner["question"]
    subj = SUBJECT.search(src)
    stem = clean_stem(qd.get("stem") or "")
    return {
        "id": inner["writeQuestionShowCode"],
        "num_id": num_id,
        "date": f"{inner['writeQuestionShowCode'][:4]}-{inner['writeQuestionShowCode'][4:6]}-{inner['writeQuestionShowCode'][6:8]}",
        "task_type": inner["writeQuestionType"],
        "category": inner["writeQuestionCategory"],
        "topic": subj.group(1).strip() if subj else None,
        "stem_html": qd.get("stem") or "",
        "stem": stem,
        "img_urls": qd.get("imgUrl") or [],
        "source_url": f"{BASE}/ielts/write/{num_id}.html",
    }


def main():
    children = [c for g in next_data(get(LIST_URL).decode("utf-8", "replace"))
                ["props"]["pageProps"]["practiceData"]["list"] if g["date"] >= SINCE
                for c in g["children"]]
    with ThreadPoolExecutor(max_workers=12) as ex:
        rows = list(ex.map(fetch_question, children))
    rows.sort(key=lambda r: (r["id"][:8], 0 if r["task_type"] == "Task 1" else 1, r["id"]))
    json.dump(rows, open("recent_questions_raw.json", "w", encoding="utf-8"),
              ensure_ascii=False, indent=1)
    task1 = [r for r in rows if r["task_type"] == "Task 1"]
    print(f"rows {len(rows)} | Task1 {len(task1)} | Task2 {len(rows) - len(task1)}")
    print("date range", rows[0]["date"], "->", rows[-1]["date"])
    print("images", sum(len(r["img_urls"]) for r in rows),
          "| Task1 without image:", [r["id"] for r in task1 if not r["img_urls"]])
    print("Task2 without topic:", [r["id"] for r in rows if r["task_type"] == "Task 2" and not r["topic"]])
    print("boilerplate left in stems:", sum(1 for r in rows if re.search(r"(?i)write at least \d+ words", r["stem"])))


if __name__ == "__main__":
    main()
