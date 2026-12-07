"""Runs the live example scripts with the course .env loaded and saves each output.

Usage:  python run_live.py            # every pNNN_*.py here
        python run_live.py 42 103     # only these prompt numbers
Each run makes real calls to Claude Haiku 5.5, so it needs ANTHROPIC_API_KEY in the course .env.
"""
import os, pathlib, subprocess, sys

from dotenv import load_dotenv

HERE = pathlib.Path(__file__).parent
load_dotenv(HERE.parents[2] / ".env")
os.environ["PYDANTIC_AI_NO_BANNER"] = "1"
os.environ["PYTHONIOENCODING"] = "utf-8"
(HERE / "outputs").mkdir(exist_ok=True)

wanted = {int(a) for a in sys.argv[1:]}
for script in sorted(HERE.glob("p[0-9][0-9][0-9]_*.py")):
    n = int(script.name[1:4])
    if wanted and n not in wanted:
        continue
    run = subprocess.run([sys.executable, script.name], cwd=HERE, capture_output=True,
                         text=True, encoding="utf-8", timeout=300)
    out = run.stdout + (run.stderr.strip().splitlines()[-1] + "\n" if run.returncode else "")
    (HERE / "outputs" / f"p{n:03d}.txt").write_text(out, encoding="utf-8")
    print(f"===== {script.name} (exit {run.returncode})\n{out}")
