#!/usr/bin/env python3
"""Append the 2024+ IELTS prompts to raw_essay/question.toml.

Inputs
  recent_questions_raw.json  crawled stems + image urls (crawl_recent_questions.py)
  recent_titles.json         id -> Chinese title (the 2024+ set only)
  DROPPED                    duplicate ids collapsed into the newest occurrence
  res/                       Task 1 diagrams (written here, transparent PNG)
Output
  res/<title_zh>.png          Task 1 diagrams, named after each prompt's Chinese title
  raw_essay/question.toml    Cambridge prompts kept, recent ones appended, and the
                             missing title_zh added to the Cambridge Task 1 prompts.

Image pipeline: the site's diagrams are charts on a white (sometimes grey-framed)
background. The background is the border-run connected region that matches the
dominant border colour; it is cut to alpha 0 with a soft edge, the diagram is
cropped and downscaled, and saved as RGBA PNG.
"""
import json
import os
import re
import sys
import tomllib
import urllib.request
from concurrent.futures import ThreadPoolExecutor

import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.abspath(__file__))
TOML = os.path.join(ROOT, "raw_essay", "question.toml")
RAW = os.path.join(ROOT, "recent_questions_raw.json")
TITLES = os.path.join(ROOT, "recent_titles.json")
RES = os.path.join(ROOT, "res")
SOURCE = "https://liuxue.koolearn.com/ielts/write-1-0-0/"
RETRIEVED = "2026-11-13"
UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120 Safari/537.36"

CATEGORY_OK = {"同意与否", "双边讨论", "报告", "利弊比较", "柱状图", "表格",
               "曲线图", "地图", "饼状图", "混合图", "流程图"}
TOPIC_OK = {"社会生活", "教育", "传统与文化", "环境", "科技", "媒体", "政府",
            "城市化与全球化", "抽象"}

# Questions repeated in later exams, collapsed to the newest occurrence.
# 20251220_t1 duplicates Cambridge C16-4-1 (""keep the Cambridge one"" was requested).
DROPPED = {"20251220_t1", "20251227_t1", "20240316_t1", "20240622_t1", "20240706_t1"}

# Chinese titles for the Cambridge Task 1 prompts that had none.
CAMBRIDGE_T1_TITLES = {
    "C11-1-1": "六地区水资源用途占比",
    "C11-2-1": "英国大学生外语能力占比",
    "C11-3-1": "四国人均碳排放变化",
    "C11-4-1": "博物馆翻新前后参观情况",
    "C12-1-1": "澳洲人各年龄运动比例",
    "C12-2-1": "小镇中心改造规划",
    "C12-3-1": "美国人快餐消费频率",
    "C12-4-1": "地热发电流程",
    "C13-1-1": "医院道路通达变化",
    "C13-2-1": "英格兰住房产权变化",
    "C13-3-1": "十国电力生产与消费",
    "C13-4-1": "大学体育中心改建前后",
    "C14-1-1": "三餐与零食营养摄入占比",
    "C14-2-1": "某国出口额与类别变化",
    "C14-3-1": "水电站发电流程",
    "C14-4-1": "公园今昔布局变化",
    "C15-1-1": "五城市咖啡茶消费习惯",
    "C15-2-1": "加勒比岛屿游客数量变化",
    "C15-3-1": "方便面生产流程",
    "C15-4-1": "人类学毕业生去向与薪资",
    "C16-1-1": "家电普及与家务时间",
    "C16-2-1": "甘蔗制糖流程",
    "C16-3-1": "机场改扩建布局",
    "C16-4-1": "塑料瓶回收流程",
    "C17-1-1": "工业区改造规划",
    "C17-2-1": "警局预算来源与分配",
    "C17-3-1": "家庭每周支出构成",
    "C17-4-1": "商店开张与倒闭数量",
    "C18-1-1": "亚洲四国城市化率预测",
    "C18-2-1": "美国家庭收入分布",
    "C18-3-1": "图书馆平面今昔对比",
    "C18-4-1": "三种金属月度价格变化",
    "C19-1-1": "活动中心各项目参与人数",
    "C19-2-1": "港口今昔布局变化",
    "C19-3-1": "乙醇燃料生产流程",
    "C19-4-1": "舞蹈课地点与类型分布",
    "C20-1-1": "纽约人口与城区变化",
    "C20-2-1": "农场今昔布局变化",
    "C20-3-1": "小镇图书馆使用情况",
    "C20-4-1": "竹纤维制布流程",
    "C21-1-1": "美国四行业就业人数",
    "C21-2-1": "学院咖啡馆改造前后",
    "C21-3-1": "雨影沙漠形成过程",
    "C21-4-1": "大学图书馆用户调查",
}


