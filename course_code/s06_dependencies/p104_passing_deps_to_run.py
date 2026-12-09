# Prompt #104 - passing deps= to run
# Run prompt: "How much is the rain jacket, with shipping?" in two shops

from dotenv import load_dotenv
from pydantic_ai import Agent, RunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

EU_SHOP = {"currency": "EUR", "rain jacket": 89.00, "trail shoes": 129.90, "shipping": 4.95}
UK_SHOP = {"currency": "GBP", "rain jacket": 79.00, "trail shoes": 115.00, "shipping": 3.50}

# One agent, created once at start-up; the shop changes with every run
agent = Agent("anthropic:claude-haiku-5-5", deps_type=dict, instructions="Answer in one sentence.")


@agent.tool
def price_list(ctx: RunContext[dict]) -> dict:
    """Prices of this shop, with its currency and shipping cost."""
    return ctx.deps


for name, shop in [("EU shop", EU_SHOP), ("UK shop", UK_SHOP)]:
    result = agent.run_sync("How much is the rain jacket, with shipping?", deps=shop)
    print(f"{name}: {result.output}")
