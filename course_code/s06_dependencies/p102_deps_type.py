# Prompt #102 - deps_type
# Run prompt: "What are my order IDs?" for two users at the same time, now with deps

import asyncio

from dotenv import load_dotenv
from pydantic_ai import Agent, RunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

ORDERS = {"ana": ["A-1001", "A-1007"], "ben": ["B-2003"]}

# deps_type=str: every run carries its own user name, of type str
agent = Agent("anthropic:claude-haiku-5-5", deps_type=str,
              instructions="Answer in one short sentence.")


@agent.tool
def my_orders(ctx: RunContext[str]) -> list[str]:
    """List the order IDs of the user who is chatting."""
    print(f"  [tool] reading the orders of {ctx.deps!r}")
    return ORDERS[ctx.deps]


async def handle_request(user: str) -> None:
    result = await agent.run("What are my order IDs?", deps=user)  # the user travels with the run
    print(f"{user} asked -> {result.output}")


async def main() -> None:
    await asyncio.gather(handle_request("ana"), handle_request("ben"))


asyncio.run(main())
