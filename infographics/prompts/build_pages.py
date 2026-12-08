"""Builds one infographic HTML page per prompt from prompts.json + content/mNN.json.

Run:  .venv\\Scripts\\python.exe infographics\\prompts\\build_pages.py [first [last]]
Pages go to infographics/prompts/html/promptNNN.html; render them with render_prompts.ps1.

Content schema (one object per prompt, in content/mNN.json as a JSON list):
  n          prompt number
  title      short title (<= 48 chars)
  hook       1-2 sentences; **bold** and `code` allowed
  kind       concept | exercise | project | review
  visual     {title, type, ...}   type = flow | compare | cards | table | steps
             flow:    steps: [{k, v, p}]            3-5 boxes, left to right
             compare: left/right: {h, items: []}, mode: good-bad | neutral
             cards:   items: [{icon?, tag?, h?, p}] 2-4 cards
             table:   head: [..], rows: [[..]]       <= 6 rows, <= 4 columns
             steps:   items: [{h, p}]                3-5 numbered steps
  code       optional Python (<= 16 lines; <= 62 chars wide when output is given)
  codeLabel  optional caption above the code
  output     optional console output (<= 9 lines, <= 46 chars wide)
  callout    optional {type: tip | warn | idea, title, text}
  takeaways  3-4 short strings
  tryit      one line
"""
import html
import json
import keyword
import re
import sys
from pathlib import Path

HERE = Path(__file__).parent
OUT = HERE / "html"
KIND = {"concept": "Concept", "exercise": "Exercise", "project": "Mini-project", "review": "Review"}
FLOW_COLORS = ["c-slate", "c-blue", "c-purple", "c-teal", "c-green"]
TYPES = {"str", "int", "float", "bool", "list", "dict", "tuple", "set", "None", "Any", "Optional", "Literal",
         "Union", "BaseModel", "Field", "Agent", "RunContext", "TestModel", "FunctionModel", "ModelRetry"}


def soft_breaks(text: str) -> str:
    """Escape text, adding invisible break points inside long identifiers (after . _ ( , = / and between
    camelCase words), so a narrow card wraps `@agent.output_validator` as `@agent.` + `output_validator`
    instead of cutting it at an arbitrary letter."""
    def mark(m):
        return re.sub(r"(?<=[._(,=/])(?=.)|(?<=[a-z])(?=[A-Z])", "\x01", m.group())
    s = re.sub(r"[^\s]{12,}", mark, text)
    return html.escape(s).replace("\x01", "<wbr>")


def inline(text: str) -> str:
    """Escape text, then allow `code` and **bold**."""
    codes = []

    def stash(m):
        codes.append(f'<code class="i">{soft_breaks(m.group(1))}</code>')
        return f"\x00{len(codes) - 1}\x00"

    s = soft_breaks(re.sub(r"`([^`]+)`", stash, text or ""))
    s = re.sub(r"\*\*(.+?)\*\*", r"<b>\1</b>", s)
    return re.sub(r"\x00(\d+)\x00", lambda m: codes[int(m.group(1))], s)


TOKEN = re.compile(r'(?P<cm>#[^\n]*)|(?P<st>[rbfu]{0,2}("""[\s\S]*?"""|\'\'\'[\s\S]*?\'\'\'|"[^"\n]*"|\'[^\'\n]*\'))'
                   r'|(?P<dec>@[\w.]+)|(?P<word>[A-Za-z_]\w*)')


def highlight(code: str) -> str:
    out, pos = [], 0
    for m in TOKEN.finditer(code):
        out.append(html.escape(code[pos:m.start()]))
        tok = html.escape(m.group())
        if m.group("cm"):
            out.append(f'<span class="cm">{tok}</span>')
        elif m.group("st"):
            out.append(f'<span class="st">{tok}</span>')
        elif m.group("dec"):
            out.append(f'<span class="fn">{tok}</span>')
        elif m.group() in ("True", "False", "None") or keyword.iskeyword(m.group()):
            out.append(f'<span class="kw">{tok}</span>')
        elif m.group() in TYPES or (m.group()[0].isupper() and not m.group().isupper()):
            out.append(f'<span class="ty">{tok}</span>')
        else:
            out.append(tok)
        pos = m.end()
    out.append(html.escape(code[pos:]))
    return "".join(out)


