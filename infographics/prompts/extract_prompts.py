"""Reads 'Learn Pydantic AI in 250 Prompts.docx' and writes prompts.json (module + prompt text for #1-#250).

Run:  .venv\\Scripts\\python.exe infographics\\prompts\\extract_prompts.py
"""
import json
import re
import zipfile
from pathlib import Path
from xml.etree import ElementTree as ET

HERE = Path(__file__).parent
DOCX = HERE.parent.parent / "Learn Pydantic AI in 250 Prompts.docx"
W = "{http://schemas.openxmlformats.org/wordprocessingml/2006/main}"


def paragraphs():
    with zipfile.ZipFile(DOCX) as z:
        root = ET.fromstring(z.read("word/document.xml"))
    for p in root.iter(W + "p"):
        yield "".join(t.text or "" for t in p.iter(W + "t")).strip()


def main():
    modules, prompts, current = [], [], None
    for text in paragraphs():
        m = re.match(r"Module (\d+): (.+?) \((\d+)–(\d+)\)$", text)
        if m:
            current = {"n": int(m[1]), "name": m[2], "first": int(m[3]), "last": int(m[4])}
            modules.append(current)
            continue
        m = re.match(r"(\d{1,3})\.\s*(.+)$", text)
        if m and current and current["first"] <= int(m[1]) <= current["last"]:
            prompts.append({"n": int(m[1]), "module": current["n"], "text": m[2]})
    assert [p["n"] for p in prompts] == list(range(1, 251)), "expected prompts 1..250 in order"
    (HERE / "prompts.json").write_text(
        json.dumps({"modules": modules, "prompts": prompts}, indent=1, ensure_ascii=False), encoding="utf-8")
    print(f"{len(modules)} modules, {len(prompts)} prompts -> prompts.json")


if __name__ == "__main__":
    main()
