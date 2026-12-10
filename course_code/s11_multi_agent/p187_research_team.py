# Prompt #187 - orchestrating the team
# Run prompt: "Is it worth switching from pip to uv for Python projects?" planned, researched and written

import asyncio
import time

from pydantic_ai import UsageLimits
from pydantic_ai.usage import RunUsage

from p184_planner import planner  # the three agents from the previous prompts
from p185_researcher import researcher
from p186_writer import writer

TOPIC = "Is it worth switching from pip to uv for Python projects?"


async def main() -> None:
    t0 = time.perf_counter()
    usage = RunUsage()  # one usage object for the whole team
    limits = UsageLimits(request_limit=25)  # and one budget

    plan = (await planner.run(TOPIC, usage=usage, usage_limits=limits)).output
    print(f"[planner] {len(plan.questions)} questions ({time.perf_counter() - t0:.0f}s)")

    # The researchers work at the same time, one per question
    results = await asyncio.gather(*(researcher.run(q, usage=usage, usage_limits=limits) for q in plan.questions))
    findings = [r.output for r in results]
    for f in findings:
        print(f"[researcher] {f.question} -> {len(f.sources)} sources")
    print(f"[researchers] done ({time.perf_counter() - t0:.0f}s)")

    notes = f"Goal: {plan.goal}\n" + "\n".join(
        f"Finding {i}: {f.question} {f.answer} (sources: {', '.join(f.sources)})" for i, f in enumerate(findings, 1))
    report = (await writer.run(notes, usage=usage, usage_limits=limits)).output
    print(f"[writer] done ({time.perf_counter() - t0:.0f}s)\n")

    print(report)
    print(f"\nteam total: {usage.requests} requests, {usage.details.get('web_search_requests', 0)} web searches, "
          f"{usage.total_tokens:,} tokens, ${usage.cost:.4f}")


asyncio.run(main())
