import asyncio
from pydantic import BaseModel
from pydantic_ai import Agent

class Recipe(BaseModel):
    name: str
    steps: list[str]

agent = Agent("anthropic:claude-haiku-5-5",
              output_type=Recipe)
async def main():
    async with agent.run_stream("Pancakes in 3 steps, 2 words each") as res:
        async for partial in res.stream_output():
            print(partial)

asyncio.run(main())

