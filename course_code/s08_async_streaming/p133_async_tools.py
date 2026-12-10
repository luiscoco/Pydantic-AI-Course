# Prompt #133 - async tools
# Run prompt: "What's the weather in Lisbon, and how many US dollars is one euro today?"

import asyncio
import time

import httpx
from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

def log(msg: str) -> None:
    print(f"  {time.perf_counter() - start:4.1f}s  {msg}")


agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")


@agent.tool_plain
async def weather(city: str) -> dict:
    """Current temperature (°C) in a city."""
    log(f"weather({city!r}) starts")
    async with httpx.AsyncClient(timeout=10) as http:  # await network calls in async tools
        place = (await http.get("https://geocoding-api.open-meteo.com/v1/search",
                                params={"name": city, "count": 1})).json()["results"][0]
        current = (await http.get("https://api.open-meteo.com/v1/forecast", params={
            "latitude": place["latitude"], "longitude": place["longitude"],
            "current": "temperature_2m"})).json()["current"]
    log(f"weather({city!r}) done")
    return current


@agent.tool_plain
async def euro_rate(currency: str) -> float:
    """How many units of a currency (ISO code) one euro buys today."""
    log(f"euro_rate({currency!r}) starts")
    async with httpx.AsyncClient(timeout=10) as http:
        r = await http.get("https://api.frankfurter.dev/v1/latest", params={"symbols": currency})
    log(f"euro_rate({currency!r}) done")
    return r.json()["rates"][currency]


async def main() -> None:
    result = await agent.run("What's the weather in Lisbon, and how many US dollars is one euro today?")
    log("run finished")
    print(result.output)


start = time.perf_counter()  # the clock starts when the run starts
asyncio.run(main())
