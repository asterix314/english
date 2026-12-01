#!/usr/bin/env python3
"""Add Band-8+ candidate essays to the Task 1 chapters.

Source essays: raw_essay/o10k_8plus.json (Task 1 only)
Questions:     raw_essay/question.toml (2024+ dated entries)
Targets:       华华雅思/chapters/{表格,柱状图,曲线图,饼状图,混合图,地图,流程图}.typ

Only prompts whose question also exists in question.toml are used, so every new
Task 1 example is a question that appeared in an exam since 2024.

The script also drops the "Write at least 150 words." line from the existing
prompts.  It is idempotent: entries whose label is already present are skipped.
"""
import json
import os
import re
import sys

import tomllib

CHAPTERS = {
    "表格": "表格.typ",
    "柱状图": "柱状图.typ",
    "曲线图": "曲线图.typ",
    "饼状图": "饼状图.typ",
    "混合图": "混合图.typ",
    "地图": "地图.typ",
    "流程图": "流程图.typ",
}

# prompt id -> (chapter key, essay ids).  Ordered by prompt date.
ADDITIONS = [
    ("20241116_t1", "曲线图", [2068]),
    ("20250111_t1", "地图", [2104]),
    ("20250315_t1", "流程图", [1803, 1864]),
    ("20250726_t1", "曲线图", [1817]),
    ("20251213_t1", "曲线图", [2087]),
    ("20260930_t1_03", "饼状图", [2097, 2098, 2099, 2100]),
]

# Paragraph starts for the hard-wrapped rows (0-based line indices), reviewed by
# hand; every other row is either one line per paragraph or fits the heuristic.
PARA_STARTS = {2068: [0, 2, 5, 8], 2087: [0, 2, 5, 8], 1817: [0, 3, 6]}

# Strict misspellings / extraction and encoding artifacts only — no grammar.
TYPO_FIXES = [
    ("employeesâ€™", "employees’"),
    ("N ot", "Not"),
    ("en-suit", "en-suite"),
    ("proporation", "proportion"),
    ("increasement", "increase"),
    ("rised", "rose"),
    ("seperately", "separately"),
    ("noticiable", "noticeable"),
    ("droped", "dropped"),
]

ROOT = os.path.dirname(os.path.abspath(__file__))
CH_DIR = os.path.join(ROOT, "华华雅思", "chapters")
WORD_LIMIT = re.compile(r"\n\n[ \t]*Write at least \d+ words\.[ \t]*\]")
SPECIAL = set("#$*_@[]<>~`\\")


def load():
    rows = [json.loads(l) for l in open(os.path.join(ROOT, "raw_essay", "o10k_8plus.json"),
                                       encoding="utf-8") if l.strip()]
    essays = {r["ID"]: r for r in rows if str(r["Task_Type"]) == "1"}
    prompts = {p["id"]: p for p in tomllib.load(open(os.path.join(ROOT, "raw_essay", "question.toml"),
                                                     "rb"))["prompt"]}
    return essays, prompts


def fix_typos(text):
    for old, new in TYPO_FIXES:
        text = text.replace(old, new)
    return text


def paragraphs(essay_id, text):
    text = fix_typos(text).replace("\r\n", "\n").replace("\r", "\n")
    lines = [l.strip() for l in text.split("\n") if l.strip()]
    if not lines:
        return []
    widest = max(len(l) for l in lines)
    if widest > 150:
        raw = lines
    elif essay_id in PARA_STARTS:
        starts = PARA_STARTS[essay_id] + [len(lines)]
        raw = [" ".join(lines[a:b]) for a, b in zip(starts, starts[1:])]
    else:
        raw, cur = [], [lines[0]]
        for i in range(len(lines) - 1):
            line, nxt = lines[i], lines[i + 1]
            brk = (len(line) < 0.88 * widest
                   and re.search(r'[.!?]["”’)]?$', line)
                   and (nxt[:1].isupper() or nxt[:1].isdigit() or nxt[:1] in '"“\''))
            if brk:
                raw.append(" ".join(cur))
                cur = [nxt]
            else:
                cur.append(nxt)
        raw.append(" ".join(cur))
    out = []
    for p in raw:
        p = re.sub(r"[ \t]{2,}", " ", p).strip()
        if p:
            out.append(p)
    return out


def prompt_text(prompt, title):
    body = prompt["text"].strip()
    head, *rest = body.split("\n\n")
    assert "below " in head, (prompt["id"], head[:80])
    head = head.replace("below ", f"below（@{title}）", 1)
    return [head] + rest


def entry_block(prompt, essays):
    title = prompt["title_zh"]
    src = f'{prompt["id"][:4]}-{prompt["id"][4:6]}'
    head = [f"=== {title}", "",
            f'#prompt(src: "{src}", cat: "{prompt["category"]}")[']
    parts = prompt_text(prompt, title)
    for i, p in enumerate(parts):
        head.append("  " + p)
        if i != len(parts) - 1:
            head.append("")
    head[-1] += "]"
    head += ["",
             "#figure(",
             f'  image("/res/{title}.png", width: 70%),',
             "  supplement: [图],",
             f"  caption: [{title}])<{title}>"]
    for essay_id in essays:
        ps = paragraphs(essay_id, essays[essay_id]["Essay"])
        head += ["", '#resp(src: "某考生")[']
        head += [ps[0]]
        for p in ps[1:]:
            head += ["", p]
        head[-1] += "]"
    return "\n".join(head)


def strip_word_limit():
    changed = 0
    for name in CHAPTERS.values():
        path = os.path.join(CH_DIR, name)
        src = open(path, encoding="utf-8").read()
        out, n = WORD_LIMIT.subn("]", src)
        if n:
            open(path, "w", encoding="utf-8").write(out)
            changed += n
    return changed


def main():
    essays, prompts = load()

    # guard: no typst markup characters inside the prose
    for _pid, _ch, ids in ADDITIONS:
        for i in ids:
            bad = SPECIAL & set(essays[i]["Essay"])
            if bad:
                sys.exit(f"essay {i} contains typst special characters: {sorted(bad)}")

    print("word-limit lines removed:", strip_word_limit())

    added = 0
    for pid, chapter, ids in ADDITIONS:
        prompt = prompts[pid]
        title = prompt["title_zh"]
        assert os.path.exists(os.path.join(ROOT, "res", f"{title}.png")), title
        path = os.path.join(CH_DIR, CHAPTERS[chapter])
        src = open(path, encoding="utf-8").read()
        if f"<{title}>" in src:
            print(f"skip {pid} (already present)")
            continue
        block = entry_block(prompt, {i: essays[i] for i in ids})
        open(path, "w", encoding="utf-8").write(src.rstrip() + "\n\n" + block + "\n")
        added += 1
        print(f"added {pid} ({title}) -> {CHAPTERS[chapter]}: {len(ids)} essay(s)")
    print("entries added:", added)


if __name__ == "__main__":
    main()
