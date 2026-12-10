# Prompt #173 - passing usage=ctx.usage
# Run prompt: the Porto evening of Prompt #171, with and without shared usage

from dotenv import load_dotenv
from pydantic_ai import Agent, RunContext, UsageLimitExceeded, UsageLimits

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

food_expert = Agent("anthropic:claude-haiku-5-5",
                    instructions="You are a local food critic. Recommend exactly one restaurant, in one sentence.")
planner = Agent("anthropic:claude-haiku-5-5",
                instructions="Plan short evenings out in three sentences. Use the food expert for restaurants.")
share_usage = False


@planner.tool
async def ask_food_expert(ctx: RunContext, city: str, wishes: str) -> str:
    """Ask a local food expert for one restaurant in a city."""
    if share_usage:
        result = await food_expert.run(f"{city}: {wishes}", usage=ctx.usage)  # add to the parent's usage
    else:
        result = await food_expert.run(f"{city}: {wishes}")  # separate usage: invisible to the parent
    return result.output


question = "Plan an evening in Porto: one sight and where to eat. I love seafood."
for share_usage in [False, True]:
    u = planner.run_sync(question).usage
    print(f"usage=ctx.usage {'on ' if share_usage else 'off'}: {u.requests} requests, "
          f"{u.total_tokens} tokens, ${u.cost:.5f}")

# With shared usage, one limit covers the whole team
try:
    planner.run_sync(question, usage_limits=UsageLimits(request_limit=2))
except UsageLimitExceeded as e:
    print("limit of 2 requests for the whole team:", str(e).split(".")[0])
