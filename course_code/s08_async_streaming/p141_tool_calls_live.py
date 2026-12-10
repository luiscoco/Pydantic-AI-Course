# Prompt #141 - showing tool calls as they happen
# Run prompt: "Compare the temperature in Oslo and in Seville right now."

import asyncio
import time
from collections.abc import AsyncIterable

import httpx
from dotenv import load_dotenv
from pydantic_ai import (Agent, AgentStreamEvent, FunctionToolCallEvent, FunctionToolResultEvent,
                         RunContext)

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")
start = time.perf_counter()


@agent.tool_plain
async def temperature(city: str) -> float:
    """Current temperature (°C) in a city."""
    async with httpx.AsyncClient(timeout=10) as http:
        place = (await http.get("https://geocoding-api.open-meteo.com/v1/search",
                                params={"name": city, "count": 1})).json()["results"][0]
        current = (await http.get("https://api.open-meteo.com/v1/forecast", params={
            "latitude": place["latitude"], "longitude": place["longitude"],
            "current": "temperature_2m"})).json()["current"]
    return current["temperature_2m"]


async def show_progress(ctx: RunContext, events: AsyncIterable[AgentStreamEvent]) -> None:
    # Called with the events of each step of the run; your app can update a UI here
    async for event in events:
        t = f"{time.perf_counter() - start:4.1f}s"
        if isinstance(event, FunctionToolCallEvent):
            print(f"{t}  calling {event.part.tool_name}({event.part.args_as_dict()}) ...")
        elif isinstance(event, FunctionToolResultEvent):
            print(f"{t}  {event.part.tool_name} returned {event.part.content!r}")


async def main() -> None:
    result = await agent.run("Compare the temperature in Oslo and in Seville right now.",
                             event_stream_handler=show_progress)
    print(f"{time.perf_counter() - start:4.1f}s  answer: {result.output}")


asyncio.run(main())
