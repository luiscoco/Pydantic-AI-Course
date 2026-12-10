# Prompt #144 - streaming Markdown with Rich
# Run prompt: "Give me a short Markdown cheat sheet for Python list methods, with a table."

import asyncio

from dotenv import load_dotenv
from pydantic_ai import Agent
from rich.console import Console
from rich.live import Live
from rich.markdown import Markdown

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in Markdown. Be concise.")
console = Console()


async def main() -> None:
    prompt = "Give me a short Markdown cheat sheet for Python list methods, with a table."
    with Live(console=console, vertical_overflow="visible") as live:  # a region Rich redraws
        async with agent.run_stream(prompt) as result:
            async for text in result.stream_text():  # the full text so far...
                live.update(Markdown(text))  # ...rendered again as Markdown each time


asyncio.run(main())