def console(text: str) -> str:
    lines = []
    for line in text.rstrip("\n").split("\n"):
        esc = html.escape(line)
        if line.startswith(">"):
            esc = f'<span class="p">&gt;</span>{esc[4:]}'
        elif re.search(r"Error|Exception|Traceback|failed|✗", line):
            esc = f'<span class="err">{esc}</span>'
        elif line.startswith("#"):
            esc = f'<span class="dim">{esc}</span>'
        lines.append(esc)
    return "\n".join(lines)


def visual(v: dict) -> str:
    t = v["type"]
    if t == "flow":
        boxes = [f'<div class="fbox {FLOW_COLORS[i % 5] if len(v["steps"]) > 1 else "c-blue"}">'
                 f'<div class="k">{inline(s.get("k", ""))}</div><div class="v">{html.escape(s.get("v", ""))}</div>'
                 f'<p>{inline(s.get("p", ""))}</p></div>' for i, s in enumerate(v["steps"])]
        return '<div class="flow">' + '<div class="sep">→</div>'.join(boxes) + "</div>"
    if t == "compare":
        neutral = v.get("mode") == "neutral"
        cols = []
        for side in ("left", "right"):
            c = v[side]
            items = "".join(f"<li>{inline(x)}</li>" for x in c["items"])
            cols.append(f'<div class="col {side}"><h3>{inline(c["h"])}</h3><ul>{items}</ul></div>')
        return f'<div class="compare{" neutral" if neutral else ""}">{"".join(cols)}</div>'
    if t == "cards":
        n = len(v["items"])
        cards = []
        for i, c in enumerate(v["items"]):
            cls = "card" + (" tint" if c.get("highlight") else "")
            parts = [f'<div class="icon">{c["icon"]}</div>' if c.get("icon") else "",
                     f'<div class="tag">{inline(c["tag"])}</div>' if c.get("tag") else "",
                     f'<h3>{inline(c["h"])}</h3>' if c.get("h") else "",
                     f'<p>{inline(c.get("p", ""))}</p>']
            cards.append(f'<div class="{cls}">{"".join(parts)}</div>')
        return f'<div class="grid{min(max(n, 2), 4)}">{"".join(cards)}</div>'
    if t == "table":
        head = "".join(f"<th>{inline(h)}</th>" for h in v["head"])
        rows = "".join("<tr>" + "".join(f"<td>{inline(c)}</td>" for c in r) + "</tr>" for r in v["rows"])
        return f'<table class="t"><tr>{head}</tr>{rows}</table>'
    if t == "steps":
        n = len(v["items"])
        items = "".join(f'<div class="step"><div class="sn">{i + 1}</div><h3>{inline(s["h"])}</h3>'
                        f'<p>{inline(s.get("p", ""))}</p></div>' for i, s in enumerate(v["items"]))
        return f'<div class="steps n{min(max(n, 3), 5)}">{items}</div>'
    raise ValueError(f"unknown visual type {t!r}")


