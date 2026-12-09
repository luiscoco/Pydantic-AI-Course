# Prompt #101 - why global variables in tools are a bad idea
# Run prompt: "What are my order IDs?" for two users at the same time

import asyncio

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

ORDERS = {"ana": ["A-1001", "A-1007"], "ben": ["B-2003"]}
current_user = ""  # a global: ONE value shared by every request in this process

agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one short sentence.")


@agent.tool_plain
def my_orders() -> list[str]:
    """List the order IDs of the user who is chatting."""
    print(f"  [tool] reading the orders of {current_user!r}")
    return ORDERS[current_user]


async def handle_request(user: str) -> None:
    global current_user
    current_user = user  # set the user for this request...
    result = await agent.run("What are my order IDs?")  # ...but other requests run meanwhile
    print(f"{user} asked -> {result.output}")


async def main() -> None:
    # A web server handles many users at once; gather() does the same here
    await asyncio.gather(handle_request("ana"), handle_request("ben"))


asyncio.run(main())
