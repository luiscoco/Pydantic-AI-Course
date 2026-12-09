# Prompt #81 - @agent.tool with RunContext
# Run prompt: "How many orders do I have, and what are their IDs?" for two users

from dotenv import load_dotenv
from pydantic_ai import Agent, RunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

ORDERS = {"ana": ["A-1001", "A-1007", "A-1012"], "ben": ["B-2003"]}

# deps_type says what kind of value every run receives in deps=
agent = Agent("anthropic:claude-haiku-5-5", deps_type=str, instructions="Be brief.")


@agent.tool
def my_orders(ctx: RunContext[str]) -> list[str]:
    """List the order IDs of the user who is chatting."""
    print(f"  [tool] my_orders() for user {ctx.deps!r}")
    return ORDERS.get(ctx.deps, [])


for user in ["ana", "ben"]:
    result = agent.run_sync("How many orders do I have, and what are their IDs?", deps=user)
    print(f"{user}: {result.output}")
