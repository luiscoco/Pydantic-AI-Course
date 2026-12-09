# Prompt #71 - output functions with RunContext
# Run prompt: "Reserve 2 bikes for me."

from dotenv import load_dotenv
from pydantic_ai import Agent, ModelRetry, RunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


def reserve(ctx: RunContext[dict[str, int]], item: str, qty: int) -> str:
    """Reserve items from the shop's stock."""
    stock = ctx.deps  # the inventory passed in with deps=
    print(f"  reserve({item!r}, {qty})")
    if item not in stock:
        raise ModelRetry(f"Unknown item {item!r}. Items in stock: {', '.join(stock)}")
    if qty > stock[item]:
        return f"Only {stock[item]} {item} left, nothing reserved."
    stock[item] -= qty
    return f"Reserved {qty} {item}; {stock[item]} left."


agent = Agent("anthropic:claude-haiku-5-5", deps_type=dict[str, int], output_type=reserve)
inventory = {"bicycle": 5, "helmet": 2}
print(agent.run_sync("Reserve 2 bikes for me.", deps=inventory).output)
print(agent.run_sync("And 3 helmets.", deps=inventory).output)
