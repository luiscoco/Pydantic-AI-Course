import asyncio
from pydantic_ai import Agent

agent = Agent("anthropic:claude-haiku-5-5")

async def main():
    result = await agent.run("What is asyncio in one line?")
    print(result.output)

asyncio.run(main())

