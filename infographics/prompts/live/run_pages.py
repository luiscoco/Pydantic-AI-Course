"""Runs the code shown on every prompt page that shows console output ("> python ..."), whether it
calls a Claude model or is plain Python, and saves what really happened, so the page can show a real
run instead of a hand-written one.

Usage:  python run_pages.py            # every such page
        python run_pages.py 28 33      # only these prompt numbers
Writes  auto/pNNN.py (the page's code), auto/pNNN.out (real output) and auto/report.json.
Pages that call a model make real calls (mostly Claude Haiku 5.5); they need ANTHROPIC_API_KEY in the course .env.
"""
import json
import os
import pathlib
import shlex
import shutil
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
        if c.get("code") and c.get("output", "").startswith("> python"):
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
EXTRA.update({
    # the slide is a skeleton (tools are `...`): run it with real tools swapped in by agent.override
    124: 'import sys, httpx\n'
         'async def weather(city: str) -> str:\n'
         '    """Current weather in a city."""\n'
         '    async with httpx.AsyncClient(timeout=20, follow_redirects=True) as h:\n'
         '        g = (await h.get("https://geocoding-api.open-meteo.com/v1/search",\n'
         '                         params={"name": city, "count": 1})).json()["results"][0]\n'
         '        w = (await h.get("https://api.open-meteo.com/v1/forecast", params={\n'
         '            "latitude": g["latitude"], "longitude": g["longitude"],\n'
         '            "current": "temperature_2m,weather_code"})).json()["current"]\n'
         '    return f"{w[\'temperature_2m\']} °C, WMO weather code {w[\'weather_code\']}"\n'
         'async def exchange_rate(currency: str) -> float:\n'
         '    """How many units of `currency` one euro buys today."""\n'
         '    async with httpx.AsyncClient(timeout=20, follow_redirects=True) as h:\n'
         '        r = await h.get("https://api.frankfurter.app/latest", params={"from": "EUR", "to": currency})\n'
         '    return r.json()["rates"][currency]\n'
         'async def local_time(timezone: str) -> str:\n'
         '    """Current local time (HH:MM) in an IANA timezone like Asia/Tokyo."""\n'
         '    async with httpx.AsyncClient(timeout=20, follow_redirects=True) as h:\n'
         '        r = await h.get("https://timeapi.io/api/time/current/zone", params={"timeZone": timezone})\n'
         '    return r.json()["time"]\n'
         'with agent.override(tools=[weather, exchange_rate, local_time]):\n'
         '    print(agent.run_sync(sys.argv[1]).output)',
    # the slide stops after the retry check; finish the tool, then chat
    115: '    todos[n - 1]["done"] = True\n'
         '    return f"Done #{n}"\n\n'
         'history = []\n'
         'while (q := input("you> ")) != "quit":\n'
         '    r = agent.run_sync(q, message_history=history)\n'
         '    history = r.all_messages()\n'
         '    print(r.output)',
    140: '@agent.tool\n'
         'def list_notes(ctx: RunContext[Deps]) -> list[str]:\n'
         '    """List the current user\'s notes."""\n'
         '    return ctx.deps.store.get(ctx.deps.user, [])\n\n'
         'store = {}\n'
         'r = agent.run_sync(\'Save "dentist on Friday". One short sentence.\', deps=Deps("ana", store))\n'
         'print(\'[ana] save "dentist on Friday" →\', r.output)\n'
         'r = agent.run_sync("Show Ana\'s notes. One short sentence.", deps=Deps("bo", store))\n'
         'print("[bo] show Ana\'s notes →", r.output)',
    240: '@agent.tool_plain\n'
         'def search_docs(query: str) -> dict[str, str]:\n'
         '    """Search the help docs. Returns file name -> text."""\n'
         '    return DOCS\n\n'
         'ans = agent.run_sync("How do I reset my password? One sentence.").output\n'
         'print(ans.text)\n'
         'for s in ans.sources:\n'
         '    print("-", s.file + ":", repr(s.quote))',
})

