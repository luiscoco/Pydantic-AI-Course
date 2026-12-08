import asyncio, time
from pydantic_ai import Agent
agent = Agent("anthropic:claude-haiku-5-5")
t0 = time.perf_counter()
def log(msg): print(f"{time.perf_counter() - t0:4.1f}s {msg}")

@agent.tool_plain
async def weather(city: str) -> str:
    log("weather starts"); await asyncio.sleep(1)  # slow API
    return "sunny"

@agent.tool_plain
async def exchange_rate(currency: str) -> float:
    log("rate starts"); await asyncio.sleep(1)
    return 1.08

agent.run_sync("Weather in Paris and the EUR to USD rate?")
log("done")

