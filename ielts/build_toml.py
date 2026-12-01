#!/usr/bin/env python3
"""Build essay_prompt.toml and my_essays.toml from the crawled data."""
import json
import re
import html
from datetime import datetime, timedelta, timezone

TZ = timezone(timedelta(hours=8))
SRC = "https://liuxue.koolearn.com/ielts/write/"


def clean_stem(h):
    t = html.unescape(h)
    t = re.sub(r"(?i)<br\s*/?>", "\n", t)
    t = re.sub(r"</p>", "\n\n", t)
    t = re.sub(r"<[^>]+>", "", t)
    t = t.replace("\xa0", " ")
    t = re.sub(r"[ \t]+", " ", t)
    t = re.sub(r" *\n *", "\n", t)
    t = re.sub(r"\n{3,}", "\n\n", t)
    return t.strip()


def toml_str(s, indent=""):
    """Readable TOML string: literal multiline when safe, else escaped basic."""
    safe = (
        "'''" not in s
        and not s.endswith("'")
        and "\r" not in s
        and not any(ord(c) < 32 and c != "\n" for c in s)
    )
    if safe:
        return "'''\n" + s + "\n'''"
    esc = (
        s.replace("\\", "\\\\")
        .replace('"', '\\"')
        .replace("\r", "")
        .replace("\t", "\\t")
    )
    return '"""\n' + esc + '\n"""'



def split_paras(text):
    return [x.strip() for x in re.split(r"\n\s*\n", text) if x.strip()]


def is_outline_para(p):
    """Telegraphic planning block, e.g. '1. partial agree / 2. soft drink, cakes...'."""
    head = p.splitlines()[0].strip()
    if re.match(r"(?i)^(plan|outline)\b", head):
        return True
    if re.match(r"^\d+\s*[.)]\s*\S", head):          # numbered list item
        numbered = len(re.findall(r"(?m)^\s*\d+\s*[.)]\s*", p))
        if numbered >= 2:                                # a multi-step outline
            return True
        without_markers = re.sub(r"(?m)^\s*\d+\s*[.)]\s*", "", p)
        return len(p) < 500 and without_markers.count(".") <= 2
    if re.match(r"^[a-z]{2,12}\s*[:\uff1a]\s*\S", head):   # adv: / dis: / why:
        return True
    return False


def strip_draft_outline(text):
    """Drop leading brainstorm paragraphs; returns (text, removed_count)."""
    paras = split_paras(text)
    removed = 0
    while len(paras) > 2 and is_outline_para(paras[0]):
        paras.pop(0)
        removed += 1
    return "\n\n".join(paras), removed


def key_of(name):  # 'C16-T3-T1' -> 'C16-3-1'
    m = re.match(r"C(\d+)-T(\d+)-T(\d+)", name)
    return f"C{m.group(1)}-{m.group(2)}-{m.group(3)}", int(m.group(1)), int(m.group(2)), int(m.group(3))


