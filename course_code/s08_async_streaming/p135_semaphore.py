# Prompt #135 - limiting concurrency with a semaphore
# Run prompt: 8 product reviews, classified with at most 3 requests at a time

import asyncio
import time
from typing import Literal

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", output_type=Literal["positive", "negative", "mixed"])

REVIEWS = [
    "Works perfectly, arrived early.", "Broke after two days.", "Great sound, terrible battery.",
    "Exactly as described.", "Never arrived, no refund yet.", "Cheap, but it does the job.",
    "Best purchase this year!", "The colour is wrong and support ignores me.",
]
limit = asyncio.Semaphore(3)  # at most 3 runs inside the "async with" block at once
running = 0
start = time.perf_counter()


async def classify(i: int, review: str) -> str:
    global running
    async with limit:  # waits here while 3 others are running
        running += 1
        print(f"{time.perf_counter() - start:4.1f}s  start #{i} (running now: {running})")
        result = await agent.run(review)
        running -= 1
    return f"#{i} {result.output:<8} {review}"


async def main() -> None:
    lines = await asyncio.gather(*(classify(i, r) for i, r in enumerate(REVIEWS, 1)))
    print("\n".join(lines))
    print(f"total: {time.perf_counter() - start:.1f} s")


asyncio.run(main())