# Model ids in a page's code -> (provider logo, label). Ids not listed (e.g. claude-haiku-0, a deliberately
# wrong name on the fallback page, or "test") get no chip: only real models the code can call are shown.
MODELS = {
    "claude-haiku-5-5": ("claude.svg", "Claude", "Haiku 5.5"),
    "HAIKU": ("claude.svg", "Claude", "Haiku 5.5"),        # the course's model constants
    "claude-sonnet-5-5": ("claude.svg", "Claude", "Sonnet 5.5"),
    "SONNET": ("claude.svg", "Claude", "Sonnet 5.5"),
    "claude-opus-5-5": ("claude.svg", "Claude", "Opus 5.5"),
    "gpt-5": ("openai.svg", "OpenAI", "GPT-5"),
    "text-embedding-3-small": ("openai.svg", "OpenAI", "text-embedding-3-small"),
    "llama3.2": ("ollama.png", "Ollama", "Llama 3.2"),
}
# Pages whose slide runs (or adds tools to) a course agent built on another page, so no model name is on
# the slide: those agents run on the course's default model, Claude Haiku 5.5.
COURSE_AGENT_PAGES = {32, 41, 44, 48, 98, 100, 107, 112, 113, 123, 125, 139, 141, 142, 145, 147, 148, 149, 153,
                      156, 157, 159, 160, 172, 179, 183, 185, 194, 198, 211, 213, 215, 216, 229, 232, 233, 244, 250}


def logos(code: str, n: int) -> str:
    """The upper-right logo row: Pydantic AI, then one chip per AI provider the page's code calls."""
    found = {}
    ids = re.findall(r"[\w.-]+", code) + (["claude-haiku-5-5"] if n in COURSE_AGENT_PAGES else [])
    for model_id in ids:
        if model_id in MODELS:
            logo, brand, name = MODELS[model_id]
            names = found.setdefault((logo, brand), [])
            if name not in names:
                names.append(name)
    chips = "".join(f'<span class="model"><img src="../logos/{logo}" alt="">{brand} {" · ".join(names)}</span>'
                    for (logo, brand), names in found.items())
    sep = '<span class="sep"></span>' if chips else ""
    return f'<div class="logos"><img class="pai" src="../logos/pydantic-ai.svg" alt="Pydantic AI">{sep}{chips}</div>'