# ---------------------------------------------------------------- images
MAX_W = 1600          # widest output image, px
A_MIN = 0.04          # alpha below this is background noise, forced to 0
PAD = 8               # crop padding, px


def flatten(im):
    """Drop existing transparency by compositing over white."""
    if im.mode in ("RGBA", "LA", "P", "PA"):
        im = im.convert("RGBA")
        bg = Image.new("RGBA", im.size, (255, 255, 255, 255))
        return Image.alpha_composite(bg, im).convert("RGB")
    return im.convert("RGB")


def remove_background(im):
    """Colour-to-alpha against white: background disappears, appearance on a
    white page stays identical (the RGB is un-premultiplied, not lightened)."""
    im = flatten(im)
    if im.width > MAX_W:
        im = im.resize((MAX_W, max(1, round(im.height * MAX_W / im.width))), Image.LANCZOS)
    rgb = np.asarray(im).astype(np.float32)
    h, w, _ = rgb.shape
    alpha = np.clip((255.0 - rgb.min(axis=2)) / 255.0, 0.0, 1.0)
    alpha[alpha < A_MIN] = 0.0
    a = alpha[..., None]
    fg = np.where(a > 0, (rgb - (1.0 - a) * 255.0) / np.maximum(a, 1e-6), 255.0)
    out = Image.fromarray(np.dstack([np.clip(fg, 0, 255).astype(np.uint8),
                                     (alpha * 255).astype(np.uint8)]), "RGBA")
    keep = out.getchannel("A").point(lambda v: 255 if v > 24 else 0).getbbox()
    if keep:
        l, t, r, b = keep
        out = out.crop((max(0, l - PAD), max(0, t - PAD), min(w, r + PAD), min(h, b + PAD)))
    return out


def fetch(url):
    req = urllib.request.Request(url, headers={"User-Agent": UA})
    with urllib.request.urlopen(req, timeout=90) as r:
        return r.read()


def save_image(url, path, force):
    if os.path.exists(path) and os.path.getsize(path) > 0 and not force:
        return "kept"
    import io
    im = Image.open(io.BytesIO(fetch(url)))
    remove_background(im).save(path, "PNG", optimize=True)
    return "wrote"


# ---------------------------------------------------------------- toml
def toml_str(s):
    """Readable TOML string: literal multiline when safe, else escaped basic."""
    safe = ("'''" not in s and not s.endswith("'") and "\r" not in s
            and not any(ord(c) < 32 and c != "\n" for c in s))
    if safe:
        return "'''\n" + s + "\n'''"
    esc = s.replace("\\", "\\\\").replace('"', '\\"').replace("\r", "").replace("\t", "\\t")
    return '"""\n' + esc + '\n"""'


def norm_category(c):
    return re.sub(r"[题类]$", "", c) or c


def norm_topic(t):
    return (re.sub(r"类$", "", t) or t) if t else None


def header_text(total, cam, rec):
    return f"""# IELTS Academic Writing prompts
# Group 1: Cambridge IELTS 11-21, from the practice bank under /ielts/write/
# Group 2: exam questions dated 2024-01-06 onward, from the dated list /ielts/write-1-0-0/
# Both scraped from liuxue.koolearn.com; Task 1 diagrams live in res/

[dataset]
source = "https://liuxue.koolearn.com/ielts/write/"
recent_source = "{SOURCE}"
note = "Group 2 is keyed by the site's date/task code (e.g. 20260328_t2). Questions repeated in later exams were collapsed to the newest occurrence; the Cambridge plastic-bottle process diagram was kept."
topic = "Task 2 subject area, from the badge on each question page"
retrieved = "2026-11-04"
recent_retrieved = "{RETRIEVED}"
book_range = [11, 21]
recent_range = ["2024-01-06", "2026-10-30"]
question_count = {total}
cambridge_count = {cam}
recent_count = {rec}
image_naming = "res/<title_zh>.png, plus _1/_2 for the one two-chart question"
image_dir = "res"
"""