def main():
    rows = json.load(open("questions_raw.json"))
    notes = json.load(open("notes_raw.json"))

    essays = {}
    for n in sorted(notes, key=lambda x: x["createTime"]):
        code = n["questionCode"]            # ielts--c16_xz_t3_t1
        book, _xz, test, task = code.split("--")[1][1:].split("_")
        eid = f"C{book}-{test[1:]}-{task[1:]}"
        essays.setdefault(eid, []).append(n)

    prompts = []
    for r in rows:
        eid, book, test, task = key_of(r["name"])
        attempts = essays.get(eid, [])
        prompts.append({
            "id": eid, "book": book, "test": test, "task": task,
            "task_type": r["task_type"], "category": r["category"],
            "text": clean_stem(r["stem_html"]),
            "images": [f"res/{eid}{__import__('os').path.splitext(u.split('?')[0])[1] or '.png'}"
                       for u in r["img_urls"]],
            "source_url": f"{SRC}{r['id']}.html",
            "attempted": bool(attempts),
            "row": r,
        })
    prompts.sort(key=lambda p: (p["book"], p["test"], p["task"]))

    # subject-area badge, shown on the site only for Task 2 questions
    topics = json.load(open("topics.json"))
    for p in prompts:
        name = f"C{p['book']}-T{p['test']}-T{p['task']}"
        t = (topics.get(name) or {}).get("topic")
        if p["task"] == 2 and t:
            p["topic"] = t

    # ---------- essay_prompt.toml ----------
    out = []
    out.append("# IELTS Academic Writing prompts, Cambridge IELTS 11-21")
    out.append("# Scraped from the writing practice section of liuxue.koolearn.com")
    out.append("")
    out.append("[dataset]")
    out.append('source = "https://liuxue.koolearn.com/ielts/write/"')
    out.append('note = "Question stems as shown on the practice site; Task 1 diagrams in res/"')
    out.append('topic = "Task 2 subject area, from the badge on each question page"')
    out.append('retrieved = "2026-11-04"')
    out.append("book_range = [11, 21]")
    out.append(f"question_count = {len(prompts)}")
    out.append('image_dir = "res"')
    out.append("")
    for p in prompts:
        out.append("[[prompt]]")
        out.append(f'id = "{p["id"]}"')
        out.append(f"book = {p['book']}")
        out.append(f"test = {p['test']}")
        out.append(f"task = {p['task']}")
        out.append(f'task_type = "{p["task_type"]}"')
        out.append(f'category = "{p["category"]}"')
        if p.get("topic"):
            out.append(f'topic = "{p["topic"]}"')
        out.append(f"min_words = {150 if p['task'] == 1 else 250}")
        out.append(f'attempted = {"true" if p["attempted"] else "false"}')
        out.append("images = [" + ", ".join(f'"{i}"' for i in p["images"]) + "]")
        out.append(f'source_url = "{p["source_url"]}"')
        out.append("text = " + toml_str(p["text"]))
        out.append("")
    open("essay_prompt.toml", "w", encoding="utf-8").write("\n".join(out).rstrip() + "\n")

    # ---------- my_essays.toml ----------
    typst = json.load(open("typst_essays.json"))
    band_keys = ["tr", "ta", "cc", "lr", "gra"]
    entries = []
    stripped = []

    for p in prompts:
        for idx, n in enumerate(essays.get(p["id"], []), start=1):
            created = datetime.fromtimestamp(n["createTime"] / 1000, TZ)
            updated = datetime.fromtimestamp(n["updateTime"] / 1000, TZ)
            body = re.sub(r"[ \t]+$", "", n["content"].strip(), flags=re.M)
            body, _removed = strip_draft_outline(body)
            if _removed:
                stripped.append((p["id"], idx, _removed))
            entries.append({
                "id": p["id"], "attempt": idx, "book": p["book"],
                "test": p["test"], "task": p["task"],
                "task_type": p["task_type"], "source": "koolearn",
                "question_code": n["questionCode"], "answer_id": n["id"],
                "word_count": len(body.split()), "site_word_count": n["wordCount"],
                "duration_seconds": n["useTime"],
                "created": created.isoformat(), "updated": updated.isoformat(),
                "saved_at": updated.date().isoformat(), "text": body,
            })

    have = {e["id"] for e in entries}
    skipped = []
    for t in typst:
        if t["id"] in have:
            skipped.append((t["id"], t["source_file"]))   # koolearn wins
            continue
        m = t["meta"]
        bands = {k: t["bands"][k] for k in band_keys if k in (t["bands"] or {})}
        e = {
            "id": t["id"], "attempt": 1, "book": t["book"], "test": t["test"],
            "task": t["task"], "task_type": "Task 1" if t["task"] == 1 else "Task 2",
            "source": t["source_file"], "word_count": len(t["text"].split()),
            "text": t["text"],
        }
        if m.get("date"):
            e["created"] = m["date"]
        if m.get("words"):
            e["target_words"] = m["words"]
        if m.get("timing"):
            e["timing_minutes"] = m["timing"]
        if bands:
            e["bands"] = bands
        if m.get("ai"):
            e["reviewer"] = m["ai"]
        entries.append(e)

    entries.sort(key=lambda e: (e["book"], e["test"], e["task"], e["attempt"],
                                e["source"] != "koolearn"))

    out = []
    out.append("# My IELTS Academic Writing answers")
    out.append("# Two sources, sharing the same ids as essay_prompt.toml:")
    out.append('#   source = "koolearn"      -> draft saved on liuxue.koolearn.com')
    out.append('#   source = "cam20-4-1.typ" -> hand-written Typst file, markup stripped')
    out.append("# Where both sources have the same task, the koolearn draft is kept.")
    out.append("")
    out.append("[dataset]")
    out.append('site = "https://liuxue.koolearn.com/ielts/write/"')
    out.append('retrieved = "2026-11-04"')
    out.append(f"essay_count = {len(entries)}")
    out.append(f'typst_essay_count = {len(typst) - len(skipped)}')
    out.append(f'koolearn_essay_count = {sum(1 for e in entries if e["source"] == "koolearn")}')
    out.append('note = "C14-1-2 has two koolearn drafts (attempt 1/2). Typst dates are date-only; cam17/cam19 files record no date or score."')
    out.append('cleaned = "Leading brainstorm outlines removed from: ' +
               ", ".join(sorted({f"{i}" for i, _a, _n in stripped})) + '"')
    out.append("")
    for e in entries:
        out.append("[[essay]]")
        for key in ("id", "attempt", "book", "test", "task", "task_type", "source",
                    "question_code", "answer_id", "word_count", "site_word_count", "target_words",
                    "duration_seconds", "timing_minutes", "created", "updated",
                    "saved_at", "reviewer"):
            if key not in e:
                continue
            v = e[key]
            if isinstance(v, str):
                out.append(f'{key} = "{v}"')
            else:
                out.append(f"{key} = {v}")
        if e.get("bands"):
            inner = ", ".join(f"{k} = {e['bands'][k]}" for k in sorted(e["bands"]))
            out.append("bands = { " + inner + " }")
        out.append("text = " + toml_str(e["text"]))
        out.append("")
    open("my_essays.toml", "w", encoding="utf-8").write("\n".join(out).rstrip() + "\n")
    print("prompts", len(prompts), "essays", len(entries), "typst", len(typst) - len(skipped),
          "skipped(overlap)", skipped)
    print("outline paragraphs removed:", stripped)


if __name__ == "__main__":
    main()
