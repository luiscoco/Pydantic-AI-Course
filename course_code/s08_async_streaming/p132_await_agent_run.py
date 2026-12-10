# Prompt #132 - await agent.run
# Run prompt: "Give me one tip for learning Python faster."

import asyncio

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence.")


async def main() -> None:
    result = await agent.run("Give me one tip for learning Python faster.")  # the async version
    print(result.output)
    print("requests:", result.usage.requests)


asyncio.run(main())  # run_sync() does this for you: it is agent.run() inside an event loop
