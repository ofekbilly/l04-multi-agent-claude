"""Heading keep-with-next check for sentinel.cls [F-077, CLS v0.11].

Moves a \\section followed directly by a \\subsection across a page foot, one filler line at
a time, and checks for every position that
  [1] the section and the subsection heading are on the same page [no stranded heading], and
  [2] the PDF bookmark [the same anchor as the TOC link] of each heading is on its page.
It does not depend on the report's layout, unlike the typography-test case, which an edit
above it can move away from the page foot.

Run from the report folder:  python -I tests/heading_keep_sweep.py
Needs lualatex and pypdf. Works in a temporary ASCII folder; writes nothing in report/.
Exit code 0 = all positions pass, 1 = a fault, 2 = tool failure.
"""
import io
import os
import shutil
import subprocess
import sys
import tempfile

try:
    from pypdf import PdfReader
except ImportError:
    print("heading_keep_sweep: pypdf is not installed")
    sys.exit(2)

B = chr(92)
HERE = os.path.dirname(os.path.abspath(__file__))
CLS = os.path.join(HERE, "..", "sentinel.cls")
LINE = "שורת מילוי לבדיקת מיקום הכותרת בתחתית העמוד."
POSITIONS = range(14, 34)  # filler lines after the chapter title; covers the page foot


def document(n):
    lines = [B + "documentclass{sentinel}", B + "begin{document}", B + "chapter{בדיקה}"]
    lines += [LINE + B + "par"] * n
    lines += [B + "section{סעיף " + B + "en{SECMARK}}",
              B + "subsection{תת־סעיף " + B + "en{SUBMARK}}",
              "טקסט אחרי תת־הסעיף. " * 12,
              B + "end{document}"]
    return "\n".join(lines)


def check(work, n):
    io.open(os.path.join(work, "s.tex"), "w", encoding="utf-8").write(document(n))
    for _ in range(2):
        subprocess.run(["lualatex", "-interaction=nonstopmode", "s.tex"], cwd=work,
                       stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    pdf = os.path.join(work, "s.pdf")
    if not os.path.exists(pdf):
        return None
    r = PdfReader(pdf)
    text = [p.extract_text() or "" for p in r.pages]
    page = lambda w: max((i + 1 for i, t in enumerate(text) if w in t), default=None)
    marks = {}

    def walk(outline):
        for item in outline:
            if isinstance(item, list):
                walk(item)
            else:
                marks[item.title] = r.get_destination_page_number(item) + 1
    walk(r.outline)
    sec, sub = page("SECMARK"), page("SUBMARK")
    asec = next((v for k, v in marks.items() if "SECMARK" in k), None)
    asub = next((v for k, v in marks.items() if "SUBMARK" in k), None)
    faults = []
    if sec != sub:
        faults.append("stranded section: heading p%s, subsection p%s" % (sec, sub))
    if (asec, asub) != (sec, sub):
        faults.append("anchor: bookmarks p%s/p%s, headings p%s/p%s" % (asec, asub, sec, sub))
    return faults


def main():
    work = tempfile.mkdtemp(prefix="sentinel-headings-")
    try:
        shutil.copy(CLS, os.path.join(work, "sentinel.cls"))
        bad = 0
        for n in POSITIONS:
            faults = check(work, n)
            if faults is None:
                print("heading_keep_sweep: compile failed at %d filler lines" % n)
                return 2
            if faults:
                bad += 1
                print("FAIL %2d lines: %s" % (n, "; ".join(faults)))
        print("heading_keep_sweep: %d positions, %d with faults" % (len(POSITIONS), bad))
        return 1 if bad else 0
    finally:
        shutil.rmtree(work, ignore_errors=True)


if __name__ == "__main__":
    sys.exit(main())
