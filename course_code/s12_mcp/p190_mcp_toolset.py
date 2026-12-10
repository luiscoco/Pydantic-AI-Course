# Prompt #190 - an MCP server as a toolset
# Run prompt: "What should I pack for Bilbao and for Seville?"

import asyncio
import time
from pathlib import Path

from dotenv import load_dotenv
from pydantic_ai import Agent, ToolCallPart
from pydantic_ai.mcp import MCPToolset

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

weather = MCPToolset(Path(__file__).with_name("weather_server.py"), init_timeout=30)

# An MCP server is a toolset like any other (lecture 44): filter it, prefix it, combine it
forecasts_only = weather.filtered(lambda ctx, tool_def: tool_def.name != "get_alerts")

agent = Agent("anthropic:claude-haiku-5-5", toolsets=[forecasts_only],
              instructions="Always check the forecast before you give packing advice. Answer in two short sentences.")


@agent.tool_plain  # your own Python tools sit next to the server's tools
def suitcase_size(days: int) -> str:
    """Recommend a suitcase size for a trip of a number of days."""
    return "cabin bag" if days <= 4 else "large suitcase"


async def ask(question: str):
    start = time.perf_counter()
    result = await agent.run(question)
    calls = [p.tool_name for m in result.new_messages() for p in m.parts if isinstance(p, ToolCallPart)]
    print(f"[{time.perf_counter() - start:.1f} s] tools: {calls}\n{result.output}\n")


async def main():
    await ask("What should I pack for 3 days in Bilbao?")  # starts the server, then stops it
    async with agent:  # keeps one server process for every run inside the block
        await ask("What should I pack for 3 days in Seville?")
        await ask("And for a week in Valencia?")


asyncio.run(main())
