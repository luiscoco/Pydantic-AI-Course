"""Runs the code shown on every prompt page that calls a Claude model and shows console output,
and saves what really happened, so the page can show a real run instead of a hand-written one.

Usage:  python run_pages.py            # every such page
        python run_pages.py 28 33      # only these prompt numbers
Writes  auto/pNNN.py (the page's code), auto/pNNN.out (real output) and auto/report.json.
Each run makes real calls (mostly Claude Haiku 5.5); it needs ANTHROPIC_API_KEY in the course .env.
"""
import json
import os
import pathlib
import shlex
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

from dotenv import load_dotenv

HERE = pathlib.Path(__file__).parent
ROOT = HERE.parents[2]
load_dotenv(ROOT / ".env")
env = dict(os.environ, PYDANTIC_AI_NO_BANNER="1", PYTHONIOENCODING="utf-8")
AUTO = HERE / "auto"
AUTO.mkdir(exist_ok=True)

pages = {}
for f in sorted((HERE.parent / "content").glob("m*.json")):
    for c in json.loads(f.read_text(encoding="utf-8")):
        if "claude-" in c.get("code", "") and c.get("output", "").startswith("> python"):
            pages[c["n"]] = c
wanted = {int(a) for a in sys.argv[1:]}

# Run-only lines added after a page's code: the call the slide leaves out to save space,
# or a sample use of an agent the slide only defines. They are not shown on the page.
EXTRA = {
    135: 'db = {"c1": {"balance": 1250.50}, "c2": {"balance": 87.20}}\n'
         'for cid in ("c1", "c2"):\n'
         '    r = agent.run_sync("My balance? One short sentence.", deps=BankDeps(cid, db))\n'
         '    print(f"{cid}:", r.output)',
    177: "asyncio.run(main())",
    182: "import asyncio\nasyncio.run(main())",
    192: "asyncio.run(main())",
    195: 'import sys\nr = agent.run_sync(sys.argv[1]).output\nprint(r.start, "->", r.end)',
    230: 'print(ask("What is 12 x 15?"))\nprint(ask("Make this kinder: Your order is late. Deal with it."))',
}
PROMPTS = ("You: ", "you> ")  # chat loops: the typed lines are taken from the page's own output


def run(n):
    c = pages[n]
    first = c["output"].splitlines()[0][len("> python"):].strip()
    args = shlex.split(first)[1:]  # e.g. > python trip_planner.py "Tokyo in May"
    typed = [line[len(p):] for line in c["output"].splitlines() for p in PROMPTS if line.startswith(p)]
    script = AUTO / f"p{n:03d}.py"
    script.write_text(c["code"] + "\n" + (EXTRA.get(n, "") + "\n"), encoding="utf-8")
    try:
        r = subprocess.run([sys.executable, script.name, *args], cwd=AUTO, env=env, capture_output=True,
                           text=True, encoding="utf-8", timeout=240,
                           input="\n".join(typed + ["quit"]) + "\n" if typed else "")
        status, out, err = r.returncode, r.stdout, r.stderr.strip().splitlines()[-1:] if r.returncode else []
    except subprocess.TimeoutExpired:
        status, out, err = "timeout", "", []
    (AUTO / f"p{n:03d}.out").write_text(out + ("\n".join(err)), encoding="utf-8")
    return {"n": n, "status": status, "error": err[0] if err else "", "lines": len(out.splitlines())}


todo = [n for n in sorted(pages) if not wanted or n in wanted]
with ThreadPoolExecutor(6) as pool:
    report = list(pool.map(run, todo))
(AUTO / "report.json").write_text(json.dumps(report, indent=1), encoding="utf-8")
for r in report:
    print(f"p{r['n']:03d} {r['status']!s:8} {r['error'][:110]}")