# Run-only lines put BEFORE a page's code: definitions the slide takes from an earlier page.
PRELUDE = {
    91: 'from pydantic import BaseModel, field_validator\n'
        'class City(BaseModel):          # stand-in: a check the model can never pass\n'
        '    name: str\n'
        '    @field_validator("name")\n'
        '    @classmethod\n'
        '    def never(cls, v):\n'
        '        raise ValueError("this demo rejects every answer")\n'
        'messy_text = "big city in spain, madrid i think, ~3.3M ppl"\n',
    95: 'AD_TEXT = """Data Analyst (Valencia or fully remote). 38-45k EUR/yr.\n'
        'You know SQL and Python; Power BI is a plus. Start in January."""\n',
    240: 'from pydantic import BaseModel, Field\n'
         'from pydantic_ai import Agent, ModelRetry\n'
         'DOCS = {"password.md": "To reset your password, open Settings, then Security, '
         'and click Reset password. We email you a link.",\n'
         '        "security.md": "Reset links expire in 1 h. Never share them."}\n',
}
# Pages whose slide uses an agent built on an earlier page: the agent (always a real Haiku 5.5 agent) and
# whatever else the slide takes as given. A real weather tool backs the "agent has a weather tool" pages.
HAIKU = 'from pydantic_ai import Agent\nagent = Agent("anthropic:claude-haiku-5-5")\n'
WEATHER = ('import httpx\n'
           'class CityNotFound(Exception): pass\n'
           'async def fetch_weather(city: str) -> dict:\n'
           '    async with httpx.AsyncClient(timeout=20) as h:\n'
           '        g = (await h.get("https://geocoding-api.open-meteo.com/v1/search",\n'
           '                         params={"name": city, "count": 1})).json().get("results")\n'
           '        if not g:\n'
           '            raise CityNotFound(city)\n'
           '        w = (await h.get("https://api.open-meteo.com/v1/forecast", params={\n'
           '            "latitude": g[0]["latitude"], "longitude": g[0]["longitude"],\n'
           '            "current": "temperature_2m,weather_code"})).json()["current"]\n'
           '    return {"city": g[0]["name"], "temp_c": w["temperature_2m"], "wmo_code": w["weather_code"]}\n')
WEATHER_TOOL = ('@agent.tool_plain\n'
                'async def weather(city: str) -> dict:\n'
                '    """Current weather for a city."""\n'
                '    return await fetch_weather(city)\n')
SENTIMENT = ('from typing import Literal\n'
             'from pydantic_evals import Case, Dataset\n'
             'from pydantic_evals.evaluators import EqualsExpected\n'
             'from pydantic_ai import Agent\n'
             'agent = Agent("anthropic:claude-haiku-5-5", output_type=Literal["positive", "negative"])\n'
             'async def answer(text: str) -> str:\n'
             '    return (await agent.run(text)).output\n')
