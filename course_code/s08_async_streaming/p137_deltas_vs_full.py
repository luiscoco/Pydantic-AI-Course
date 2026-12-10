# Prompt #137 - streaming deltas vs full text
# Run prompt: "Name the planets of the solar system, separated by commas."

import asyncio

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Reply with the list only.")
PROMPT = "Name the planets of the solar system, separated by commas."


async def main() -> None:
    print("delta=False (default): the whole text so far, every time")
    async with agent.run_stream(PROMPT) as result:
        async for text in result.stream_text(debounce_by=None):  # None: every update, no grouping
            print(f"  {text!r}")

    print("delta=True: only the new piece")
    async with agent.run_stream(PROMPT) as result:
        async for piece in result.stream_text(delta=True, debounce_by=None):
            print(f"  {piece!r}")


asyncio.run(main())