def clean_text(stem):
    t = stem.strip().replace("\u00a0", " ")
    t = re.sub(r"(?i)\s*Write at least \d+ words\.\s*$", "", t)
    t = re.sub(r"[ \t]+$", "", t, flags=re.M)
    return t.strip()


def prompt_block(row, title, images):
    lines = ["[[prompt]]",
             f'id = "{row["id"]}"',
             f'title_zh = "{title}"',
             f'task_type = "{row["task_type"]}"',
             f'category = "{norm_category(row["category"])}"']
    topic = norm_topic(row["topic"])
    if row["task_type"] == "Task 2":
        assert topic in TOPIC_OK, (row["id"], topic)
        lines.append(f'topic = "{topic}"')
    lines += [f'min_words = {150 if row["task_type"] == "Task 1" else 250}',
              "images = [" + ", ".join(f'"{i}"' for i in images) + "]",
              f'source_url = "{row["source_url"]}"',
              "text = " + toml_str(clean_text(row["stem"]))]
    return "\n".join(lines)


def main():
    force = "--force" in sys.argv
    rows = [r for r in json.load(open(RAW, encoding="utf-8")) if r["id"] not in DROPPED]
    titles = json.load(open(TITLES, encoding="utf-8"))
    assert set(titles) == {r["id"] for r in rows}, "titles/rows mismatch"

    os.makedirs(RES, exist_ok=True)
    jobs = []
    for row in rows:
        names = []
        title = titles[row["id"]]
        for n, url in enumerate(row["img_urls"], 1):
            name = f"{title}.png" if len(row["img_urls"]) == 1 else f"{title}_{n}.png"
            names.append(f"res/{name}")
            jobs.append((url, os.path.join(RES, name)))
        row["images"] = names
    with ThreadPoolExecutor(max_workers=8) as ex:
        status = list(ex.map(lambda j: save_image(j[0], j[1], force), jobs))
    print(f"images: {status.count('wrote')} written, {status.count('kept')} kept")

    blocks = [prompt_block(r, titles[r["id"]], r["images"]) for r in rows]

    orig = open(TOML, encoding="utf-8").read()
    if not os.path.exists(TOML + ".bak"):
        open(TOML + ".bak", "w", encoding="utf-8").write(orig)

    existing = tomllib.load(open(TOML, "rb"))["prompt"]
    existing_ids = {p["id"] for p in existing}
    new_blocks = [b for b, r in zip(blocks, rows) if r["id"] not in existing_ids]
    cam = sum(1 for p in existing if p["id"].startswith("C"))
    total = len(existing) + len(new_blocks)
    header = header_text(total, cam, total - cam)

    lines = orig.splitlines()
    first_prompt = next(i for i, l in enumerate(lines) if l.strip() == "[[prompt]]")
    lines = header.splitlines() + [""] + lines[first_prompt:]

    # add title_zh to the Cambridge Task 1 prompts
    out, i, inserted = [], 0, 0
    while i < len(lines):
        line = lines[i]
        out.append(line)
        m = re.match(r'^id = "(.+)"$', line)
        if m and m.group(1) in CAMBRIDGE_T1_TITLES:
            nxt = lines[i + 1].strip() if i + 1 < len(lines) else ""
            if not nxt.startswith("title_zh"):
                out.append(f'title_zh = "{CAMBRIDGE_T1_TITLES[m.group(1)]}"')
                inserted += 1
        i += 1
    print(f"Cambridge Task 1 titles inserted: {inserted}")

    body = "\n".join(out).rstrip()
    text = body + ("\n\n" + "\n\n".join(new_blocks) if new_blocks else "") + "\n"
    open(TOML, "w", encoding="utf-8").write(text)
    print(f"appended {len(new_blocks)} prompts; file now {len(text)} bytes")


if __name__ == "__main__":
    main()
