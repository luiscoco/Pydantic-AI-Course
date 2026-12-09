# Prompt #105 - a dataclass with several dependencies
# Run prompt: "Are any of my orders late?"

from dataclasses import dataclass
from datetime import date

from dotenv import load_dotenv
from pydantic_ai import Agent, RunContext

load_dotenv()  # reads ANTHROPIC_API_KEY from the .env file in the course folder


@dataclass
class Deps:
    user_id: str
    orders: dict[str, list[dict]]  # a stand-in for a database
    today: date  # passed in, so tests can choose the date


agent = Agent("anthropic:claude-haiku-5-5", deps_type=Deps, instructions="Be brief.")


@agent.tool
def late_orders(ctx: RunContext[Deps]) -> list[dict]:
    """Orders of the current user that are past their delivery date and not delivered."""
    d = ctx.deps
    late = [o for o in d.orders[d.user_id] if not o["delivered"] and o["due"] < d.today]
    print(f"  [tool] {len(late)} late order(s) for {d.user_id} on {d.today}")
    return late


ORDERS = {"ana": [
    {"id": "A-1001", "item": "Desk lamp", "due": date(2027, 4, 10), "delivered": True},
    {"id": "A-1007", "item": "Office chair", "due": date(2027, 4, 18), "delivered": False},
    {"id": "A-1012", "item": "Monitor arm", "due": date(2027, 4, 30), "delivered": False},
]}
deps = Deps(user_id="ana", orders=ORDERS, today=date(2027, 4, 21))
print(agent.run_sync("Are any of my orders late?", deps=deps).output)
