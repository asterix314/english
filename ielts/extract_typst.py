#!/usr/bin/env python3
"""Extract essays + metadata from the hand-written Typst practice files (cam*.typ).

Typst markup handled:
  #作文(date:.., words:.., timing:..)[essay]   -> essay body + metadata
  #评价(ta:.., cc:..)[...]                     -> bands, discarded
  #范文[...]                                    -> model answer, discarded
  #praise[x][comment] #typo[x][fix] #issue[x][c] #增[x]  -> keep x, discard comment
  #wideblock[...]                               -> transparent wrapper
  #figure/#grid/#image/#import/#colbreak/#show  -> discarded
"""
import json
import re
from pathlib import Path

# Per-file paragraph ranges for files that are plain prose (no #作文 wrapper).
# Indices refer to blank-line separated paragraphs; prompt paragraphs are excluded.
PLAIN_RANGES = {
    "cam17-3-1.typ": None,   # whole file is the essay
    "cam17-3-2.typ": None,
    "cam17-4-1.typ": None,
    "cam17-4-2.typ": None,
    "cam19-1-1.typ": (2, 6),  # 0-1 = prompt + instruction; model answer cut at 范文
    "cam19-1-2.typ": (2, 6),  # 0-1 = prompt, 6-7 = stray draft on another topic
    "cam19-2-1.typ": (2, 6),  # 0-1 = prompt
    "cam19-2-2.typ": (1, 5),  # 0 = prompt
    "cam19-4-2.typ": (2, 6),  # 0-1 = prompt
}

KEEP_INLINE = {"praise", "typo", "issue", "增"}
DROP = {"figure", "grid", "image", "colbreak", "import", "show", "评价", "范文"}


def read_ident(s, i):
    m = re.match(r"[A-Za-z\u4e00-\u9fff]+", s[i:])
    return (m.group(0), i + len(m.group(0))) if m else ("", i)


def read_group(s, i, open_ch, close_ch):
    """Read a balanced (...) or [...] group starting at/after i."""
    n = len(s)
    while i < n and s[i] in " \t\n":
        i += 1
    if i >= n or s[i] != open_ch:
        return None, i
    depth = 0
    start = i + 1
    j = i
    while j < n:
        c = s[j]
        if c == "\\":
            j += 2
            continue
        if c == open_ch:
            depth += 1
        elif c == close_ch:
            depth -= 1
            if depth == 0:
                return s[start:j], j + 1
        j += 1
    return None, n


def parse(s, i=0, stop=None, acc=None):
    """Walk typst source, returning (text, index, essays, evals)."""
    out = acc if acc is not None else []
    text = []
    n = len(s)
    while i < n:
        c = s[i]
        if stop and c == stop:
            return "".join(text), i, out
        if c == "#":
            name, j = read_ident(s, i + 1)
            if name:
                args, j2 = read_group(s, j, "(", ")")
                content, j3 = read_group(s, j2, "[", "]")
                if name == "作文" and content is not None:
                    body, _, _ = parse(content, 0, None, out)
                    meta = parse_args(args or "")
                    out.append({"meta": meta, "text": body, "src": None})
                    i = j3
                    continue
                if name == "评价":
                    ev = parse_args(args or "")
                    if ev:
                        out.append({"meta": {"bands": ev}, "text": "", "src": None})
                    i = j3
                    continue
                if name in ("范文",) or name in DROP:
                    i = j3 if content is not None else j2
                    continue
                if name in KEEP_INLINE:
                    inner = content if content is not None else ""
                    body, _, _ = parse(inner, 0, None, out)
                    text.append(body)
                    # #praise[x][comment] / #praise[][comment]: drop the trailing comment
                    _cmt, j4 = read_group(s, j3, "[", "]")
                    i = j4 if _cmt is not None else j3
                    continue
                if name == "wideblock":
                    inner = content if content is not None else ""
                    body, _, _ = parse(inner, 0, None, out)
                    text.append(body)
                    i = j3
                    continue
                # unknown function: drop its args/content
                i = j3 if content is not None else j2
                continue
            text.append(c)
            i += 1
            continue
        text.append(c)
        i += 1
    return "".join(text), i, out


def parse_args(args):
    """Parse 'date: "2025-12-20", words: 200, ta: 7, ai: 深度求索' into a dict."""
    out = {}
    for part in re.split(r",(?![^\[]*\])", args):
        if ":" not in part:
            continue
        k, v = part.split(":", 1)
        k, v = k.strip(), v.strip()
        if not re.fullmatch(r"[a-z_]+", k):
            continue
        if v.startswith('"') and v.endswith('"'):
            v = v[1:-1]
        elif re.fullmatch(r"-?\d+(\.\d+)?", v):
            v = float(v) if "." in v else int(v)
        out[k] = v
    return out


def tidy(text):
    t = text.replace("\r", "")
    t = re.sub(r"[ \t]+\n", "\n", t)
    t = re.sub(r"\n{3,}", "\n\n", t)
    t = re.sub(r"[ \t]{2,}", " ", t)
    t = re.sub(r"\s+([,.;:!?])", r"\1", t)
    return t.strip()


def paragraphs(text):
    return [p.strip() for p in re.split(r"\n\s*\n", text) if p.strip()]


def analyse(path):
    raw = Path(path).read_text(encoding="utf-8")
    raw = "\n".join(l for l in raw.splitlines() if not l.lstrip().startswith("//"))
    body, _, events = parse(raw)
    essays = [e for e in events if e["text"].strip()]
    evals = [e["meta"]["bands"] for e in events if "bands" in e["meta"]]

    result = []
    if essays:
        for idx, e in enumerate(essays):
            result.append({
                "text": tidy(e["text"]),
                "meta": e["meta"],
                "bands": evals[idx] if idx < len(evals) else None,
            })
    else:
        # plain files may append a model answer after a bare "范文" heading
        body = re.split(r"\n\s*范文\s*\n", body)[0]
        rng = PLAIN_RANGES.get(Path(path).name)
        paras = paragraphs(tidy(body))
        if rng:
            paras = paras[rng[0]:rng[1]]
        result.append({"text": "\n\n".join(paras), "meta": {}, "bands": None})
    return result


def main():
    m = re.compile(r"cam(\d+)-(\d+)(?:-(\d+))?\.typ")
    out = []
    for f in sorted(Path(".").glob("cam*.typ")):
        mm = m.fullmatch(f.name)
        if not mm:
            continue
        book, test = int(mm.group(1)), int(mm.group(2))
        task_no = int(mm.group(3)) if mm.group(3) else None
        items = analyse(f.name)
        for k, it in enumerate(items):
            if task_no:            # filename names the task, e.g. cam17-3-2
                task = task_no
            else:                  # cam18-1.typ holds both tasks of one test
                task = 1 if k == 0 else 2
            out.append({
                "id": f"C{book}-{test}-{task}",
                "book": book, "test": test, "task": task,
                "source_file": f.name,
                **it,
            })
    out.sort(key=lambda x: (x["book"], x["test"], x["task"]))
    json.dump(out, open("typst_essays.json", "w"), ensure_ascii=False, indent=1)
    for o in out:
        print(f'{o["id"]:8} {o["source_file"]:16} words={len(o["text"].split()):4} '
              f'meta={ {k: v for k, v in o["meta"].items() if k != "bands"} } bands={o["bands"]}')


if __name__ == "__main__":
    main()
