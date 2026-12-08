import asyncio
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")

async def main():
    async with agent.run_stream("A haiku about rain") as res:
        async for text in res.stream_text():
            print(text)

asyncio.run(main())

