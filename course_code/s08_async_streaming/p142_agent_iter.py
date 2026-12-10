# Prompt #142 - agent.iter
# Run prompt: "What is 17 times 23? Use the tool."

import asyncio

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")


@agent.tool_plain
def multiply(a: int, b: int) -> int:
    """Multiply two integers."""
    return a * b


async def main() -> None:
    async with agent.iter("What is 17 times 23? Use the tool.") as run:
        async for node in run:  # the run moves one step each time the loop asks for the next node
            print(type(node).__name__)
    print("output:", run.result.output)


asyncio.run(main())
