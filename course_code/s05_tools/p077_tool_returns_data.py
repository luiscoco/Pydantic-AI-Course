# Prompt #77 - a tool that returns data
# Run prompt: "Is the rain jacket in stock? And how much are the trail shoes?"

from dotenv import load_dotenv
from pydantic_ai import Agent

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder

PRODUCTS = {
    "P-100": {"name": "Trail shoes", "price_eur": 129.90, "stock": 4},
    "P-200": {"name": "Rain jacket", "price_eur": 89.00, "stock": 0},
    "P-300": {"name": "Hiking socks (3 pairs)", "price_eur": 19.50, "stock": 37},
}

agent = Agent("anthropic:claude-haiku-5-5", instructions="You are a shop assistant. Be brief.")


@agent.tool_plain
def list_products() -> dict[str, str]:
    """List every product ID with its name."""
    print("  [tool] list_products()")
    return {pid: p["name"] for pid, p in PRODUCTS.items()}


@agent.tool_plain
def get_product(product_id: str) -> dict:
    """Get price and stock for one product ID, for example P-100."""
    print(f"  [tool] get_product({product_id!r})")
    return PRODUCTS.get(product_id, {"error": f"No product {product_id}"})


result = agent.run_sync("Is the rain jacket in stock? And how much are the trail shoes?")
print(result.output)
