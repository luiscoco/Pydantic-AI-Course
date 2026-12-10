# Prompt #138 - streaming a Pydantic model
# Run prompt: "A packing list for a weekend of hiking in the mountains."

import asyncio

from dotenv import load_dotenv
from pydantic import BaseModel
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


class PackingList(BaseModel):
    trip: str
    items: list[str]


agent = Agent("anthropic:claude-haiku-5-5", output_type=PackingList)


async def main() -> None:
    async with agent.run_stream("A packing list for a weekend of hiking in the mountains.") as result:
        async for partial in result.stream_output():  # a PackingList that grows as JSON arrives
            last = partial.items[-1] if partial.items else ""
            print(f"{len(partial.items):>2} items so far, last: {last!r}")
        final = await result.get_output()  # the complete, fully validated object
    print(f"\nfinal: {final.trip!r} with {len(final.items)} items")


asyncio.run(main())
