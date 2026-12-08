import asyncio, time
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")
countries = ["France", "Peru", "Japan"]
ask = lambda c: agent.run(f"Capital of {c}? One word.")

async def main():
    t = time.perf_counter()
    for c in countries:                       # one by one
        await ask(c)
    print(f"sequential: {time.perf_counter() - t:.1f}s")
    t = time.perf_counter()
    results = await asyncio.gather(*map(ask, countries))
    print(f"gather:     {time.perf_counter() - t:.1f}s")
    print([r.output for r in results])
asyncio.run(main())