PRELUDE.update({
    32: HAIKU,
    107: 'import random\n' + HAIKU +
         '@agent.tool_plain\n'
         'def roll_die(sides: int = 6) -> int:\n'
         '    """Roll one die with the given number of sides."""\n'
         '    return random.randint(1, sides)\n'
         '@agent.tool_plain\n'
         'def flip_coin() -> str:\n'
         '    """Flip a coin. Returns heads or tails."""\n'
         '    return random.choice(["heads", "tails"])\n',
    112: HAIKU + WEATHER,
    153: HAIKU + WEATHER + WEATHER_TOOL,
    159: HAIKU,
    183: HAIKU + WEATHER + WEATHER_TOOL,
    213: SENTIMENT + 'cases = [Case(name="happy", inputs="I love it!", expected_output="positive"),\n'
                     '         Case(name="sarcasm", inputs="Great, it broke again.", expected_output="negative")]\n',
    215: 'from pydantic_evals import Case, Dataset\n' + HAIKU +
         'async def answer(question: str) -> str:\n'
         '    return (await agent.run(question)).output\n'
         'cases = [Case(name="short_q", inputs="What is 2 + 2?"),\n'
         '         Case(name="explain", inputs="Explain how a rainbow forms.")]\n',
    216: SENTIMENT +
         'dataset = Dataset(name="sentiment", cases=[\n'
         '    Case(name="happy", inputs="I love it!", expected_output="positive"),\n'
         '    Case(name="not_bad", inputs="Not bad at all.", expected_output="positive"),\n'
         '    Case(name="sarcasm", inputs="Great, it broke again.", expected_output="negative")],\n'
         '    evaluators=[EqualsExpected()])\n'
         'free = Agent("anthropic:claude-haiku-5-5")   # v1: free text, which rarely equals "positive"\n'
         'async def answer_v1(text: str) -> str:\n'
         '    return (await free.run(f"Sentiment of: {text}")).output\n'
         'answer_v2 = answer   # v2: output_type=Literal["positive", "negative"]\n',
    229: 'from dataclasses import dataclass\n'
         'from pydantic_ai import Agent, RunContext\n'
         '@dataclass\n'
         'class AppDeps:\n'
         '    db: dict\n'
         '    user_id: int\n'
         'db = {7: {"name": "Ana", "last_order": "a blue rain jacket, shipped Monday"}}\n'
         'planner = Agent("anthropic:claude-haiku-5-5", deps_type=AppDeps,\n'
         '                instructions="Look up the user with get_user, then plan the reply in 3 short bullets.")\n'
         '@planner.tool\n'
         'def get_user(ctx: RunContext[AppDeps]) -> dict:\n'
         '    """The current user\'s record."""\n'
         '    return ctx.deps.db[ctx.deps.user_id]\n'
         'writer = Agent("anthropic:claude-haiku-5-5", deps_type=AppDeps,\n'
         '               instructions="Turn the plan into a short, friendly reply.")\n'
         'question = "Where is my last order?"\n',
})
EXTRA.update({
    112: 'print(agent.run_sync("What\'s the weather in Hogsmeade?").output)',  # the slide is the tool itself
    183: "import asyncio\nasyncio.run(main())",
    213: 'dataset.evaluate_sync(answer).print()',
})
FIXTURES = {93: ["article.txt"], 169: ["invoice.pdf"], 170: ["dog.jpg"], 207: ["todo_app.py"]}
DOWNLOADS = {"dog.jpg": "https://storage.googleapis.com/download.tensorflow.org/example_images/YellowLabradorLooking_new.jpg"}
for name, url in DOWNLOADS.items():  # third-party photos are fetched, not kept in the repo
    if not (HERE / "fixtures" / name).exists():
        import urllib.request
        urllib.request.urlretrieve(url, HERE / "fixtures" / name)
TYPED = {170: ["What breed might it be?"]}  # page 170's own example asked about a ball the photo doesn't have
PROMPTS = ("You: ", "you> ")  # chat loops: the typed lines are taken from the page's own output


def run(n):
    c = pages[n]
    first = c["output"].splitlines()[0][len("> python"):].strip()
    args = shlex.split(first)[1:]  # e.g. > python trip_planner.py "Tokyo in May"
    typed = [line[len(p):] for line in c["output"].splitlines() for p in PROMPTS if line.startswith(p)]
    typed = [t for t in TYPED.get(n, typed) if t != "quit"]
    for name in FIXTURES.get(n, []):
        shutil.copy(HERE / "fixtures" / name, AUTO / name)
    script = AUTO / f"p{n:03d}.py"
    script.write_text(PRELUDE.get(n, "") + c["code"] + "\n" + (EXTRA.get(n, "") + "\n"), encoding="utf-8")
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
