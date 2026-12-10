# Prompt #159 - agent-level retries
# Run prompt: "What's the stock level of item 42?" with a warehouse API that fails twice

from dotenv import load_dotenv
from pydantic_ai import Agent, ModelRetry, RunContext, UnexpectedModelBehavior

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

calls = 0


def stock_level(ctx: RunContext, item_id: int) -> int:
    """Units of an item in the warehouse."""
    global calls
    calls += 1
    print(f"  attempt {ctx.retry + 1} of stock_level({item_id})")  # ctx.retry: retries so far
    if calls % 3 != 0:  # the first two calls of every three fail
        raise ModelRetry("The warehouse API timed out. Please try again.")
    return 17


for retries in [1, 3]:
    calls = 0
    agent = Agent("anthropic:claude-haiku-5-5", instructions="Answer in one sentence. If a tool fails, call it again.",
                  tools=[stock_level], retries=retries)  # retries: per tool, and for the output
    print(f"retries={retries}")
    try:
        print("  ->", agent.run_sync("What's the stock level of item 42?").output)
    except UnexpectedModelBehavior as e:
        print("  ->", e)
