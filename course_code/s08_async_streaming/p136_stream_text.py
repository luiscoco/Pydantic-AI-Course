# Prompt #136 - run_stream and stream_text
# Run prompt: "Explain in three sentences why the sky is blue."

import asyncio
import time

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5")


async def main() -> None:
    start = time.perf_counter()
    first = None
    chunks = 0
    async with agent.run_stream("Explain in three sentences why the sky is blue.") as result:
        async for piece in result.stream_text(delta=True):  # each new piece as it arrives
            first = first or time.perf_counter() - start
            chunks += 1
            print(piece, end="", flush=True)  # flush: show it now, not at the end of the line
    print(f"\n\nfirst text after {first:.1f} s, finished after {time.perf_counter() - start:.1f} s, "
          f"{chunks} chunks")


asyncio.run(main())