def page(p: dict, module: dict, c: dict) -> str:
    n = p["n"]
    badges = [f'<span class="badge kind">{KIND.get(c.get("kind"), "Concept")}</span>',
              f'<span class="badge">Module {module["n"]} · {html.escape(module["name"])}</span>']
    if "(no API key)" in p["text"]:
        badges.append('<span class="badge free">No API key needed</span>')
    prompt_text = p["text"].replace("(no API key)", "").strip()

    def block(num: int, title: str, inner: str) -> str:
        return f'<div class="blk"><div class="label"><div class="num">{num}</div><h2>{inline(title)}</h2></div>{inner}</div>'

    v = c["visual"]
    left = [block(1, v["title"], visual(v))]
    right = []
    tks = "".join(f'<div class="tk">{inline(t)}</div>' for t in c["takeaways"])
    takeaways = f'<div class="takeaways"><h3>Key takeaways</h3>{tks}</div>'
    callout = ""
    if c.get("callout"):
        co = c["callout"]
        callout = (f'<div class="callout {co.get("type", "tip")}"><div class="ct">{inline(co.get("title", ""))}</div>'
                   f'{inline(co.get("text", ""))}</div>')
    if c.get("code") or c.get("output"):
        label = c.get("codeLabel") or ("In code" if c.get("code") else "What you see")
        parts = []
        if c.get("code"):
            parts.append(f'<pre class="code">{highlight(c["code"].rstrip())}</pre>')
        if c.get("output"):
            parts.append(f'<pre class="out">{console(c["output"])}</pre>')
        right.append(block(2, label, '<div class="col" style="gap:12px">' + "".join(parts) + "</div>"))
        if callout:
            right.append(callout)
        left.append(takeaways)
        cols = f'<div class="cols two"><div class="col">{"".join(left)}</div><div class="col">{"".join(right)}</div></div>'
    else:
        left += [callout, takeaways] if callout else [takeaways]
        cols = f'<div class="cols one"><div class="col">{"".join(left)}</div></div>'
    return f'''<!doctype html>
<html lang="en"><head><meta charset="utf-8"><title>Prompt {n} Infographic</title>
<link rel="stylesheet" href="../prompt.css">
<script>
// Scale the body so it fills the 16:9 canvas without overflowing (widening it as it shrinks).
addEventListener('load', () => {{
  const main = document.querySelector('.main'), fit = document.querySelector('.fit');
  const W = 1488, avail = main.clientHeight - 24;
  let s = 1;
  for (let i = 0; i < 8; i++) {{
    fit.style.width = (W / s) + 'px';
    const next = Math.max(0.55, Math.min(1.18, avail / fit.offsetHeight));
    if (Math.abs(next - s) < 0.003) break;
    s = next;
  }}
  fit.style.width = (W / s) + 'px';
  while (fit.offsetHeight * s > avail && s > 0.55) {{ s -= 0.01; fit.style.width = (W / s) + 'px'; }}
  fit.style.transform = `scale(${{s}})`;
  // a code or output block still wider than its box: shrink its font a little (to 78% at most) so no line is cut off
  for (const pre of document.querySelectorAll('pre')) {{
    const base = parseFloat(getComputedStyle(pre).fontSize);
    for (let f = base; pre.scrollWidth > pre.clientWidth + 1 && f > base * 0.78; f -= 0.25) pre.style.fontSize = f + 'px';
  }}
  document.body.dataset.s = s.toFixed(3);
  document.body.dataset.over = fit.offsetHeight * s > avail + 2 ? '1' : '0';
  // content wider than its box (a long code line, a crowded row of cards) is cut off or overlaps
  const wide = [...document.querySelectorAll('.col, pre, .blk > div')].filter(e => e.scrollWidth > e.clientWidth + 2)
    .map(e => (e.className || e.tagName).split(' ')[0] + '+' + (e.scrollWidth - e.clientWidth) + 'px');
  document.body.dataset.wide = wide.length ? wide.join(',') : '0';
}});
</script>
</head><body><div class="page">
<header class="hero">
  <div>
    <div class="kicker">Learn Pydantic AI in 250 Prompts · Module {module["n"]} · <b>Prompt {n}</b></div>
    <h1>{inline(c["title"])}</h1>
    <div class="hook">{inline(c["hook"])}</div>
    <div class="badges">{"".join(badges)}</div>
  </div>
  <div class="side">{logos(c.get("code", ""), n)}
  <div class="ask"><div class="k"><span class="who">💬</span>Prompt #{n} · send this to Claude</div>
    <p>{html.escape(prompt_text)}</p></div></div>
</header>
<div class="main"><div class="fit">{cols}</div></div>
<div class="foot"><span class="try"><b>Try it:</b> {inline(c["tryit"])}</span><span class="brand">Pydantic AI · The 250-Prompt Method</span></div>
</div></body></html>
'''


def main():
    first = int(sys.argv[1]) if len(sys.argv) > 1 else 1
    last = int(sys.argv[2]) if len(sys.argv) > 2 else first if len(sys.argv) > 1 else 250
    data = json.loads((HERE / "prompts.json").read_text(encoding="utf-8"))
    modules = {m["n"]: m for m in data["modules"]}
    content = {c["n"]: c for c in json.loads((HERE / "examples.json").read_text(encoding="utf-8"))}
    for f in sorted((HERE / "content").glob("m*.json")):
        for c in json.loads(f.read_text(encoding="utf-8")):
            content[c["n"]] = c
    OUT.mkdir(exist_ok=True)
    built, missing = 0, []
    for p in data["prompts"]:
        if not first <= p["n"] <= last:
            continue
        if p["n"] not in content:
            missing.append(p["n"])
            continue
        (OUT / f'prompt{p["n"]:03d}.html').write_text(page(p, modules[p["module"]], content[p["n"]]), encoding="utf-8")
        built += 1
    print(f"built {built} pages" + (f"; no content yet for {len(missing)}: {missing[:10]}..." if missing else ""))


if __name__ == "__main__":
    main()
